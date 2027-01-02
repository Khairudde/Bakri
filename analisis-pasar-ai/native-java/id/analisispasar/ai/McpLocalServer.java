package id.analisispasar.ai;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/**
 * MCP server di dalam aplikasi. Dibuat saat tombol Pengaturan ditekan.
 * Mendengar hanya di 127.0.0.1. Tidak butuh URL MCP luar.
 */
public final class McpLocalServer {
    private static final Object LOCK = new Object();
    private static ServerSocket server;
    private static Thread loop;
    private static volatile boolean running;
    private static volatile int port;
    private static Context appContext;

    private McpLocalServer() {}

    public static JSONObject start(Context context) {
        synchronized (LOCK) {
            try {
                if (context != null) appContext = context.getApplicationContext();
                if (running && server != null && !server.isClosed() && port > 0) {
                    return status();
                }
                stopLocked();
                ServerSocket next = new ServerSocket(0, 8, InetAddress.getByName("127.0.0.1"));
                server = next;
                port = next.getLocalPort();
                running = true;
                loop = new Thread(new Runnable() {
                    @Override
                    public void run() {
                        serve();
                    }
                }, "mcp-local-server");
                loop.setDaemon(true);
                loop.start();
                if (appContext != null) {
                    MarketMonitorStore.prefs(appContext).edit().putBoolean("mcpBawaanAktif", true).apply();
                }
                return status();
            } catch (Exception unused) {
                running = false;
                port = 0;
                return status();
            }
        }
    }

    public static JSONObject status() {
        JSONObject out = new JSONObject();
        try {
            boolean aktif = running && port > 0;
            out.put("aktif", aktif);
            out.put("port", aktif ? port : 0);
            out.put("url", aktif ? ("http://127.0.0.1:" + port + "/mcp") : "");
        } catch (Exception unused) {
        }
        return out;
    }

    public static JSONObject stop() {
        synchronized (LOCK) {
            stopLocked();
            if (appContext != null) {
                MarketMonitorStore.prefs(appContext).edit().putBoolean("mcpBawaanAktif", false).apply();
            }
            return status();
        }
    }

    public static boolean diminta(Context context) {
        try {
            Context ctx = context != null ? context.getApplicationContext() : appContext;
            if (ctx == null) return false;
            JSONObject settings = McpCoinAssist.loadSettings(ctx);
            if (settings.has("mcpBawaanAktif")) return settings.optBoolean("mcpBawaanAktif", false);
            return MarketMonitorStore.prefs(ctx).getBoolean("mcpBawaanAktif", false);
        } catch (Exception unused) {
            return false;
        }
    }

    private static void stopLocked() {
        running = false;
        port = 0;
        try {
            if (server != null) server.close();
        } catch (Exception unused) {
        }
        server = null;
        loop = null;
    }

    private static void serve() {
        while (running) {
            Socket socket = null;
            try {
                ServerSocket current = server;
                if (current == null || current.isClosed()) return;
                socket = current.accept();
                handle(socket);
            } catch (Exception unused) {
                if (!running) return;
            } finally {
                try {
                    if (socket != null) socket.close();
                } catch (Exception unused) {
                }
            }
        }
    }

    private static void handle(Socket socket) throws Exception {
        socket.setSoTimeout(20000);
        InputStream in = socket.getInputStream();
        ByteArrayOutputStream headerBuf = new ByteArrayOutputStream();
        int prev = 0;
        int seen = 0;
        while (seen < 4) {
            int b = in.read();
            if (b < 0) return;
            headerBuf.write(b);
            if ((seen == 0 || seen == 2) && b == '\r') seen += 1;
            else if ((seen == 1 || seen == 3) && b == '\n') seen += 1;
            else seen = b == '\r' ? 1 : 0;
            prev = b;
            if (headerBuf.size() > 16384) return;
        }
        String headers = new String(headerBuf.toByteArray(), StandardCharsets.US_ASCII);
        String[] lines = headers.split("\r\n");
        String requestLine = lines.length == 0 ? "" : lines[0];
        String path = "/";
        String[] bagian = requestLine.split(" ");
        if (bagian.length >= 2) path = bagian[1];
        int contentLength = 0;
        for (int i = 1; i < lines.length; i++) {
            String line = lines[i];
            int colon = line.indexOf(':');
            if (colon <= 0) continue;
            String name = line.substring(0, colon).trim();
            String value = line.substring(colon + 1).trim();
            if ("Content-Length".equalsIgnoreCase(name)) {
                try {
                    contentLength = Integer.parseInt(value);
                } catch (Exception unused) {
                    contentLength = 0;
                }
            }
        }
        if (contentLength < 0 || contentLength > 200000) contentLength = 0;
        byte[] bodyBytes = new byte[contentLength];
        int off = 0;
        while (off < contentLength) {
            int n = in.read(bodyBytes, off, contentLength - off);
            if (n < 0) break;
            off += n;
        }
        String body = new String(bodyBytes, 0, off, StandardCharsets.UTF_8);
        boolean post = requestLine.startsWith("POST ");
        boolean get = requestLine.startsWith("GET ");
        String responseBody;
        int code = 200;
        if (get && path.startsWith("/titip-pendamping")) {
            responseBody = PendampingRencana.bacaLokal(appContext).toString();
        } else if (get) {
            responseBody = status().toString();
        } else if (post && path.startsWith("/titip-pendamping")) {
            try {
                JSONObject payload = PendampingRencana.rapikan(new JSONObject(body == null || body.trim().isEmpty() ? "{}" : body));
                PendampingRencana.simpanLokal(appContext, payload);
                responseBody = payload.toString();
            } catch (Exception unused) {
                code = 400;
                responseBody = "{\"error\":\"json\"}";
            }
        } else if (post) {
            JSONObject rpc;
            try {
                rpc = new JSONObject(body == null || body.trim().isEmpty() ? "{}" : body);
            } catch (Exception unused) {
                rpc = new JSONObject();
            }
            JSONObject settings = McpCoinAssist.loadSettings(appContext);
            JSONObject handled = McpCoinAssist.handleLocal(appContext, settings, rpc);
            responseBody = handled == null ? "{}" : handled.toString();
        } else {
            code = 405;
            responseBody = "{\"error\":\"method\"}";
        }
        byte[] payload = responseBody.getBytes(StandardCharsets.UTF_8);
        String head = "HTTP/1.1 " + code + (code == 200 ? " OK" : " Error") + "\r\n"
                + "Content-Type: application/json; charset=utf-8\r\n"
                + "Mcp-Session-Id: bawaan\r\n"
                + "Content-Length: " + payload.length + "\r\n"
                + "Connection: close\r\n\r\n";
        OutputStream out = socket.getOutputStream();
        out.write(head.getBytes(StandardCharsets.US_ASCII));
        out.write(payload);
        out.flush();
        if (prev < 0) return;
    }
}
