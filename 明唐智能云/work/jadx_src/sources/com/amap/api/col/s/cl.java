package com.amap.api.col.s;

import android.content.Context;
import android.os.Build;
import com.taobao.accs.common.Constants;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDCreateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class cl extends cq {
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

    public cl(Context context) {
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
            jSONObject.put("method", "create");
            jSONObject.put("package_name", bw.c(this.k));
            jSONObject.put(Constants.KEY_MODEL, Build.MODEL);
            jSONObject.put(com.umeng.analytics.pro.ak.y, Build.VERSION.RELEASE);
            jSONObject.put("os_type", "Android");
            jSONObject.put("sdk_version", "4.3.5");
            String strA = cm.a();
            this.a = strA;
            jSONObject.put("t1", strA);
            String strB = cm.b();
            this.b = strB;
            jSONObject.put("t2", strB);
            String strC = cm.c();
            this.c = strC;
            jSONObject.put("t3", strC);
            String strD = cm.d();
            this.d = strD;
            jSONObject.put("s1", strD);
            String strE = cm.e();
            this.e = strE;
            jSONObject.put("s2", strE);
            String strF = cm.f();
            this.f = strF;
            jSONObject.put("s3", strF);
            String strG = cm.g();
            this.g = strG;
            jSONObject.put("s4", strG);
            jSONObject.put("uuid", cm.a(this.k));
            jSONObject.put("android_id", ca.g());
            jSONObject.put("hostname", cm.h());
            String strO = ca.o(this.k);
            this.h = strO;
            jSONObject.put("gaid", strO);
            String strE2 = ca.e(this.k);
            this.i = strE2;
            jSONObject.put("oaid", strE2);
            this.j = cm.a(ci.d(jSONObject.toString().getBytes("utf-8")), ci.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.j;
    }
}
