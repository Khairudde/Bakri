# AI Pendamping Pasar

Aplikasi Android terpisah dari Analisis Pasar AI. Package id: `id.analisispasar.pendamping`.

Pengguna menempel kunci API sendiri di HP. Source ini tidak berisi kunci API atau keystore.

## Layar

- Penyedia: OpenAI, Gemini, Custom (OpenAI-Compatible)
- Custom: Base URL, kunci API, Model ID
- Muat Daftar Model mengambil daftar dari penyedia
- Tes Koneksi
- URL MCP bawaan `https://pasar-siaga.apps.grok.bot`
- Saklar latar belakang
- Notifikasi pasar tetap dari Analisis Pasar AI

Analisa hanya dari data MCP. Jika data kurang, rencana tidak dibuat. R:R ke TP1 minimal 1,80.

Tempel URL MCP lengkap dari Pengaturan Analisis Pasar AI (`/mcp/<id>`) supaya pendamping membaca titipan perangkat itu.

## Build

```bash
export ANDROID_HOME="$HOME/android-sdk"
export KEYSTORE=/path/di/luar/repo/ai-pendamping-pasar.keystore
export KEYSTORE_PASS='...'
export KEY_ALIAS=pendamping
bash scripts/build-apk.sh
node scripts/uji-muat-model.mjs
```

Keluaran: `ai-pendamping-pasar/build/ai-pendamping-pasar-v1.0.0.apk`.
