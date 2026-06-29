package com.xiaomi.push;

import com.ali.ha.fulltrace.upload.UploadManager;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class cq {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f639a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f640a;
    private long b;
    private long c;

    public cq() {
        this(0, 0L, 0L, null);
    }

    public cq(int i, long j, long j2, Exception exc) {
        this.a = i;
        this.f639a = j;
        this.c = j2;
        this.b = System.currentTimeMillis();
        if (exc != null) {
            this.f640a = exc.getClass().getSimpleName();
        }
    }

    public int a() {
        return this.a;
    }

    public cq a(JSONObject jSONObject) {
        this.f639a = jSONObject.getLong("cost");
        this.c = jSONObject.getLong(UploadManager.SP.KEY_SIZE);
        this.b = jSONObject.getLong("ts");
        this.a = jSONObject.getInt("wt");
        this.f640a = jSONObject.optString("expt");
        return this;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public JSONObject m389a() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("cost", this.f639a);
        jSONObject.put(UploadManager.SP.KEY_SIZE, this.c);
        jSONObject.put("ts", this.b);
        jSONObject.put("wt", this.a);
        jSONObject.put("expt", this.f640a);
        return jSONObject;
    }
}
