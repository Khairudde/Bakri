const METODE = {
  scalping: { interval: "5m", yahooInterval: "5m", yahooRange: "5d", strukturAtr: 1.2, label: "scalping" },
  intraday: { interval: "1h", yahooInterval: "60m", yahooRange: "1mo", strukturAtr: 1.5, label: "intraday" },
  swing: { interval: "4h", yahooInterval: "1h", yahooRange: "3mo", strukturAtr: 2, label: "swing" },
};

function rapikanSimbol(symbol) {
  return String(symbol || "")
    .trim()
    .toUpperCase()
    .replace(/[^A-Z0-9./:-]+/g, "")
    .slice(0, 24);
}

function pasanganBinance(symbol) {
  const bersih = rapikanSimbol(symbol).replace("/", "");
  if (!bersih) return "";
  if (bersih.endsWith("USDT")) return bersih;
  if (bersih.endsWith("USD")) return `${bersih.slice(0, -3)}USDT`;
  if (/^[A-Z0-9]{2,15}$/.test(bersih)) return `${bersih}USDT`;
  return "";
}

function simbolYahoo(item) {
  const yahoo = String(item?.yahoo || "").trim();
  if (yahoo) return yahoo.slice(0, 24);
  const symbol = rapikanSimbol(item?.symbol || item);
  if (!symbol) return "";
  if (symbol.includes("=") || symbol.startsWith("^")) return symbol;
  if (symbol.includes("/")) return `${symbol.replace("/", "-")}`;
  return symbol;
}

function kripto(item, brokerHint) {
  const symbol = rapikanSimbol(item?.symbol || item);
  if (item?.binanceSymbol) return true;
  if (symbol.endsWith("USD") || symbol.endsWith("USDT") || symbol.includes("/USD")) return true;
  return brokerHint === "crypto";
}

async function ambilJson(url) {
  const res = await fetch(url, { headers: { Accept: "application/json" } });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

function candleDariBinance(rows) {
  if (!Array.isArray(rows)) return [];
  return rows
    .map((row) => ({
      time: Number(row[0]),
      open: Number(row[1]),
      high: Number(row[2]),
      low: Number(row[3]),
      close: Number(row[4]),
    }))
    .filter((c) => c.close > 0 && c.high > 0 && c.low > 0);
}

function gabung4Jam(candles) {
  const out = [];
  for (let i = 0; i < candles.length; i += 4) {
    const blok = candles.slice(i, i + 4);
    if (blok.length < 4) break;
    out.push({
      time: blok[0].time,
      open: blok[0].open,
      high: Math.max(...blok.map((c) => c.high)),
      low: Math.min(...blok.map((c) => c.low)),
      close: blok[blok.length - 1].close,
    });
  }
  return out;
}

async function ambilCandle(item, metode, brokerHint) {
  const spek = METODE[metode];
  if (!spek) return [];
  if (kripto(item, brokerHint)) {
    const pair = String(item?.binanceSymbol || pasanganBinance(item?.symbol || item)).toUpperCase();
    if (!/^[A-Z0-9]{5,20}$/.test(pair)) return [];
    const interval = metode === "swing" ? "1h" : spek.interval;
    const limit = metode === "swing" ? 200 : 80;
    const rows = await ambilJson(
      `https://data-api.binance.vision/api/v3/klines?symbol=${pair}&interval=${interval}&limit=${limit}`,
    );
    const candles = candleDariBinance(rows);
    return metode === "swing" ? gabung4Jam(candles) : candles;
  }
  const yahoo = simbolYahoo(item);
  if (!yahoo) return [];
  const data = await ambilJson(
    `https://query1.finance.yahoo.com/v8/finance/chart/${encodeURIComponent(yahoo)}?interval=${spek.yahooInterval}&range=${spek.yahooRange}&includePrePost=false`,
  );
  const result = data?.chart?.result?.[0];
  const quote = result?.indicators?.quote?.[0];
  const times = result?.timestamp || [];
  if (!quote || !times.length) return [];
  const candles = times
    .map((time, i) => ({
      time: Number(time) * 1000,
      open: Number(quote.open?.[i]),
      high: Number(quote.high?.[i]),
      low: Number(quote.low?.[i]),
      close: Number(quote.close?.[i]),
    }))
    .filter((c) => c.close > 0 && c.high > 0 && c.low > 0);
  return metode === "swing" ? gabung4Jam(candles) : candles;
}

function atr(candles, n = 14) {
  if (!Array.isArray(candles) || candles.length < 2) return 0;
  const start = Math.max(1, candles.length - n);
  let sum = 0;
  let count = 0;
  for (let i = start; i < candles.length; i += 1) {
    const cur = candles[i];
    const prev = candles[i - 1];
    const tr = Math.max(cur.high - cur.low, Math.abs(cur.high - prev.close), Math.abs(cur.low - prev.close));
    if (tr > 0) {
      sum += tr;
      count += 1;
    }
  }
  return count ? sum / count : 0;
}

function sma(candles, n) {
  if (candles.length < n) return 0;
  const slice = candles.slice(-n);
  return slice.reduce((sum, c) => sum + c.close, 0) / n;
}

function swingTerakhir(candles, jual, harga) {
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

function arahCandle(candles) {
  if (candles.length < 35) return "netral";
  const close = candles[candles.length - 1].close;
  const cepat = sma(candles, 20);
  const lambat = sma(candles, 50) || sma(candles, 35);
  if (!(cepat > 0 && lambat > 0 && close > 0)) return "netral";
  if (close > cepat && cepat > lambat) return "long";
  if (close < cepat && cepat < lambat) return "short";
  return "netral";
}

function targetStruktur(candles, entry, risk, jual, kelipatan) {
  let best = 0;
  for (const candle of candles.slice(-24)) {
    const level = jual ? candle.low : candle.high;
    const reward = jual ? entry - level : level - entry;
    if (reward + 1e-12 < risk * kelipatan) continue;
    if (!best || (jual ? level > best : level < best)) best = level;
  }
  return best;
}

export function susunDariCandle(candles, metode) {
  const spek = METODE[metode] || METODE.intraday;
  if (!Array.isArray(candles) || candles.length < 35) {
    return { layak: false, alasan: "Candle metode belum cukup. Rencana tidak dibuat." };
  }
  const harga = candles[candles.length - 1].close;
  const nilaiAtr = atr(candles);
  if (!(harga > 0 && nilaiAtr > 0)) {
    return { layak: false, alasan: "Harga atau ATR candle tidak tersedia. Rencana tidak dibuat." };
  }
  const arah = arahCandle(candles);
  if (arah === "netral") {
    return { layak: false, alasan: "Struktur candle metode belum searah. Rencana tidak dibuat.", hargaLive: harga };
  }
  const jual = arah === "short";
  const swing = swingTerakhir(candles, jual, harga);
  const jarakSwing = swing > 0 ? Math.abs(harga - swing) : 0;
  const jarak = Math.max(nilaiAtr * spek.strukturAtr, jarakSwing);
  const entry = harga;
  const stop = jual ? entry + jarak : entry - jarak;
  const risk = Math.abs(entry - stop);
  if (!(risk > 0 && stop > 0)) {
    return { layak: false, alasan: "SL dari struktur candle tidak sah. Rencana tidak dibuat.", hargaLive: harga };
  }
  let tp1 = targetStruktur(candles, entry, risk, jual, 1.8);
  let tp2 = targetStruktur(candles, entry, risk, jual, 2.5);
  let tp3 = targetStruktur(candles, entry, risk, jual, 3.5);
  if (!(tp1 > 0)) tp1 = jual ? entry - risk * 1.8 : entry + risk * 1.8;
  if (!(tp2 > 0) || (jual ? !(tp2 < tp1) : !(tp2 > tp1))) tp2 = jual ? entry - risk * 2.5 : entry + risk * 2.5;
  if (!(tp3 > 0) || (jual ? !(tp3 < tp2) : !(tp3 > tp2))) tp3 = jual ? entry - risk * 3.5 : entry + risk * 3.5;
  const urut = jual ? tp3 < tp2 && tp2 < tp1 && tp1 < entry && stop > entry : tp3 > tp2 && tp2 > tp1 && tp1 > entry && stop < entry;
  if (!urut) {
    return { layak: false, alasan: "Level struktur candle tidak tersusun rapi. Rencana tidak dibuat.", hargaLive: harga };
  }
  const rr = Math.abs(tp1 - entry) / risk;
  if (rr + 1e-8 < 1.8) {
    return { layak: false, alasan: "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat.", hargaLive: harga };
  }
  return {
    layak: true,
    alasan: `Struktur candle ${spek.label} searah. Level diambil dari swing dan ATR candle metode.`,
    hargaLive: harga,
    side: arah,
    method: spek.label,
    entry,
    stopLoss: stop,
    takeProfit1: tp1,
    takeProfit2: tp2,
    takeProfit3: tp3,
    riskReward: rr,
    atr: nilaiAtr,
  };
}

export async function analisaKoin(item, metode, brokerHint) {
  const symbol = rapikanSimbol(item?.symbol || item);
  try {
    const candles = await ambilCandle(item, metode, brokerHint);
    const hasil = susunDariCandle(candles, metode);
    return { symbol, method: metode, jumlahCandle: candles.length, ...hasil };
  } catch {
    return {
      symbol,
      method: metode,
      layak: false,
      alasan: "Data candle tidak bisa diambil. Rencana tidak dibuat.",
      jumlahCandle: 0,
    };
  }
}

export function daftarKoinTitipan(data) {
  const koin = Array.isArray(data?.koin) ? data.koin : [];
  const dariSinyal = Array.isArray(data?.sinyal) ? data.sinyal : [];
  const gabung = [...koin, ...dariSinyal];
  const unik = [];
  const sudah = new Set();
  for (const item of gabung) {
    const symbol = rapikanSimbol(item?.symbol || item?.assetId || item);
    if (!symbol || sudah.has(symbol)) continue;
    sudah.add(symbol);
    unik.push(typeof item === "object" ? { ...item, symbol } : { symbol });
  }
  return unik;
}
