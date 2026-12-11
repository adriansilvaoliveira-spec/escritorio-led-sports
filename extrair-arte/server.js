/* ===========================================================
   extrair-arte — sobe a arte do cliente, a IA marca as peças,
   o dono confere e o Photoshop + Illustrator separam cada uma.

   Cada trabalho vira ARTES\CLIENTES\<CLIENTE>\EXTRACAO <data>\
     original.jpg|png, pecas.json e PECAS\ (PNG sem fundo e .ai)

   Só precisa de Node.js, Claude Code, Photoshop e Illustrator.
   =========================================================== */
const http = require('http');
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const { spawn } = require('child_process');
const { acharClaude, envClaude } = require('../claude-bin');

const PORTA = Number(process.env.PORT) || 4407;
const ARTES = process.env.DESENHO_ARTES || 'G:\\Meu Drive\\AUTOMAÇÃO LEDSPORTS ATIBAIA\\ARTES\\CLIENTES';
const MAX_IMAGEM = 40 * 1024 * 1024;
const TIPOS = ['escudo', 'mascote', 'patrocinio', 'texto', 'numero', 'foto', 'grafismo'];

const trabalhos = new Map();   // id -> { pasta, imagem, pecas, estado, aviso, feitas }
let ocupado = false;           // um Photoshop só: uma extração por vez

const limparNome = t => String(t || '').replace(/[<>:"/\\|?*\x00-\x1f]/g, ' ').replace(/\s+/g, ' ')
  .replace(/^[.\s]+|[.\s]+$/g, '').slice(0, 80).trim();
const carimbo = () => {
  const d = new Date(), p = n => String(n).padStart(2, '0');
  return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())} ${p(d.getHours())}h${p(d.getMinutes())}m${p(d.getSeconds())}`;
};

function json(res, status, corpo) {
  res.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' });
  res.end(JSON.stringify(corpo));
}

function lerCorpo(req, limite) {
  return new Promise((ok, erro) => {
    const partes = []; let total = 0;
    req.on('data', c => { total += c.length; if (total > limite) { erro(new Error('arquivo grande demais')); req.destroy(); } else partes.push(c); });
    req.on('end', () => ok(Buffer.concat(partes)));
    req.on('error', erro);
  });
}

/* aceita só o que for número dentro de 0..1000 */
function limparPecas(lista) {
  const n = v => Math.min(1000, Math.max(0, Math.round(Number(v) || 0)));
  return (Array.isArray(lista) ? lista : []).slice(0, 30).map(p => {
    const c = Array.isArray(p.caixa) ? p.caixa : [];
    return {
      nome: limparNome(p.nome).slice(0, 40) || 'peca',
      tipo: TIPOS.includes(p.tipo) ? p.tipo : 'grafismo',
      caixa: [n(c[0]), n(c[1]), n(c[2]), n(c[3])]
    };
  }).filter(p => p.caixa[2] - p.caixa[0] > 5 && p.caixa[3] - p.caixa[1] > 5);
}

const PEDIDO_PECAS = nome => `Leia a imagem "${nome}" desta pasta. É a arte ou foto de um uniforme.
Liste cada elemento gráfico que um arte-finalista precisaria separar: escudo, mascote, patrocínios, textos, números, fotos e grafismos soltos.
Não liste a camisa, o calção, o fundo do tecido, faixas de recorte nem o fundo da imagem. Elemento repetido (o mesmo escudo no calção) entra uma vez só, a maior ocorrência. Texto que está dentro do escudo faz parte do escudo.
Responda SOMENTE com um JSON, sem texto antes ou depois:
{"pecas":[{"nome":"ESCUDO","tipo":"escudo","caixa":[x1,y1,x2,y2]}]}
tipo: ${TIPOS.join(', ')}. caixa: de 0 a 1000 em relação à largura (x) e à altura (y) da imagem, justa em volta do elemento.`;

function acharPecas(t) {
  return new Promise((ok, erro) => {
    const args = ['-p', '--output-format', 'json', '--model', 'claude-sonnet-5-5', '--effort', 'low', '--allowedTools', 'Read'];
    // sem shell: o pedido vai pela entrada padrão
    const proc = spawn(acharClaude(), args, { cwd: t.pasta, env: envClaude(), windowsHide: true, stdio: ['pipe', 'pipe', 'pipe'] });
    let saida = '', falha = '';
    const prazo = setTimeout(() => proc.kill(), 4 * 60 * 1000);
    proc.stdout.on('data', d => { saida += d; });
    proc.stderr.on('data', d => { falha += d; });
    proc.on('error', e => { clearTimeout(prazo); erro(e); });
    proc.on('close', () => {
      clearTimeout(prazo);
      try {
        const resposta = String(JSON.parse(saida).result || '');
        const pecas = limparPecas(JSON.parse(resposta.slice(resposta.indexOf('{'), resposta.lastIndexOf('}') + 1)).pecas);
        if (!pecas.length) throw new Error('a IA não achou peças nessa imagem');
        ok(pecas);
      } catch (e) { erro(new Error('não consegui marcar as peças: ' + (falha.trim().slice(0, 200) || e.message))); }
    });
    proc.stdin.end(PEDIDO_PECAS(path.basename(t.imagem)));
  });
}

function extrair(t) {
  ocupado = true;
  t.estado = 'extraindo'; t.aviso = ''; t.feitas = [];
  const saida = path.join(t.pasta, 'PECAS');
  fs.mkdirSync(saida, { recursive: true });
  const lista = path.join(t.pasta, 'pecas.json');
  fs.writeFileSync(lista, JSON.stringify({ imagem: t.imagem, saida, pecas: t.pecas }, null, 2), 'utf8');
  const proc = spawn('powershell', ['-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-File',
    path.join(__dirname, 'extrair.ps1'), '-Lista', lista], { windowsHide: true, stdio: ['ignore', 'pipe', 'pipe'] });
  let resto = '', falha = '';
  const prazo = setTimeout(() => proc.kill(), 20 * 60 * 1000);
  proc.stdout.on('data', d => {
    const linhas = (resto + d).split(/\r?\n/); resto = linhas.pop();
    for (const l of linhas) {
      if (l.startsWith('COREL ERRO')) t.aviso = 'As peças saíram, mas não juntei no Corel: ' + l.slice(11, 200);
      const m = l.match(/^PECA (\d+) (OK|ERRO) ?(.*)$/);
      if (m) t.feitas.push({ indice: Number(m[1]), ok: m[2] === 'OK', detalhe: m[3] });
    }
  });
  proc.stderr.on('data', d => { falha += d; });
  proc.on('close', codigo => {
    clearTimeout(prazo); ocupado = false;
    t.estado = codigo === 0 ? 'pronto' : 'erro';
    if (codigo !== 0) t.aviso = falha.trim().slice(0, 300) || 'a extração parou antes do fim';
  });
}

const resumo = (id, t) => ({
  ok: true, id, estado: t.estado, aviso: t.aviso, pasta: t.pasta, pecas: t.pecas, feitas: t.feitas,
  arquivos: (() => { try { return fs.readdirSync(path.join(t.pasta, 'PECAS')); } catch (e) { return []; } })()
});

const MIME = { '.png': 'image/png', '.jpg': 'image/jpeg', '.ai': 'application/postscript' };
function mandarArquivo(res, arquivo) {
  if (!fs.existsSync(arquivo)) return json(res, 404, { ok: false, motivo: 'arquivo não encontrado' });
  res.writeHead(200, { 'Content-Type': MIME[path.extname(arquivo).toLowerCase()] || 'application/octet-stream', 'Cache-Control': 'no-store' });
  fs.createReadStream(arquivo).pipe(res);
}

/* só atende o próprio computador: outro site aberto no navegador não manda nada aqui */
const meus = [`localhost:${PORTA}`, `127.0.0.1:${PORTA}`];
const permitido = req => meus.includes(req.headers.host) &&
  (!req.headers.origin || meus.includes(req.headers.origin.replace(/^http:\/\//, '')));

async function atender(req, res) {
  if (!permitido(req)) return json(res, 403, { ok: false, motivo: 'origem recusada' });
  const url = new URL(req.url, 'http://localhost');
  const rota = url.pathname;

  if (rota === '/' && req.method === 'GET') {
    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' });
    return fs.createReadStream(path.join(__dirname, 'index.html')).pipe(res);
  }
  if (rota === '/api/imagem' && req.method === 'PUT') {
    const cliente = limparNome(url.searchParams.get('cliente')).toUpperCase();
    if (!cliente) return json(res, 400, { ok: false, motivo: 'diga o nome do cliente' });
    const dados = await lerCorpo(req, MAX_IMAGEM);
    const ext = dados.slice(0, 4).toString('hex') === '89504e47' ? '.png' : dados.slice(0, 2).toString('hex') === 'ffd8' ? '.jpg' : '';
    if (!ext) return json(res, 400, { ok: false, motivo: 'mande uma imagem JPG ou PNG' });
    const pasta = path.join(ARTES, cliente, 'EXTRACAO ' + carimbo());
    fs.mkdirSync(pasta, { recursive: true });
    const imagem = path.join(pasta, 'original' + ext);
    fs.writeFileSync(imagem, dados);
    const id = crypto.randomUUID();
    trabalhos.set(id, { pasta, imagem, pecas: [], estado: 'enviado', aviso: '', feitas: [] });
    return json(res, 200, { ok: true, id, pasta });
  }

  const m = rota.match(/^\/api\/t\/([0-9a-f-]+)(?:\/(marcar|extrair|original|peca))?$/);
  const t = m && trabalhos.get(m[1]);
  if (!t) return json(res, 404, { ok: false, motivo: 'não encontrado (o programa reiniciou? envie a imagem de novo)' });
  const acao = m[2];
  if (!acao && req.method === 'GET') return json(res, 200, resumo(m[1], t));
  if (acao === 'original' && req.method === 'GET') return mandarArquivo(res, t.imagem);
  if (acao === 'peca' && req.method === 'GET') return mandarArquivo(res, path.join(t.pasta, 'PECAS', path.basename(url.searchParams.get('nome') || '')));
  if (acao === 'marcar' && req.method === 'POST') {
    t.pecas = await acharPecas(t);
    return json(res, 200, resumo(m[1], t));
  }
  if (acao === 'extrair' && req.method === 'POST') {
    if (ocupado) return json(res, 409, { ok: false, motivo: 'já tem uma extração rodando, espere terminar' });
    const pecas = limparPecas(JSON.parse((await lerCorpo(req, 100 * 1024)).toString('utf8') || '{}').pecas);
    if (!pecas.length) return json(res, 400, { ok: false, motivo: 'marque pelo menos uma peça' });
    t.pecas = pecas;
    extrair(t);
    return json(res, 200, resumo(m[1], t));
  }
  json(res, 404, { ok: false, motivo: 'rota desconhecida' });
}

http.createServer((req, res) => {
  atender(req, res).catch(e => { if (!res.headersSent) json(res, 500, { ok: false, motivo: e.message }); });
}).listen(PORTA, '127.0.0.1', () => console.log(`Extrair arte em http://localhost:${PORTA}`));
