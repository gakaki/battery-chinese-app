package com.amap.api.col.s;

import android.content.Context;
import android.os.Build;
import com.taobao.accs.common.Constants;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDRemapRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class co extends cq {
    public String a;
    public String b;
    public String c;
    public String d;
    public String e;
    public String f;
    public String g;
    public String h;
    public String i;
    protected byte[] j;

    public co(Context context) {
        super(context);
    }

    @Override // com.amap.api.col.s.dz
    public final byte[] h() {
        byte[] bArr = this.j;
        if (bArr != null) {
            return bArr;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("method", "remap");
            jSONObject.put("package_name", bw.c(this.k));
            jSONObject.put(Constants.KEY_MODEL, Build.MODEL);
            jSONObject.put(com.umeng.analytics.pro.ak.y, Build.VERSION.RELEASE);
            jSONObject.put("os_type", "Android");
            jSONObject.put("sdk_version", "4.3.5");
            String strA = cm.a();
            this.a = strA;
            jSONObject.put("t1", strA);
            jSONObject.put("old_t1", cj.g(this.k));
            String strB = cm.b();
            this.b = strB;
            jSONObject.put("t2", strB);
            jSONObject.put("old_t2", cj.h(this.k));
            String strC = cm.c();
            this.c = strC;
            jSONObject.put("t3", strC);
            jSONObject.put("old_t3", cj.i(this.k));
            String strD = cm.d();
            this.d = strD;
            jSONObject.put("s1", strD);
            jSONObject.put("old_s1", cj.j(this.k));
            String strE = cm.e();
            this.e = strE;
            jSONObject.put("s2", strE);
            jSONObject.put("old_s2", cj.k(this.k));
            String strF = cm.f();
            this.f = strF;
            jSONObject.put("s3", strF);
            jSONObject.put("old_s3", cj.l(this.k));
            String strG = cm.g();
            this.g = strG;
            jSONObject.put("s4", strG);
            jSONObject.put("old_s4", cj.m(this.k));
            jSONObject.put("uuid", cm.a(this.k));
            jSONObject.put("android_id", ca.g());
            jSONObject.put("hostname", cm.h());
            String strO = ca.o(this.k);
            this.h = strO;
            jSONObject.put("gaid", strO);
            jSONObject.put("old_gaid", cj.n(this.k));
            String strE2 = ca.e(this.k);
            this.i = strE2;
            jSONObject.put("oaid", strE2);
            jSONObject.put("old_oaid", cj.b(this.k));
            jSONObject.put("aaid", cj.c(this.k));
            jSONObject.put("resetToken", cj.f(this.k));
            jSONObject.put("uabc", cj.e(this.k));
            this.j = cm.a(ci.d(jSONObject.toString().getBytes("utf-8")), ci.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.j;
    }
}
