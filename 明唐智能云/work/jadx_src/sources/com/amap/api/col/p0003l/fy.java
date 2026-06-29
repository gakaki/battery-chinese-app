package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Build;
import com.taobao.accs.common.Constants;
import com.umeng.analytics.pro.ak;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDCreateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class fy extends gd {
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

    public fy(Context context) {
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
            jSONObject.put("method", "create");
            jSONObject.put("package_name", fj.c(this.k));
            jSONObject.put(Constants.KEY_MODEL, Build.MODEL);
            jSONObject.put(ak.y, Build.VERSION.RELEASE);
            jSONObject.put("os_type", "Android");
            jSONObject.put("sdk_version", "4.3.5");
            String strA = fz.a();
            this.a = strA;
            jSONObject.put("t1", strA);
            String strB = fz.b();
            this.b = strB;
            jSONObject.put("t2", strB);
            String strC = fz.c();
            this.c = strC;
            jSONObject.put("t3", strC);
            String strD = fz.d();
            this.d = strD;
            jSONObject.put("s1", strD);
            String strE = fz.e();
            this.e = strE;
            jSONObject.put("s2", strE);
            String strF = fz.f();
            this.f = strF;
            jSONObject.put("s3", strF);
            String strG = fz.g();
            this.g = strG;
            jSONObject.put("s4", strG);
            jSONObject.put("uuid", fz.a(this.k));
            jSONObject.put("android_id", fm.g());
            jSONObject.put("hostname", fz.h());
            String strT = fm.t(this.k);
            this.h = strT;
            jSONObject.put("gaid", strT);
            String strE2 = fm.e(this.k);
            this.i = strE2;
            jSONObject.put("oaid", strE2);
            this.j = fz.a(fv.d(jSONObject.toString().getBytes("utf-8")), fv.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.j;
    }
}
