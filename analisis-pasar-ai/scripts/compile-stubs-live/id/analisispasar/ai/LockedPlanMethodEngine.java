package id.analisispasar.ai;

import java.util.List;
import org.json.JSONObject;

public final class LockedPlanMethodEngine {
    private LockedPlanMethodEngine() {}

    public static final class Decision {
        public final boolean hold;
        public final String reason;

        public Decision() {
            this.hold = false;
            this.reason = "";
        }
    }

    public static Decision decide(
            String method,
            List<SignalEngine.Candle> entry,
            List<SignalEngine.Candle> confirm,
            List<SignalEngine.Candle> trend) {
        return null;
    }

    public static JSONObject toPlan(
            JSONObject spec,
            Decision decision,
            String method,
            String entryTf,
            String fallback,
            long now,
            String refreshNote,
            String extra,
            SignalEngine.Candle lockBar) throws Exception {
        return new JSONObject();
    }
}
