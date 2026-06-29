package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Build;
import com.taobao.weex.utils.tools.TimeCalculator;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ix */
/* JADX INFO: compiled from: AAIDCreateRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0732ix extends C0738jc {

    /* JADX INFO: renamed from: a */
    public String f1724a;

    /* JADX INFO: renamed from: b */
    public String f1725b;

    /* JADX INFO: renamed from: c */
    public String f1726c;

    /* JADX INFO: renamed from: d */
    public String f1727d;

    /* JADX INFO: renamed from: e */
    public String f1728e;

    /* JADX INFO: renamed from: f */
    public String f1729f;

    /* JADX INFO: renamed from: g */
    public String f1730g;

    /* JADX INFO: renamed from: h */
    public String f1731h;

    /* JADX INFO: renamed from: i */
    public String f1732i;

    /* JADX INFO: renamed from: j */
    protected byte[] f1733j;

    public C0732ix(Context context) {
        super(context);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        byte[] bArr = this.f1733j;
        if (bArr != null) {
            return bArr;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("method", "create");
            jSONObject.put("package_name", C0716ih.m2411c(this.f1764k));
            jSONObject.put("model", Build.MODEL);
            jSONObject.put("os_version", Build.VERSION.RELEASE);
            jSONObject.put("os_type", TimeCalculator.PLATFORM_ANDROID);
            jSONObject.put("sdk_version", "4.3.13");
            String strM2711a = C0733iy.m2711a();
            this.f1724a = strM2711a;
            jSONObject.put("t1", strM2711a);
            String strM2715b = C0733iy.m2715b();
            this.f1725b = strM2715b;
            jSONObject.put("t2", strM2715b);
            String strM2718c = C0733iy.m2718c();
            this.f1726c = strM2718c;
            jSONObject.put("t3", strM2718c);
            String strM2719d = C0733iy.m2719d();
            this.f1727d = strM2719d;
            jSONObject.put("s1", strM2719d);
            String strM2720e = C0733iy.m2720e();
            this.f1728e = strM2720e;
            jSONObject.put("s2", strM2720e);
            String strM2721f = C0733iy.m2721f();
            this.f1729f = strM2721f;
            jSONObject.put("s3", strM2721f);
            String strM2722g = C0733iy.m2722g();
            this.f1730g = strM2722g;
            jSONObject.put("s4", strM2722g);
            jSONObject.put("uuid", C0733iy.m2712a(this.f1764k));
            jSONObject.put("android_id", C0720il.m2525g());
            jSONObject.put("hostname", C0733iy.m2723h());
            String strM2550t = C0720il.m2550t(this.f1764k);
            this.f1731h = strM2550t;
            jSONObject.put("gaid", strM2550t);
            String strM2522e = C0720il.m2522e(this.f1764k);
            this.f1732i = strM2522e;
            jSONObject.put("oaid", strM2522e);
            this.f1733j = C0733iy.m2714a(C0729iu.m2675d(jSONObject.toString().getBytes("utf-8")), C0729iu.m2670c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes());
        } catch (Throwable unused) {
        }
        return this.f1733j;
    }
}
