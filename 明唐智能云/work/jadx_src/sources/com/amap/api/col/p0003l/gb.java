package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Build;
import com.taobao.accs.common.Constants;
import com.umeng.analytics.pro.ak;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDRemapRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class gb extends gd {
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

    public gb(Context context) {
        super(context);
    }

    @Override // com.amap.api.col.p0003l.id
    public final byte[] getEntityBytes() {
        byte[] bArr = this.j;
        if (bArr != null) {
            return bArr;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("method", "remap");
            jSONObject.put("package_name", fj.c(this.k));
            jSONObject.put(Constants.KEY_MODEL, Build.MODEL);
            jSONObject.put(ak.y, Build.VERSION.RELEASE);
            jSONObject.put("os_type", "Android");
            jSONObject.put("sdk_version", "4.3.5");
            String strA = fz.a();
            this.a = strA;
            jSONObject.put("t1", strA);
            jSONObject.put("old_t1", fw.g(this.k));
            String strB = fz.b();
            this.b = strB;
            jSONObject.put("t2", strB);
            jSONObject.put("old_t2", fw.h(this.k));
            String strC = fz.c();
            this.c = strC;
            jSONObject.put("t3", strC);
            jSONObject.put("old_t3", fw.i(this.k));
            String strD = fz.d();
            this.d = strD;
            jSONObject.put("s1", strD);
            jSONObject.put("old_s1", fw.j(this.k));
            String strE = fz.e();
            this.e = strE;
            jSONObject.put("s2", strE);
            jSONObject.put("old_s2", fw.k(this.k));
            String strF = fz.f();
            this.f = strF;
            jSONObject.put("s3", strF);
            jSONObject.put("old_s3", fw.l(this.k));
            String strG = fz.g();
            this.g = strG;
            jSONObject.put("s4", strG);
            jSONObject.put("old_s4", fw.m(this.k));
            jSONObject.put("uuid", fz.a(this.k));
            jSONObject.put("android_id", fm.g());
            jSONObject.put("hostname", fz.h());
            String strT = fm.t(this.k);
            this.h = strT;
            jSONObject.put("gaid", strT);
            jSONObject.put("old_gaid", fw.n(this.k));
            String strE2 = fm.e(this.k);
            this.i = strE2;
            jSONObject.put("oaid", strE2);
            jSONObject.put("old_oaid", fw.b(this.k));
            jSONObject.put("aaid", fw.c(this.k));
            jSONObject.put("resetToken", fw.f(this.k));
            jSONObject.put("uabc", fw.e(this.k));
            this.j = fz.a(fv.d(jSONObject.toString().getBytes("utf-8")), fv.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.j;
    }
}
