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

  function angkaCandle(nilai) {
    const n = Number(nilai);
    return Number.isFinite(n) ? n : 0;
  }

  function rapikanCandle(daftar) {
    if (!Array.isArray(daftar)) return [];
    const hasil = [];
    for (const item of daftar) {
      if (!item || typeof item !== "object") continue;
      const open = angkaCandle(item.open ?? item.o);
      const high = angkaCandle(item.high ?? item.h);
      const low = angkaCandle(item.low ?? item.l);
      const close = angkaCandle(item.close ?? item.c);
      if (!(open > 0 && high > 0 && low > 0 && close > 0 && high >= low)) continue;
      hasil.push({ open, high, low, close });
    }
    return hasil;
  }

  function kunciKoin(nilai) {
    return String(nilai || "")
      .trim()
      .toUpperCase()
      .replace(/[^A-Z0-9]+/g, "");
  }

  function candleMilikKoinIni(sinyal) {
    if (!sinyal || typeof sinyal !== "object") return false;
    const idSinyal = kunciKoin(sinyal.assetId || sinyal.symbol);
    const idCandle = kunciKoin(sinyal.candleAssetId || sinyal.candleSymbol);
    if (!idCandle || !idSinyal) return true;
    return idCandle === idSinyal || kunciKoin(sinyal.candleSymbol) === kunciKoin(sinyal.symbol);
  }

  function candleDariSinyal(sinyal) {
    if (!sinyal || typeof sinyal !== "object") return [];
    if (!candleMilikKoinIni(sinyal)) return [];
    return rapikanCandle(sinyal.candles || sinyal.candle || sinyal.candleAktif || sinyal.ohlc);
  }

  function atrCandle(candles, n) {
    if (candles.length < 2) return 0;
    const mulai = Math.max(1, candles.length - n);
    let jumlah = 0;
    let hitung = 0;
    for (let i = mulai; i < candles.length; i += 1) {
      const kini = candles[i];
      const lalu = candles[i - 1];
      const tr = Math.max(kini.high - kini.low, Math.abs(kini.high - lalu.close), Math.abs(kini.low - lalu.close));
      if (tr > 0) {
        jumlah += tr;
        hitung += 1;
      }
    }
    return hitung ? jumlah / hitung : 0;
  }

  function smaCandle(candles, n) {
    if (candles.length < n) return 0;
    const potong = candles.slice(-n);
    return potong.reduce((jumlah, candle) => jumlah + candle.close, 0) / n;
  }

  function swingCandle(candles, jual, harga) {
    for (let i = candles.length - 4; i >= 3; i -= 1) {
      const pivot = candles[i];
      let ok = true;
      for (let j = i - 3; j <= i + 3; j += 1) {
        if (j === i || !candles[j]) continue;
        if (jual ? candles[j].high >= pivot.high : candles[j].low <= pivot.low) {
          ok = false;
          break;
        }
      }
      if (!ok) continue;
      if (jual && pivot.high > harga) return pivot.high;
      if (!jual && pivot.low < harga) return pivot.low;
    }
    return 0;
  }

  function arahCandlePasar(candles) {
    if (candles.length < 35) return "netral";
    const close = candles[candles.length - 1].close;
    const cepat = smaCandle(candles, 20);
    const lambat = smaCandle(candles, 50) || smaCandle(candles, 35);
    if (!(cepat > 0 && lambat > 0 && close > 0)) return "netral";
    if (close > cepat && cepat > lambat) return "long";
    if (close < cepat && cepat < lambat) return "short";
    return "netral";
  }

  function targetCandle(candles, entry, risk, jual, kelipatan) {
    let terbaik = 0;
    for (const candle of candles.slice(-24)) {
      const level = jual ? candle.low : candle.high;
      const reward = jual ? entry - level : level - entry;
      if (reward + 1e-12 < risk * kelipatan) continue;
      if (!terbaik || (jual ? level > terbaik : level < terbaik)) terbaik = level;
    }
    return terbaik;
  }

  function nilaiCandlePasar(sinyal) {
    const symbol = String(sinyal?.symbol || sinyal?.assetId || "").trim() || "koin ini";
    const metode = String(sinyal?.method || sinyal?.metode || "").trim().toLowerCase();
    if (!candleMilikKoinIni(sinyal)) {
      return {
        jebakan: true,
        keputusan: "tunggu",
        alasan: `Candle yang menempel pada ${symbol} bukan candle koin itu. Candle koin lain tidak dipakai. Rencana tidak dibuat.`,
      };
    }
    const candles = candleDariSinyal(sinyal);
    if (!candles.length) {
      return {
        jebakan: true,
        keputusan: "tunggu",
        alasan: `Candle aktif ${symbol} belum ada di titipan pasar. Candle koin lain tidak dipakai. Rencana tidak dibuat.`,
      };
    }
    if (candles.length < 35) {
      return {
        jebakan: true,
        keputusan: "tunggu",
        alasan: `Candle metode ${symbol} belum cukup. Rencana tidak dibuat.`,
        jumlahCandle: candles.length,
      };
    }
    const struktur = metode === "scalping" ? 1.2 : metode === "swing" ? 2 : 1.5;
    const harga = candles[candles.length - 1].close;
    const nilaiAtr = atrCandle(candles, 14);
    if (!(harga > 0 && nilaiAtr > 0)) {
      return { jebakan: true, keputusan: "tunggu", alasan: "Harga atau ATR candle pasar tidak tersedia. Rencana tidak dibuat." };
    }
    const arah = arahCandlePasar(candles);
    if (arah === "netral") {
      return { jebakan: true, keputusan: "tunggu", alasan: "Struktur candle pasar belum searah. Sinyal ditahan.", hargaLive: harga };
    }
    const bias = String(sinyal?.bias || sinyal?.side || "").toUpperCase();
    if (bias.includes("SELL") && arah !== "short") {
      return { jebakan: true, keputusan: "tunggu", alasan: `Arah candle ${symbol} tidak cocok dengan sinyal SELL.` };
    }
    if (bias.includes("BUY") && arah !== "long") {
      return { jebakan: true, keputusan: "tunggu", alasan: `Arah candle ${symbol} tidak cocok dengan sinyal BUY.` };
    }
    const jual = arah === "short";
    const swing = swingCandle(candles, jual, harga);
    const jarak = Math.max(nilaiAtr * struktur, swing > 0 ? Math.abs(harga - swing) : 0);
    const entry = harga;
    const stop = jual ? entry + jarak : entry - jarak;
    const risk = Math.abs(entry - stop);
    if (!(risk > 0 && stop > 0)) {
      return { jebakan: true, keputusan: "tunggu", alasan: "SL dari struktur candle pasar tidak sah. Rencana tidak dibuat." };
    }
    let tp1 = targetCandle(candles, entry, risk, jual, 1.8);
    let tp2 = targetCandle(candles, entry, risk, jual, 2.5);
    let tp3 = targetCandle(candles, entry, risk, jual, 3.5);
    if (!(tp1 > 0)) tp1 = jual ? entry - risk * 1.8 : entry + risk * 1.8;
    if (!(tp2 > 0) || (jual ? !(tp2 < tp1) : !(tp2 > tp1))) tp2 = jual ? entry - risk * 2.5 : entry + risk * 2.5;
    if (!(tp3 > 0) || (jual ? !(tp3 < tp2) : !(tp3 > tp2))) tp3 = jual ? entry - risk * 3.5 : entry + risk * 3.5;
    const urut = jual
      ? tp3 < tp2 && tp2 < tp1 && tp1 < entry && stop > entry
      : tp3 > tp2 && tp2 > tp1 && tp1 > entry && stop < entry;
    if (!urut) {
      return { jebakan: true, keputusan: "tunggu", alasan: "Level struktur candle pasar tidak tersusun rapi. Rencana tidak dibuat." };
    }
    const rr = Math.abs(tp1 - entry) / risk;
    if (rr + 1e-8 < 1.8) {
      return { jebakan: true, keputusan: "tunggu", alasan: "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat." };
    }
    return {
      jebakan: false,
      keputusan: "rilis",
      alasan: "Struktur candle pasar searah. Level dari candle aktif titipan pasar.",
      side: arah,
      orderKind: jual ? "SELL LIMIT" : "BUY LIMIT",
      entry,
      stopLoss: stop,
      takeProfit1: tp1,
      takeProfit2: tp2,
      takeProfit3: tp3,
      riskReward: rr,
      jumlahCandle: candles.length,
      candleAktif: candles[candles.length - 1],
    };
  }

  function judulPemicuAnalisa(judul) {
    const teks = String(judul || "").trim();
    const live = teks.match(/^(.+?) \([^)]+\) · LIVE · (.+)$/);
    if (live && /BUY|SELL/.test(live[2].toUpperCase())) {
      return { jenis: "live", symbol: live[1].trim(), bias: live[2].trim() };
    }
    const statis = teks.match(/^(.+?) · STATIS .+ · AKTIF \((BUY|SELL)\)$/);
    if (statis) return { jenis: "statis", symbol: statis[1].trim(), bias: statis[2] };
    return null;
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
    candleDariSinyal,
    candleMilikKoinIni,
    nilaiCandlePasar,
    judulPemicuAnalisa,
  };

  if (typeof module !== "undefined" && module.exports) {
    module.exports = api;
  }
  root.PendampingInti = api;
})(typeof globalThis !== "undefined" ? globalThis : this);
