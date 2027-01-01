package com.getcapacitor;

import org.json.JSONObject;

public class JSObject extends JSONObject {
    public JSObject put(String key, boolean value) {
        try {
            super.put(key, value);
        } catch (Exception ignored) {
        }
        return this;
    }

    public JSObject put(String key, int value) {
        try {
            super.put(key, value);
        } catch (Exception ignored) {
        }
        return this;
    }

    public JSObject put(String key, long value) {
        try {
            super.put(key, value);
        } catch (Exception ignored) {
        }
        return this;
    }

    public JSObject put(String key, String value) {
        try {
            super.put(key, value);
        } catch (Exception ignored) {
        }
        return this;
    }
}
