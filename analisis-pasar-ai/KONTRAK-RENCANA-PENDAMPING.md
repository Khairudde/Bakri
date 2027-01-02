# Kontrak rencana statis AI Pendamping

Cabang pendamping: `cursor/apk-pendamping-ai-0685` (v1.0.5).
Penerima: Analisis Pasar AI.

Jangan menulis ke `POST /titip/<id>`. Jalur itu milik titipan pasar dan mengganti seluruh payload perangkat.

## Jalur terpisah

Pendamping menulis:

- `POST https://pasar-siaga.apps.grok.bot/titip-pendamping/<id>`
- atau alat MCP `titip_rencana_pendamping` pada `/mcp/<id>`
- MCP lokal pasar: `POST http://127.0.0.1:<port>/titip-pendamping`

Pasar membaca:

- `GET /titip-pendamping/<id>`
- alat MCP `daftar_rencana_pendamping`

`<id>` sama dengan id pada URL MCP pasar.

Isi kiriman: array `rencana` atau `rencanaStatis`. Tiap baris memakai field v1.0.5: `source`, `sourceLabel`, `status` (`waiting`), `tp1Hit`, `symbol`, `assetId`, `method`, `side`, `orderKind`, `entry`, `stopLoss`, `takeProfit1`, `takeProfit2`, `takeProfit3`, `riskReward`, `lockedAt`, `expiresAt`, `alasan`.

Pasar menolak data kurang dan R:R ke TP1 di bawah 1,80. Level harga tidak dikarang. Exchange dan marketType diisi dari broker yang sedang dipilih. Rencana hanya dikunci jika koin itu sedang punya sinyal live BUY atau SELL untuk metode yang sama.

Rencana yang lolos masuk peta rencana lokal dan tampil di kartu koin serta tab Rencana. Notifikasi tetap dari Analisis Pasar AI. Server MCP tidak mengirim notifikasi.

Pendamping v1.0.5 belum menulis ke jalur ini.