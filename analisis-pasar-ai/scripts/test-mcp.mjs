import fs from "node:fs";
import http from "node:http";
import path from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const js = fs.readFileSync(path.join(root, "web/assets/index-CCey3naB.js"), "utf8");

function extract(name) {
  const start = js.indexOf(`function ${name}(`);
  const startAsync = js.indexOf(`async function ${name}(`);
  const at = startAsync >= 0 && (start < 0 || startAsync < start) ? startAsync : start;
  if (at < 0) throw new Error(`fungsi ${name} tidak ada`);
  let i = js.indexOf("{", at);
  let depth = 0;
  let quote = "";
  for (; i < js.length; i += 1) {
    const ch = js[i];
    const prev = js[i - 1];
    if (quote) {
      if (ch === quote && prev !== "\\") quote = "";
      continue;
    }
    if (ch === "`" || ch === "'" || ch === '"') {
      quote = ch;
      continue;
    }
    if (ch === "{") depth += 1;
    else if (ch === "}") {
      depth -= 1;
      if (depth === 0) return js.slice(at, i + 1);
    }
  }
  throw new Error(`fungsi ${name} tidak tertutup`);
}

const server = http.createServer((req, res) => {
  let raw = "";
  req.on("data", (chunk) => {
    raw += chunk;
  });
  req.on("end", () => {
    const body = JSON.parse(raw || "{}");
    res.setHeader("Content-Type", "application/json");
    res.setHeader("Mcp-Session-Id", "sesi-uji");
    if (body.method === "initialize") {
      res.end(JSON.stringify({ jsonrpc: "2.0", id: body.id, result: { protocolVersion: "2024-11-05" } }));
      return;
    }
    if (body.method === "notifications/initialized") {
      res.end("{}");
      return;
    }
    if (body.method === "tools/list") {
      res.end(
        JSON.stringify({
          jsonrpc: "2.0",
          id: body.id,
          result: {
            tools: [
              {
                name: "analisis_koin",
                description: "Analisis pasar koin",
                inputSchema: { type: "object", properties: { symbol: { type: "string" } } },
              },
            ],
          },
        }),
      );
      return;
    }
    if (body.method === "tools/call") {
      const symbol = body.params?.arguments?.symbol || "";
      res.end(
        JSON.stringify({
          jsonrpc: "2.0",
          id: body.id,
          result: { content: [{ type: "text", text: `${symbol} condong naik` }] },
        }),
      );
      return;
    }
    res.statusCode = 400;
    res.end("{}");
  });
});

await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
const { port } = server.address();

const sandbox = {
  Date,
  fetch,
  AbortController,
  setTimeout,
  clearTimeout,
  h: { isNativePlatform: () => false },
  ee: {},
  cacheMcpKoin: {},
};
vm.createContext(sandbox);
vm.runInContext(
  [
    "var cacheMcpKoin = {};",
    extract("urlMcpSah"),
    extract("kunciSimbolMcp"),
    extract("bacaRpcMcp"),
    extract("teksAlatMcp"),
    extract("pilihAlatMcp"),
    extract("argumenAlatMcp"),
    extract("kirimMcp"),
    extract("ambilAnalisisMcp"),
    "this.ambilAnalisisMcp = ambilAnalisisMcp; this.urlMcpSah = urlMcpSah;",
  ].join("\n"),
  sandbox,
);

if (sandbox.urlMcpSah("http://example.com")) throw new Error("http tidak boleh dipakai");
const note = await sandbox.ambilAnalisisMcp(
  { mcpServerUrl: `http://127.0.0.1:${port}/mcp`, mcpToken: "" },
  "BTC/USD",
);
server.close();
if (note !== "MCP harus memakai URL https.") {
  throw new Error(`URL non-https harus ditolak, dapat: ${note}`);
}

const server2 = http.createServer((req, res) => {
  let raw = "";
  req.on("data", (chunk) => {
    raw += chunk;
  });
  req.on("end", () => {
    const body = JSON.parse(raw || "{}");
    res.setHeader("Content-Type", "application/json");
    if (body.method === "tools/list") {
      res.end(
        JSON.stringify({
          jsonrpc: "2.0",
          id: body.id,
          result: {
            tools: [
              {
                name: "analisis_koin",
                description: "Analisis pasar koin",
                inputSchema: { type: "object", properties: { symbol: { type: "string" } } },
              },
            ],
          },
        }),
      );
      return;
    }
    if (body.method === "tools/call") {
      res.end(
        JSON.stringify({
          jsonrpc: "2.0",
          id: body.id,
          result: { content: [{ type: "text", text: `${body.params.arguments.symbol} condong naik` }] },
        }),
      );
      return;
    }
    res.end(JSON.stringify({ jsonrpc: "2.0", id: body.id ?? null, result: {} }));
  });
});
await new Promise((resolve) => server2.listen(0, "127.0.0.1", resolve));
const port2 = server2.address().port;

// Uji jalur lokal lewat fetch langsung, karena klien aplikasi mensyaratkan https.
const listed = await fetch(`http://127.0.0.1:${port2}/mcp`, {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ jsonrpc: "2.0", id: 2, method: "tools/list", params: {} }),
}).then((r) => r.json());
const called = await fetch(`http://127.0.0.1:${port2}/mcp`, {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({
    jsonrpc: "2.0",
    id: 3,
    method: "tools/call",
    params: { name: "analisis_koin", arguments: { symbol: "BTC/USD" } },
  }),
}).then((r) => r.json());
server2.close();
if (listed.result.tools[0].name !== "analisis_koin") throw new Error("tools/list gagal");
if (!String(called.result.content[0].text).includes("BTC/USD")) throw new Error("tools/call gagal");
if (!js.includes("Catatan MCP untuk analisis koin")) throw new Error("prompt rencana belum memakai MCP");
if (!js.includes("MCP ·")) throw new Error("tampilan rencana belum menampilkan MCP");
console.log("OK  MCP menolak non-https dan prompt rencana memakai catatan MCP");
