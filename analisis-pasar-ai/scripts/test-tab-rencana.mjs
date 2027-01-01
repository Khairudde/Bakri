import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const js = fs.readFileSync(path.join(root, "web/assets/index-CCey3naB.js"), "utf8");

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

const sandbox = { Date };
vm.createContext(sandbox);
vm.runInContext(
  [
    "var U = [`scalping`, `intraday`, `swing`];",
    "function xc(e){ return `${e.assetId}::${e.exchange}::${e.marketType}::${e.method}`; }",
    "function K(){ return {}; }",
    extract("rencanaMasihBerlaku"),
    extract("rencanaStatisAi"),
    extract("rencanaAiUntukAset"),
    "this.rencanaStatisAi = rencanaStatisAi; this.rencanaAiUntukAset = rencanaAiUntukAset;",
  ].join("\n"),
  sandbox,
);

const live = {
  source: "ai",
  status: "waiting",
  entry: 100,
  expiresAt: Date.now() + 60_000,
  assetId: "btc-usd",
  method: "intraday",
  key: "btc-usd::okx::spot::intraday",
};
if (!sandbox.rencanaStatisAi(live)) throw new Error("rencana AI berlaku harus masuk");
if (sandbox.rencanaStatisAi({ ...live, source: "technical" })) {
  throw new Error("rencana teknikal tidak boleh masuk tab");
}
if (sandbox.rencanaStatisAi({ ...live, status: "hold" })) {
  throw new Error("rencana hold tidak boleh masuk tab");
}
if (sandbox.rencanaStatisAi({ ...live, expiresAt: Date.now() - 1 })) {
  throw new Error("rencana kedaluwarsa tidak boleh masuk tab");
}

const plans = {
  "btc-usd::okx::spot::intraday": live,
  "eth-usd::okx::spot::intraday": { ...live, assetId: "eth-usd", source: "technical", key: "eth-usd::okx::spot::intraday" },
};
const btc = sandbox.rencanaAiUntukAset({ id: "btc-usd" }, "okx", "spot", plans);
const eth = sandbox.rencanaAiUntukAset({ id: "eth-usd" }, "okx", "spot", plans);
const sol = sandbox.rencanaAiUntukAset({ id: "sol-usd" }, "okx", "spot", plans);
if (btc.length !== 1) throw new Error("BTC dengan rencana AI harus masuk tab");
if (eth.length !== 0) throw new Error("ETH tanpa rencana AI tidak boleh masuk tab");
if (sol.length !== 0) throw new Error("aset tanpa rencana tidak boleh masuk tab");
if (!js.includes("`Sinyal A/B`") || !js.includes("Belum ada sinyal Grade A/B aktif saat ini")) {
  throw new Error("tab Sinyal A/B berubah");
}
console.log("OK  tab Rencana Statis hanya aset yang sudah punya rencana AI");
