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

const sandbox = {};
vm.createContext(sandbox);
vm.runInContext(
  [
    extract("bacaVonisAi"),
    extract("vonisJebakan"),
    "this.bacaVonisAi = bacaVonisAi; this.vonisJebakan = vonisJebakan;",
  ].join("\n"),
  sandbox,
);

const trap = sandbox.bacaVonisAi('catatan\n```json\n{"jebakan":true,"keputusan":"tunggu"}\n```');
const real = sandbox.bacaVonisAi('{"jebakan":false,"keputusan":"rilis","entry":1}');
if (!trap || !sandbox.vonisJebakan(trap)) throw new Error("jebakan harus ditahan");
if (!real || sandbox.vonisJebakan(real)) throw new Error("peluang asli tidak boleh dianggap jebakan");
if (sandbox.bacaVonisAi("bukan json") !== null) throw new Error("teks rusak harus gagal dibaca");
if (!sandbox.vonisJebakan({ keputusan: "TUNGGU" })) throw new Error("TUNGGU harus ditahan");
console.log("OK  gerbang AI membaca jebakan, peluang asli, dan JSON rusak");
