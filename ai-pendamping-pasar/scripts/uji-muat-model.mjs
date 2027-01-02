import { createServer } from "node:http";
import { createRequire } from "node:module";
import { spawn } from "node:child_process";
import { setTimeout as delay } from "node:timers/promises";
import { fileURLToPath } from "node:url";
import path from "node:path";

const require = createRequire(import.meta.url);
const inti = require("../android/assets/www/inti.js");
const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const www = path.join(root, "android/assets/www");

const MODEL_A = "uji-chat-alpha";
const MODEL_B = "uji-chat-beta";
const MODEL_SKIP = "whisper-1";

function json(res, code, body) {
  const payload = JSON.stringify(body);
  res.writeHead(code, {
    "Content-Type": "application/json",
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Headers": "Authorization, Content-Type, Accept, x-goog-api-key",
    "Content-Length": Buffer.byteLength(payload),
  });
  res.end(payload);
}

function mulaiTiruan(port) {
  const server = createServer((req, res) => {
    if (req.method === "OPTIONS") {
      res.writeHead(204, {
        "Access-Control-Allow-Origin": "*",
        "Access-Control-Allow-Headers": "Authorization, Content-Type, Accept, x-goog-api-key",
        "Access-Control-Allow-Methods": "GET,POST,OPTIONS",
      });
      res.end();
      return;
    }
    const url = new URL(req.url || "/", `http://127.0.0.1:${port}`);
    if (url.pathname === "/v1/models") {
      json(res, 200, {
        object: "list",
        data: [
          { id: MODEL_B, object: "model" },
          { id: MODEL_A, object: "model" },
          { id: MODEL_SKIP, object: "model" },
        ],
      });
      return;
    }
    if (url.pathname === "/v1/chat/completions" && req.method === "POST") {
      json(res, 200, { choices: [{ message: { content: "siap" } }] });
      return;
    }
    if (url.pathname === "/v1beta/models") {
      json(res, 200, {
        models: [
          { name: "models/gemini-uji-alpha", supportedGenerationMethods: ["generateContent"] },
          { name: "models/gemini-uji-beta", supportedGenerationMethods: ["generateContent"] },
          { name: "models/gemini-embed", supportedGenerationMethods: ["embedContent"] },
        ],
      });
      return;
    }
    json(res, 404, { error: { message: "tidak ada" } });
  });
  return new Promise((resolve) => server.listen(port, "127.0.0.1", () => resolve(server)));
}

function mulaiStatis(port, akar) {
  const server = createServer(async (req, res) => {
    const url = new URL(req.url || "/", `http://127.0.0.1:${port}`);
    const file = url.pathname === "/" ? "/index.html" : url.pathname;
    const target = path.join(akar, path.normalize(file).replace(/^\/+/, ""));
    if (!target.startsWith(akar)) {
      res.writeHead(403);
      res.end();
      return;
    }
    try {
      const fs = await import("node:fs/promises");
      const data = await fs.readFile(target);
      const type = target.endsWith(".css")
        ? "text/css"
        : target.endsWith(".js")
          ? "text/javascript"
          : "text/html";
      res.writeHead(200, { "Content-Type": type });
      res.end(data);
    } catch {
      res.writeHead(404);
      res.end("tidak ada");
    }
  });
  return new Promise((resolve) => server.listen(port, "127.0.0.1", () => resolve(server)));
}

async function ujiInti() {
  const daftar = inti.ambilDaftarModelOpenAi({
    data: [{ id: MODEL_B }, { id: MODEL_A }, { id: MODEL_SKIP }, { id: MODEL_A }],
  });
  if (daftar.join(",") !== `${MODEL_A},${MODEL_B}`) {
    throw new Error("inti daftar model salah: " + daftar.join(","));
  }
  const layak = inti.nilaiKelayakan({ entry: 100, stopLoss: 95, takeProfit1: 110, riskReward: 2 });
  if (layak.status !== "layak") throw new Error("R:R 2 harus layak");
  const tolak = inti.nilaiKelayakan({ entry: 100, stopLoss: 95, takeProfit1: 106, riskReward: 1.2 });
  if (tolak.status !== "dilewati") throw new Error("R:R 1,2 harus dilewati");
  const kosong = inti.susunHasilAnalisa({ adaTitipan: false, rencana: [], sinyal: [], siaga: [] });
  if (kosong.hasil.length) throw new Error("tanpa data MCP tidak boleh ada hasil");
  const strategi = inti.strategiDariVonis(
    { symbol: "BTC/USD", method: "intraday", bias: "BUY" },
    {
      jebakan: false,
      keputusan: "rilis",
      side: "long",
      entry: 100,
      stopLoss: 95,
      takeProfit1: 110,
      takeProfit2: 115,
      takeProfit3: 120,
      riskReward: 2,
      alasan: "Level dari candle MCP.",
    },
  );
  if (strategi.status !== "layak" || !strategi.rencana || strategi.rencana.riskReward < 1.8) {
    throw new Error("strategi MCP yang layak harus menjadi rencana statis");
  }
  if (strategi.rencana.takeProfit2 !== 115 || strategi.rencana.takeProfit3 !== 120) {
    throw new Error("rencana lolos harus membawa TP2 dan TP3 dari MCP");
  }
  const urlTitip = inti.urlTitipPendamping({ ok: true, basis: "https://pasar-siaga.apps.grok.bot", id: "abcdefghijklmnop" });
  if (urlTitip !== "https://pasar-siaga.apps.grok.bot/titip-pendamping/abcdefghijklmnop") {
    throw new Error("URL titip pendamping salah: " + urlTitip);
  }
  if (urlTitip.includes("/titip/") && !urlTitip.includes("/titip-pendamping/")) {
    throw new Error("pendamping tidak boleh memakai POST /titip");
  }
  const belumHidup = inti.pesanTitipPendamping(404, { error: "tidak_ada" });
  if (belumHidup.ok || belumHidup.hidup || !belumHidup.pesan.includes("404")) {
    throw new Error("HTTP 404 tidak boleh dianggap jalur hidup");
  }
  const live = inti.judulPemicuAnalisa("BTC/USD (1H) · LIVE · BUY");
  if (!live || live.jenis !== "live" || live.symbol !== "BTC/USD") {
    throw new Error("judul sinyal live harus memicu analisa");
  }
  if (inti.judulPemicuAnalisa("BTC/USD (1H) · HARGA · NAIK")) {
    throw new Error("notifikasi harga tidak boleh memicu analisa");
  }
  const tanpaCandle = inti.nilaiCandlePasar({ symbol: "BTC/USD", method: "intraday", bias: "BUY" });
  if (!tanpaCandle.jebakan || tanpaCandle.keputusan !== "tunggu") {
    throw new Error("tanpa candle pasar tidak boleh membuat rencana");
  }
  const naik = [];
  for (let i = 0; i < 40; i += 1) {
    const close = 100 + i;
    naik.push({ open: close - 0.4, high: close + 0.6, low: close - 0.8, close });
  }
  const searah = inti.nilaiCandlePasar({ symbol: "BTC/USD", method: "intraday", bias: "BUY", candles: naik });
  if (searah.jebakan || searah.keputusan !== "rilis" || !(searah.riskReward >= 1.8)) {
    throw new Error("candle pasar searah harus bisa merilis rencana: " + searah.alasan);
  }
  const lawan = inti.nilaiCandlePasar({ symbol: "BTC/USD", method: "intraday", bias: "SELL", candles: naik });
  if (!lawan.jebakan) throw new Error("candle pasar yang berlawanan harus dianggap jebakan");
  const turun = [];
  for (let i = 0; i < 40; i += 1) {
    const close = 80 - i * 0.5;
    turun.push({ open: close + 0.2, high: close + 0.4, low: close - 0.3, close });
  }
  const btc = inti.nilaiCandlePasar({ symbol: "BTC/USD", method: "intraday", bias: "BUY", candles: naik });
  const doge = inti.nilaiCandlePasar({ symbol: "DOGE/USD", method: "intraday", bias: "SELL", candles: turun });
  const dogeTanpaCandle = inti.nilaiCandlePasar({ symbol: "DOGE/USD", method: "intraday", bias: "SELL" });
  if (btc.jebakan || btc.keputusan !== "rilis") throw new Error("BTC harus dinilai dari candle BTC");
  if (doge.jebakan || doge.keputusan !== "rilis" || doge.side !== "short") {
    throw new Error("DOGE harus dinilai dari candle DOGE sendiri: " + doge.alasan);
  }
  if (!dogeTanpaCandle.jebakan || !String(dogeTanpaCandle.alasan).includes("DOGE/USD")) {
    throw new Error("DOGE tanpa candle sendiri tidak boleh memakai candle BTC");
  }
  const dogePakaiCandleBtc = inti.nilaiCandlePasar({ symbol: "DOGE/USD", method: "intraday", bias: "SELL", candles: naik });
  if (!dogePakaiCandleBtc.jebakan) {
    throw new Error("sinyal DOGE harus jebakan jika candle yang menempel pada DOGE tidak searah");
  }
  const dogeIdentitasBtc = inti.nilaiCandlePasar({
    symbol: "DOGE/USD",
    assetId: "doge",
    method: "intraday",
    bias: "SELL",
    candleAssetId: "btc",
    candleSymbol: "BTC/USD",
    candles: turun,
  });
  if (!dogeIdentitasBtc.jebakan || !String(dogeIdentitasBtc.alasan).includes("DOGE/USD")) {
    throw new Error("DOGE tidak boleh memakai candle yang identitasnya BTC");
  }
  const btcIdentitasSendiri = inti.nilaiCandlePasar({
    symbol: "BTC/USD",
    assetId: "btc",
    method: "intraday",
    bias: "BUY",
    candleAssetId: "btc",
    candleSymbol: "BTC/USD",
    candles: naik,
  });
  if (btcIdentitasSendiri.jebakan || btcIdentitasSendiri.keputusan !== "rilis") {
    throw new Error("BTC harus dinilai jika identitas candle memang BTC: " + btcIdentitasSendiri.alasan);
  }
  const tolakStrategi = inti.strategiDariVonis(
    { symbol: "ETH/USD", method: "intraday", bias: "SELL" },
    { jebakan: false, keputusan: "rilis", side: "short", entry: 100, stopLoss: 105, takeProfit1: 96, riskReward: 0.8 },
  );
  if (tolakStrategi.status !== "dilewati" || tolakStrategi.rencana) {
    throw new Error("R:R di bawah 1,80 tidak boleh menjadi rencana");
  }
}

async function ujiChrome(halaman, tiruanPort) {
  const chrome = process.env.CHROME || "/opt/google/chrome/google-chrome";
  const skrip = `
    document.getElementById('provider').value = 'custom';
    document.getElementById('provider').dispatchEvent(new Event('change'));
    document.getElementById('customBaseUrl').value = 'http://127.0.0.1:${tiruanPort}/v1';
    document.getElementById('customKey').value = 'kunci-uji-bukan-rahasia';
    document.getElementById('muatModel').click();
    const mulai = Date.now();
    while (Date.now() - mulai < 8000) {
      const pesan = document.getElementById('pesanModel').textContent;
      const opsi = [...document.getElementById('pilihModel').options].map(o => o.value).filter(Boolean);
      if (pesan.includes('model dimuat') && opsi.includes('${MODEL_A}') && opsi.includes('${MODEL_B}') && !opsi.includes('${MODEL_SKIP}')) {
        document.title = 'UJI_OK ' + opsi.join(',');
        break;
      }
      if (pesan && document.getElementById('pesanModel').className.includes('gagal')) {
        document.title = 'UJI_GAGAL ' + pesan;
        break;
      }
      await new Promise(r => setTimeout(r, 100));
    }
    if (!document.title.startsWith('UJI_')) document.title = 'UJI_GAGAL timeout ' + document.getElementById('pesanModel').textContent;
  `;
  const fs = await import("node:fs/promises");
  const dir = path.join(root, "build", "uji-www");
  await fs.mkdir(dir, { recursive: true });
  for (const nama of ["app.js", "app.css", "inti.js"]) {
    await fs.copyFile(path.join(www, nama), path.join(dir, nama));
  }
  const asli = await fs.readFile(path.join(www, "index.html"), "utf8");
  await fs.writeFile(path.join(dir, "index.html"), asli.replace("</body>", `<script>${skrip}</script></body>`));
  const dump = spawn(
    chrome,
    [
      "--headless=new",
      "--disable-gpu",
      "--no-sandbox",
      `--user-data-dir=${path.join(root, "build", "chrome-profil")}`,
      "--virtual-time-budget=12000",
      "--dump-dom",
      `http://127.0.0.1:${halaman}/index.html`,
    ],
    { stdio: ["ignore", "pipe", "pipe"] },
  );
  let out = "";
  let err = "";
  dump.stdout.on("data", (c) => {
    out += c.toString();
  });
  dump.stderr.on("data", (c) => {
    err += c.toString();
  });
  const code = await new Promise((resolve) => dump.on("close", resolve));
  if (code !== 0) throw new Error("chrome gagal " + err.slice(0, 300));
  if (!out.includes("UJI_OK")) {
    const judul = out.match(/<title>([^<]*)<\/title>/);
    throw new Error("daftar model tidak muncul di layar: " + (judul ? judul[1] : out.slice(0, 400)));
  }
  if (!out.includes(">Otomatis<") || !out.includes(">Manual<") || !out.includes("Analisa sekarang")) {
    throw new Error("tombol Otomatis/Manual tidak ada di Analisis Terbaru");
  }
  if (!out.includes(">Update<") || !out.includes("id=\"geminiBaseUrl\"") || !out.includes("id=\"openaiBaseUrl\"")) {
    throw new Error("tombol Update atau Base URL penyedia tidak ada");
  }
  if (!out.includes("Izinkan baca notifikasi rencana")) {
    throw new Error("tombol izin notifikasi rencana tidak ada");
  }
}

async function ujiGemini(halaman, tiruanPort) {
  const chrome = process.env.CHROME || "/opt/google/chrome/google-chrome";
  const skrip = `
    document.getElementById('provider').value = 'gemini';
    document.getElementById('provider').dispatchEvent(new Event('change'));
    document.getElementById('geminiBaseUrl').value = 'http://127.0.0.1:${tiruanPort}/v1beta';
    document.getElementById('geminiKey').value = 'kunci-uji-bukan-rahasia';
    document.getElementById('muatModel').click();
    const mulai = Date.now();
    while (Date.now() - mulai < 8000) {
      const pesan = document.getElementById('pesanModel').textContent;
      const opsi = [...document.getElementById('pilihModel').options].map(o => o.value).filter(Boolean);
      if (pesan.includes('model dimuat') && opsi.includes('gemini-uji-alpha') && opsi.includes('gemini-uji-beta') && !opsi.includes('gemini-embed')) {
        document.title = 'UJI_GEMINI_OK ' + opsi.join(',');
        break;
      }
      if (pesan && document.getElementById('pesanModel').className.includes('gagal')) {
        document.title = 'UJI_GEMINI_GAGAL ' + pesan;
        break;
      }
      await new Promise(r => setTimeout(r, 100));
    }
    if (!document.title.startsWith('UJI_GEMINI_')) document.title = 'UJI_GEMINI_GAGAL timeout ' + document.getElementById('pesanModel').textContent;
  `;
  const fs = await import("node:fs/promises");
  const dir = path.join(root, "build", "uji-www");
  const asli = await fs.readFile(path.join(www, "index.html"), "utf8");
  await fs.writeFile(path.join(dir, "gemini.html"), asli.replace("</body>", `<script>${skrip}</script></body>`));
  const dump = spawn(
    chrome,
    [
      "--headless=new",
      "--disable-gpu",
      "--no-sandbox",
      `--user-data-dir=${path.join(root, "build", "chrome-profil-gemini")}`,
      "--virtual-time-budget=12000",
      "--dump-dom",
      `http://127.0.0.1:${halaman}/gemini.html`,
    ],
    { stdio: ["ignore", "pipe", "pipe"] },
  );
  let out = "";
  dump.stdout.on("data", (c) => {
    out += c.toString();
  });
  const code = await new Promise((resolve) => dump.on("close", resolve));
  if (code !== 0 || !out.includes("UJI_GEMINI_OK")) {
    const judul = out.match(/<title>([^<]*)<\/title>/);
    throw new Error("daftar model Gemini tidak muncul: " + (judul ? judul[1] : out.slice(0, 300)));
  }
}

const tiruanPort = 18791;
const layarPort = 18792;
const fs = await import("node:fs/promises");
const dirUji = path.join(root, "build", "uji-www");
await fs.mkdir(dirUji, { recursive: true });
const tiruan = await mulaiTiruan(tiruanPort);
const layar = await mulaiStatis(layarPort, dirUji);
try {
  await ujiInti();
  const res = await fetch(`http://127.0.0.1:${tiruanPort}/v1/models`, {
    headers: { Authorization: "Bearer kunci-uji-bukan-rahasia" },
  });
  const daftar = inti.ambilDaftarModelOpenAi(await res.json());
  if (!daftar.includes(MODEL_A) || !daftar.includes(MODEL_B) || daftar.includes(MODEL_SKIP)) {
    throw new Error("endpoint tiruan tidak menghasilkan daftar yang benar");
  }
  const chromeAda = await fs
    .access("/opt/google/chrome/google-chrome")
    .then(() => true)
    .catch(() => false);
  if (chromeAda) {
    await ujiChrome(layarPort, tiruanPort);
    console.log("OK  layar memuat model dari endpoint OpenAI-compatible tiruan");
    await ujiGemini(layarPort, tiruanPort);
    console.log("OK  layar memuat model Gemini dari Base URL tiruan");
  } else {
    console.log("OK  daftar model dari endpoint tiruan (Chrome tidak ada, layar tidak dibuka)");
  }
  console.log("OK  muat model", daftar.join(","));
} finally {
  tiruan.close();
  layar.close();
}
