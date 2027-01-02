/* Logika bersama APK pendamping. Tidak menyimpan kunci API. */
(function (root) {
  const MCP_BAWAAN = "https://pasar-siaga.apps.grok.bot";
  const MANIFEST_UPDATE =
    "https://raw.githubusercontent.com/Khairudde/Bakri/cursor/apk-pendamping-ai-0685/unduh/pendamping-versi.json";
  const OPENAI_BAWAAN = "https://api.openai.com/v1";
  const GEMINI_BAWAAN = "https://generativelanguage.googleapis.com/v1beta";
  const FILTER_MODEL =
    /embedding|whisper|tts|moderation|dall-e|gpt-image|imagen|sora|realtime|audio|transcribe|rerank|disabled|sold out|fake-openai/i;

  function rapikanUrl(url, cadangan) {
    const bersih = String(url || "")
      .trim()
      .replace(/\/+$/, "");
    return bersih || cadangan || "";
  }

  function parseJsonAman(teks) {
    if (teks && typeof teks === "object") return teks;
    try {
      return JSON.parse(String(teks || ""));
    } catch {
      return null;
    }
  }

  function ambilDaftarModelOpenAi(payload) {
    const data = payload && Array.isArray(payload.data) ? payload.data : [];
    const ids = [];
    const sudah = new Set();
    for (const item of data) {
      const id = item && typeof item.id === "string" ? item.id.trim() : "";
      if (!id || sudah.has(id) || FILTER_MODEL.test(id)) continue;
      sudah.add(id);
      ids.push(id);
    }
    ids.sort((a, b) => a.localeCompare(b));
    return ids;
  }

  function ambilDaftarModelDariJawaban(payload) {
    const gemini = ambilDaftarModelGemini(payload);
    if (gemini.length) return gemini;
    return ambilDaftarModelOpenAi(payload);
  }

  function ambilDaftarModelGemini(payload) {
    const data = payload && Array.isArray(payload.models) ? payload.models : [];
    const ids = [];
    const sudah = new Set();
    for (const item of data) {
      const nama = item && typeof item.name === "string" ? item.name.trim() : "";
      const id = nama.replace(/^models\//, "");
      const metode = Array.isArray(item?.supportedGenerationMethods)
        ? item.supportedGenerationMethods
        : [];
      if (!id || sudah.has(id)) continue;
      if (metode.length && !metode.includes("generateContent")) continue;
      if (FILTER_MODEL.test(id)) continue;
      sudah.add(id);
      ids.push(id);
    }
    ids.sort((a, b) => a.localeCompare(b));
    return ids;
  }

  function uraikanMcp(urlMentah) {
    const mentah = rapikanUrl(urlMentah, MCP_BAWAAN);
    const cocok = mentah.match(
      /^(https?:\/\/[A-Za-z0-9.-]+(?::\d+)?)(?:\/mcp\/([A-Za-z0-9_-]{16,80}))?$/i,
    );
    if (!cocok) {
      return { ok: false, alasan: "URL MCP tidak sah." };
    }
    return {
      ok: true,
      basis: cocok[1],
      id: cocok[2] || "",
      urlLengkap: cocok[2] ? `${cocok[1]}/mcp/${cocok[2]}` : cocok[1],
    };
  }

  function angka(nilai) {
    const n = Number(nilai);
    return Number.isFinite(n) ? n : 0;
  }

  function rrDariRencana(item) {
    const tertulis = angka(item?.riskReward ?? item?.rr ?? item?.risk_reward);
    if (tertulis > 0) return tertulis;
    const entry = angka(item?.entry);
    const sl = angka(item?.stopLoss ?? item?.sl);
    const tp1 = angka(item?.takeProfit1 ?? item?.tp1);
    const risiko = Math.abs(entry - sl);
    if (!(entry > 0 && sl > 0 && tp1 > 0 && risiko > 0)) return 0;
    return Math.abs(tp1 - entry) / risiko;
  }

  function teksAlat(hasilRpc) {
    const isi = hasilRpc?.result?.content;
    if (Array.isArray(isi) && isi[0] && typeof isi[0].text === "string") {
      return isi[0].text;
    }
    if (typeof hasilRpc?.result === "string") return hasilRpc.result;
    return "";
  }

  function kumpulRencanaDariTeks(teks) {
    const json = parseJsonAman(teks);
    if (!json) return [];
    if (Array.isArray(json)) return json;
    if (Array.isArray(json.rencana)) return json.rencana;
    if (Array.isArray(json.hasil)) return json.hasil;
    if (Array.isArray(json.sinyal)) return json.sinyal;
    return [];
  }

  function urlTitipPendamping(uraian) {
    if (!uraian || !uraian.ok || !uraian.id || !uraian.basis) return "";
    return `${uraian.basis}/titip-pendamping/${uraian.id}`;
  }

  function pesanTitipPendamping(status, body) {
    if (status === 404) {
      return {
        ok: false,
        hidup: false,
        pesan: "Jalur /titip-pendamping belum hidup (HTTP 404). Rencana tetap di pendamping dan belum terkirim.",
      };
    }
    if (!(status >= 200 && status < 300)) {
      return {
        ok: false,
        hidup: status > 0,
        pesan: `Titip rencana pendamping gagal. HTTP ${status || 0}.`,
      };
    }
    const diterima = Number(body && body.diterima);
    return {
      ok: true,
      hidup: true,
      diterima: Number.isFinite(diterima) ? diterima : null,
      pesan: Number.isFinite(diterima)
        ? `Rencana lolos dikirim ke /titip-pendamping. Diterima ${diterima}.`
        : "Rencana lolos dikirim ke /titip-pendamping.",
    };
  }

  function masaBerlakuMs(metode) {
    if (metode === "scalping") return 36e5;
    if (metode === "swing") return 6048e5;
    return 864e5;
  }

  function strategiDariVonis(sinyal, vonis) {
    const symbol = String(sinyal?.symbol || sinyal?.assetId || "").trim();
    const metode = String(sinyal?.method || sinyal?.metode || "").trim().toLowerCase();
    const bias = String(sinyal?.bias || sinyal?.side || sinyal?.arah || "").trim();
    const dasar = {
      symbol,
      method: metode,
      bias,
      waktu: Date.now(),
      entry: null,
      stopLoss: null,
      takeProfit1: null,
      riskReward: null,
    };
    if (!symbol) {
      return { ...dasar, status: "dilewati", alasan: "Nama koin tidak ada di data MCP. Rencana tidak dibuat." };
    }
    if (metode !== "scalping" && metode !== "intraday" && metode !== "swing") {
      return { ...dasar, status: "dilewati", alasan: "Metode sinyal tidak ada di data MCP. Rencana tidak dibuat." };
    }
    if (!bias) {
      return { ...dasar, status: "dilewati", alasan: "Arah sinyal tidak ada di data MCP. Rencana tidak dibuat." };
    }
    if (!vonis || typeof vonis !== "object") {
      return { ...dasar, status: "dilewati", alasan: "Jawaban nilai_sinyal tidak terbaca. Rencana tidak dibuat." };
    }
    if (vonis.jebakan !== false || vonis.keputusan !== "rilis") {
      return {
        ...dasar,
        status: "dilewati",
        alasan: vonis.alasan || "MCP tidak merilis rencana untuk sinyal ini.",
      };
    }
    const entry = angka(vonis.entry);
    const sl = angka(vonis.stopLoss);
    const tp1 = angka(vonis.takeProfit1);
    const tp2 = angka(vonis.takeProfit2);
    const tp3 = angka(vonis.takeProfit3);
    let rr = angka(vonis.riskReward);
    if (rr <= 0 && entry > 0 && sl > 0 && tp1 > 0 && Math.abs(entry - sl) > 0) {
      rr = Math.abs(tp1 - entry) / Math.abs(entry - sl);
    }
    const level = {
      ...dasar,
      entry: entry > 0 ? entry : null,
      stopLoss: sl > 0 ? sl : null,
      takeProfit1: tp1 > 0 ? tp1 : null,
      riskReward: rr > 0 ? rr : null,
    };
    if (!(entry > 0 && sl > 0 && tp1 > 0 && tp2 > 0 && tp3 > 0)) {
      return { ...level, status: "dilewati", alasan: "Data MCP kurang. Rencana tidak dibuat." };
    }
    if (rr + 1e-8 < 1.8) {
      return { ...level, status: "dilewati", alasan: "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat." };
    }
    const side = String(vonis.side || "");
    if (side !== "long" && side !== "short") {
      return { ...level, status: "dilewati", alasan: "Sisi rencana tidak ada di data MCP. Rencana tidak dibuat." };
    }
    const urut = side === "short"
      ? tp3 < tp2 && tp2 < tp1 && tp1 < entry && sl > entry
      : tp3 > tp2 && tp2 > tp1 && tp1 > entry && sl < entry;
    if (!urut) {
      return { ...level, status: "dilewati", alasan: "Level MCP tidak tersusun rapi. Rencana tidak dibuat." };
    }
    const sekarang = Date.now();
    const rencana = {
      source: "ai",
      sourceLabel: "Pendamping",
      status: "waiting",
      tp1Hit: false,
      symbol,
      assetId: sinyal.assetId || symbol,
      method: metode,
      side,
      orderKind: vonis.orderKind || (side === "short" ? "SELL LIMIT" : "BUY LIMIT"),
      entry,
      stopLoss: sl,
      takeProfit1: tp1,
      takeProfit2: tp2,
      takeProfit3: tp3,
      riskReward: rr,
      lockedAt: sekarang,
      expiresAt: sekarang + masaBerlakuMs(metode),
      alasan: vonis.alasan || "Level dari candle MCP.",
    };
    return {
      ...level,
      status: "layak",
      alasan: "Rencana statis dari sinyal MCP. R:R ke TP1 minimal 1,80.",
      rencana,
    };
  }

  function nilaiKelayakan(item) {
    const rr = rrDariRencana(item);
    const entry = angka(item?.entry);
    const sl = angka(item?.stopLoss ?? item?.sl);
    const tp1 = angka(item?.takeProfit1 ?? item?.tp1);
    if (item?.layak === false || item?.jebakan === true) {
      return {
        status: "dilewati",
        alasan: item.alasan || "MCP menandai setup ini tidak layak.",
        rr,
      };
    }
    if (!(entry > 0 && sl > 0 && tp1 > 0)) {
      return {
        status: "dilewati",
        alasan: "Data MCP kurang. Rencana tidak dibuat.",
        rr,
      };
    }
    if (rr + 1e-8 < 1.8) {
      return {
        status: "dilewati",
        alasan: "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat.",
        rr,
      };
    }
    return { status: "layak", alasan: "Level dari data MCP. R:R ke TP1 minimal 1,80.", rr };
  }

  function susunHasilAnalisa(paket) {
    const sekarang = Date.now();
    const baris = [];
    const terlihat = new Set();
    const sumber = []
      .concat(paket.rencana || [])
      .concat(paket.siaga || [])
      .concat(paket.sinyal || []);

    if (!paket.adaTitipan) {
      return {
        waktu: sekarang,
        pesan: "Belum ada data MCP. Analisa tidak dikarang.",
        hasil: [],
      };
    }

    for (const item of sumber) {
      if (!item || typeof item !== "object") continue;
      const symbol = String(item.symbol || item.assetId || item.koin || "").trim();
      if (!symbol) continue;
      const metode = String(item.method || item.metode || "intraday").toLowerCase();
      const kunci = `${symbol}|${metode}`;
      if (terlihat.has(kunci)) continue;
      terlihat.add(kunci);
      const nilai = nilaiKelayakan(item);
      baris.push({
        symbol,
        method: metode,
        status: nilai.status,
        alasan: nilai.alasan,
        riskReward: nilai.rr || null,
        entry: angka(item.entry) || null,
        stopLoss: angka(item.stopLoss ?? item.sl) || null,
        takeProfit1: angka(item.takeProfit1 ?? item.tp1) || null,
        waktu: sekarang,
      });
    }

    if (!baris.length) {
      return {
        waktu: sekarang,
        pesan: "MCP terhubung, tetapi candle atau rencana belum cukup. Analisa tidak dikarang.",
        hasil: [],
      };
    }
    return {
      waktu: sekarang,
      pesan: `${baris.length} hasil dari data MCP.`,
      hasil: baris,
    };
  }

  const api = {
    MCP_BAWAAN,
    MANIFEST_UPDATE,
    OPENAI_BAWAAN,
    GEMINI_BAWAAN,
    rapikanUrl,
    parseJsonAman,
    ambilDaftarModelOpenAi,
    ambilDaftarModelGemini,
    ambilDaftarModelDariJawaban,
    uraikanMcp,
    rrDariRencana,
    teksAlat,
    kumpulRencanaDariTeks,
    nilaiKelayakan,
    susunHasilAnalisa,
    strategiDariVonis,
    masaBerlakuMs,
    urlTitipPendamping,
    pesanTitipPendamping,
  };

  if (typeof module !== "undefined" && module.exports) {
    module.exports = api;
  }
  root.PendampingInti = api;
})(typeof globalThis !== "undefined" ? globalThis : this);
