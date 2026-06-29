package com.ali.ha.datahub;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class KVBuilder {
    private HashMap<String, String> values = new HashMap<>();
    private boolean hasBuild = false;

    public static KVBuilder obtain() {
        return new KVBuilder();
    }

    public KVBuilder putKV(String str, String str2) {
        if (!this.hasBuild) {
            this.values.put(str, str2);
        }
        return this;
    }

    public HashMap<String, String> build() {
        this.hasBuild = true;
        return this.values;
    }
}
