package com.alibaba.sdk.android.feedback.xblink.f.a;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class r implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ int b;
    final /* synthetic */ String c;
    final /* synthetic */ com.alibaba.sdk.android.feedback.xblink.f.m d;
    final /* synthetic */ q e;

    r(q qVar, String str, int i, String str2, com.alibaba.sdk.android.feedback.xblink.f.m mVar) {
        this.e = qVar;
        this.a = str;
        this.b = i;
        this.c = str2;
        this.d = mVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (!"start".equals(this.e.a.j)) {
            if (this.e.a.g != null) {
                com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaRecorder", "mWVCallBackContext success");
                this.e.a.g.a(this.d);
                return;
            }
            return;
        }
        com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaRecorder", "onTimeout");
        this.e.a.i = false;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("event", "onTimeout");
            jSONObject.put("audioData", this.a);
            jSONObject.put("duration", String.valueOf(this.b));
            jSONObject.put("audioFile", this.c);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        this.e.a.a(this.e.a.g.a(), jSONObject.toString());
    }
}
