package id.analisispasar.ai;

import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import org.json.JSONObject;

@CapacitorPlugin(name = "McpServer")
public class McpServerPlugin extends Plugin {
    @PluginMethod
    public void buat(PluginCall call) {
        try {
            JSONObject started = McpLocalServer.start(getContext());
            call.resolve(toJs(started));
        } catch (Exception e) {
            call.reject(e.getMessage() == null ? "MCP server aplikasi gagal dibuat." : e.getMessage());
        }
    }

    @PluginMethod
    public void status(PluginCall call) {
        try {
            call.resolve(toJs(McpLocalServer.status()));
        } catch (Exception e) {
            call.reject(e.getMessage() == null ? "Status MCP server tidak terbaca." : e.getMessage());
        }
    }

    @PluginMethod
    public void hentikan(PluginCall call) {
        try {
            call.resolve(toJs(McpLocalServer.stop()));
        } catch (Exception e) {
            call.reject(e.getMessage() == null ? "MCP server aplikasi gagal dimatikan." : e.getMessage());
        }
    }

    private static JSObject toJs(JSONObject src) {
        JSObject out = new JSObject();
        if (src == null) return out;
        out.put("aktif", src.optBoolean("aktif", false));
        out.put("port", src.optInt("port", 0));
        out.put("url", src.optString("url", ""));
        return out;
    }
}
