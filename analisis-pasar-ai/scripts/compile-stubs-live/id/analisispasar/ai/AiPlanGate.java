package id.analisispasar.ai;

import android.content.Context;
import java.util.List;
import org.json.JSONObject;

public final class AiPlanGate {
    private AiPlanGate() {}

    public static void bind(Context context) {}

    public static void unbind() {}

    public static JSONObject reviewSignal(JSONObject plan, List<SignalEngine.Candle> candles) {
        return plan;
    }

    static boolean hasKey(JSONObject settings) {
        return false;
    }

    static String callGemini(JSONObject settings, String prompt) {
        return "";
    }

    static String callOpenAiCompatible(JSONObject settings, String prompt) {
        return "";
    }
}
