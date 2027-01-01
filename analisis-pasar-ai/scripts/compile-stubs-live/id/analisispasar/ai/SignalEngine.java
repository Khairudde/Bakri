package id.analisispasar.ai;

import java.util.List;

public final class SignalEngine {
    public static final class Candle {
        public final double close;
        public final double high;
        public final double low;
        public final double open;
        public final long time;

        public Candle(long time, double open, double high, double low, double close) {
            this.open = open;
            this.high = high;
            this.low = low;
            this.close = close;
            this.time = time;
        }

        public Candle(double open, double high, double low, double close) {
            this.open = open;
            this.high = high;
            this.low = low;
            this.close = close;
            this.time = 0L;
        }
    }

    public static final class Result {
        public final String bias;
        public final double entry;
        public final double price;
        public final double stopLoss;
        public final double takeProfit1;

        public Result(String bias, double price, double entry, double stopLoss, double takeProfit1) {
            this.bias = bias;
            this.price = price;
            this.entry = entry;
            this.stopLoss = stopLoss;
            this.takeProfit1 = takeProfit1;
        }

        public boolean actionable() {
            return "BUY".equals(bias) || "STRONG BUY".equals(bias) || "SELL".equals(bias) || "STRONG SELL".equals(bias);
        }
    }

    public static Result analyze(List<Candle> entry, List<Candle> trend, String entryTf, String trendTf) {
        return new Result("TUNGGU", 0, 0, 0, 0);
    }

    public static boolean shouldNotify(String previous, String next, boolean hydrated) {
        return false;
    }
}
