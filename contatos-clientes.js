// Gera o arquivo de contatos (.vcf) dos clientes que escreveram no WhatsApp da loja,
// no formato "Nome - Time (LED)". Só LÊ os dados do atendente. A saída fica no Drive,
// nunca no git (são dados de cliente).
// Uso: node contatos-clientes.js  → só os que ainda não saíram em arquivo anterior
//      node contatos-clientes.js todos
const fs = require('fs');
const path = require('path');

const DADOS = process.env.ATENDENTE_DADOS || 'C:/LED-atendente/atendente/dados';
const SAIDA = process.env.CONTATOS_PASTA || 'G:/Meu Drive/AUTOMAÇÃO LEDSPORTS ATIBAIA/CONTATOS';
const ler = (arq, padrao) => {
  try { return JSON.parse(fs.readFileSync(arq, 'utf8')); } catch (e) { if (padrao !== undefined) return padrao; throw e; }
};

const base = ler(path.join(DADOS, 'conversas.json'));
const conversas = Array.isArray(base) ? base : Object.values(base.conversas || base);
const fora = [...(ler(path.join(DADOS, 'dono.json'), {}).nao_atender || []), ...Object.keys(ler(path.join(DADOS, 'equipe.json'), {}))];
// Compara pelos 8 últimos dígitos (com ou sem 55 e o nono dígito).
const fim = (n) => String(n).replace(/\D/g, '').slice(-8);
const excluidos = new Set(fora.map(fim));

const limpar = (t) => String(t || '').replace(/[^\p{L}\p{M}\p{N} .'&()\/-]/gu, '').replace(/\s+/g, ' ').trim();
const temNome = (t) => (t.match(/\p{L}/gu) || []).length >= 2;
const titulo = (t) => (t === t.toLowerCase() ? t.replace(/(^|\s)\p{L}/gu, (l) => l.toUpperCase()) : t);

const contatos = conversas
  .filter((c) => c.ultima_cliente && /^\d{10,15}$/.test(c.id) && !excluidos.has(fim(c.id)) && !/^LED SPORTS/i.test(c.nome_perfil || ''))
  .map((c) => {
    const nome = [c.ficha?.nome_cliente, c.nome_perfil].map(limpar).find(temNome) || '';
    const time = limpar(c.ficha?.time).replace(/\s*\([^)]*\)\s*$/, '');
    if (!nome && !time) return null;
    return { id: c.id, nome: [titulo(nome) || 'Cliente', time].filter(Boolean).join(' - ') + ' (LED)' };
  })
  .filter(Boolean)
  .sort((a, b) => a.nome.localeCompare(b.nome, 'pt-BR'));

fs.mkdirSync(SAIDA, { recursive: true });
const arqEstado = path.join(SAIDA, 'exportados.json');
const exportados = ler(arqEstado, {});
const lista = process.argv[2] === 'todos' ? contatos : contatos.filter((c) => exportados[c.id] !== c.nome);

const vcf = lista.map((c) => ['BEGIN:VCARD', 'VERSION:3.0', `N:;${c.nome};;;`, `FN:${c.nome}`, `TEL;TYPE=CELL:+${c.id}`, 'END:VCARD'].join('\r\n')).join('\r\n');
if (lista.length) {
  const arquivo = path.join(SAIDA, `clientes-LED-${new Date().toLocaleDateString('sv-SE')}.vcf`);
  fs.writeFileSync(arquivo, vcf + '\r\n', 'utf8');
  for (const c of lista) exportados[c.id] = c.nome;
  fs.writeFileSync(arqEstado, JSON.stringify(exportados, null, 1), 'utf8');
  console.log(arquivo);
}
console.log(`${lista.length} contato(s)`);
for (const c of lista) console.log(`${c.nome}  [final ${c.id.slice(-4)}]`);
