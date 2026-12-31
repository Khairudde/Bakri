package com.getcapacitor;

import android.content.Context;
import androidx.appcompat.app.AppCompatActivity;

public class Plugin {
    public Context getContext() {
        return null;
    }

    public AppCompatActivity getActivity() {
        return null;
    }

    protected void notifyListeners(String eventName, JSObject data) {}
}
