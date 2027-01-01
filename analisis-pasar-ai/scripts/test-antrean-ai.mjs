import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const js = fs.readFileSync(path.join(root, "web/assets/index-CCey3naB.js"), "utf8");
const smali = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/LiveStaticPlan.smali"),
  "utf8",
);
const scanner = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/MarketScanner.smali"),
  "utf8",
);

if (/budget/.test(smali)) throw new Error("batas budget AI masih ada");
if (!/aiPlanQueue/.test(smali) || !/drainQueue/.test(smali)) {
  throw new Error("antrean native tidak ada");
}
if (/resetBudget/.test(scanner) || !/drainQueue/.test(scanner)) {
  throw new Error("scan native masih memakai batas lama");
}
if (!/antreRencanaAi/.test(js) || !/kerjakanAntreanRencanaAi/.test(js)) {
  throw new Error("antrean JS tidak ada");
}

function extract(name) {
  const start = js.indexOf(`function ${name}(`);
  if (start < 0) throw new Error(`fungsi ${name} tidak ada`);
  let i = js.indexOf("{", start);
  let depth = 0;
  for (; i < js.length; i += 1) {
    if (js[i] === "{") depth += 1;
    else if (js[i] === "}") {
      depth -= 1;
      if (depth === 0) return js.slice(start, i + 1);
    }
  }
  throw new Error(`fungsi ${name} tidak tertutup`);
}

const store = new Map();
const sandbox = {
  localStorage: {
    getItem: (k) => (store.has(k) ? store.get(k) : null),
    setItem: (k, v) => store.set(k, String(v)),
  },
  Date,
};
vm.createContext(sandbox);
vm.runInContext(
  [
    "var ANTREAN_AI = `apa.aiPlanQueue`;",
    "function xc(e){ return `${e.assetId}::${e.exchange}::${e.marketType}::${e.method}`; }",
    extract("bacaAntreanAi"),
    extract("tulisAntreanAi"),
    extract("rencanaMasihBerlaku"),
    extract("antreRencanaAi"),
    "this.antreRencanaAi = antreRencanaAi; this.bacaAntreanAi = bacaAntreanAi; this.rencanaMasihBerlaku = rencanaMasihBerlaku;",
  ].join("\n"),
  sandbox,
);

sandbox.antreRencanaAi({
  asset: { id: "btc", symbol: "BTC/USD", decimals: 2, category: "crypto", yahoo: "BTC-USD" },
  exchange: "okx",
  marketType: "spot",
  method: "scalping",
  livePrice: 1,
  liveBias: "BUY",
});
sandbox.antreRencanaAi({
  asset: { id: "eth", symbol: "ETH/USD", decimals: 2, category: "crypto", yahoo: "ETH-USD" },
  exchange: "okx",
  marketType: "spot",
  method: "intraday",
  livePrice: 2,
  liveBias: "SELL",
});
sandbox.antreRencanaAi({
  asset: { id: "btc", symbol: "BTC/USD", decimals: 2, category: "crypto", yahoo: "BTC-USD" },
  exchange: "okx",
  marketType: "spot",
  method: "scalping",
  livePrice: 3,
  liveBias: "BUY",
});
const queue = sandbox.bacaAntreanAi();
if (queue.length !== 2) throw new Error("antrean harus menyimpan tiap sinyal, tanpa batas 3");
if (queue[0].livePrice !== 2 && queue[1].livePrice !== 3) {
  throw new Error("sinyal yang sama harus diperbarui, bukan dibuang");
}
if (sandbox.rencanaMasihBerlaku({ expiresAt: Date.now() + 1000 }) !== true) {
  throw new Error("rencana berlaku harus dikenali");
}
if (sandbox.rencanaMasihBerlaku({ expiresAt: Date.now() - 1000 }) !== false) {
  throw new Error("rencana kedaluwarsa harus dinilai ulang");
}
console.log("OK  antrean AI menyimpan setiap sinyal live tanpa batas 3");
