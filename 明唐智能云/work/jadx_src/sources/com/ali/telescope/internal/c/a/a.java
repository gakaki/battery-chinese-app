package com.ali.telescope.internal.c.a;

import org.json.JSONObject;

/* JADX INFO: compiled from: PluginData.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public JSONObject b;
    public boolean d;
    public String name;

    public a(String str, boolean z, JSONObject jSONObject) {
        this.name = str;
        this.d = z;
        this.b = jSONObject;
    }

    public a(String str, boolean z) {
        this(str, z, null);
    }
}
