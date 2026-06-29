package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import com.taobao.weex.utils.tools.TimeCalculator;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ja */
/* JADX INFO: compiled from: AAIDRemapRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0736ja extends C0738jc {

    /* JADX INFO: renamed from: a */
    public String f1749a;

    /* JADX INFO: renamed from: b */
    public String f1750b;

    /* JADX INFO: renamed from: c */
    public String f1751c;

    /* JADX INFO: renamed from: d */
    public String f1752d;

    /* JADX INFO: renamed from: e */
    public String f1753e;

    /* JADX INFO: renamed from: f */
    public String f1754f;

    /* JADX INFO: renamed from: g */
    public String f1755g;

    /* JADX INFO: renamed from: h */
    public String f1756h;

    /* JADX INFO: renamed from: i */
    public String f1757i;

    /* JADX INFO: renamed from: j */
    protected byte[] f1758j;

    public C0736ja(Context context) {
        super(context);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        byte[] bArr = this.f1758j;
        if (bArr != null) {
            return bArr;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("method", "remap");
            jSONObject.put("package_name", C0716ih.m2411c(this.f1764k));
            jSONObject.put("model", Build.MODEL);
            jSONObject.put("os_version", Build.VERSION.RELEASE);
            jSONObject.put("os_type", TimeCalculator.PLATFORM_ANDROID);
            jSONObject.put("sdk_version", "4.3.13");
            String strM2711a = C0733iy.m2711a();
            this.f1749a = strM2711a;
            jSONObject.put("t1", strM2711a);
            jSONObject.put("old_t1", C0730iv.m2696g(this.f1764k));
            String strM2715b = C0733iy.m2715b();
            this.f1750b = strM2715b;
            jSONObject.put("t2", strM2715b);
            jSONObject.put("old_t2", C0730iv.m2698h(this.f1764k));
            String strM2718c = C0733iy.m2718c();
            this.f1751c = strM2718c;
            jSONObject.put("t3", strM2718c);
            jSONObject.put("old_t3", C0730iv.m2700i(this.f1764k));
            String strM2719d = C0733iy.m2719d();
            this.f1752d = strM2719d;
            jSONObject.put("s1", strM2719d);
            jSONObject.put("old_s1", C0730iv.m2702j(this.f1764k));
            String strM2720e = C0733iy.m2720e();
            this.f1753e = strM2720e;
            jSONObject.put("s2", strM2720e);
            jSONObject.put("old_s2", C0730iv.m2704k(this.f1764k));
            String strM2721f = C0733iy.m2721f();
            this.f1754f = strM2721f;
            jSONObject.put("s3", strM2721f);
            jSONObject.put("old_s3", C0730iv.m2706l(this.f1764k));
            String strM2722g = C0733iy.m2722g();
            this.f1755g = strM2722g;
            jSONObject.put("s4", strM2722g);
            jSONObject.put("old_s4", C0730iv.m2708m(this.f1764k));
            jSONObject.put("uuid", C0733iy.m2712a(this.f1764k));
            jSONObject.put("android_id", C0720il.m2525g());
            jSONObject.put("hostname", C0733iy.m2723h());
            String strM2550t = C0720il.m2550t(this.f1764k);
            this.f1756h = strM2550t;
            jSONObject.put("gaid", strM2550t);
            jSONObject.put("old_gaid", C0730iv.m2710n(this.f1764k));
            String strM2522e = C0720il.m2522e(this.f1764k);
            this.f1757i = strM2522e;
            jSONObject.put("oaid", strM2522e);
            jSONObject.put("old_oaid", C0730iv.m2686b(this.f1764k));
            jSONObject.put("aaid", C0730iv.m2688c(this.f1764k));
            jSONObject.put("resetToken", C0730iv.m2694f(this.f1764k));
            jSONObject.put("uabc", C0730iv.m2692e(this.f1764k));
            this.f1758j = C0733iy.m2714a(C0729iu.m2675d(jSONObject.toString().getBytes("utf-8")), C0729iu.m2670c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.f1758j;
    }
}
