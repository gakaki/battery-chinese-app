package com.amap.api.col.p1093sl;

import android.os.Build;

/* JADX INFO: renamed from: com.amap.api.col.3sl.js */
/* JADX INFO: compiled from: Rom.java */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC0754js {
    MIUI(C0729iu.m2670c("IeGlhb21p")),
    Flyme(C0729iu.m2670c("IbWVpenU")),
    RH(C0729iu.m2670c("IaHVhd2Vp")),
    ColorOS(C0729iu.m2670c("Ib3Bwbw")),
    FuntouchOS(C0729iu.m2670c("Idml2bw")),
    SmartisanOS(C0729iu.m2670c("Mc21hcnRpc2Fu")),
    AmigoOS(C0729iu.m2670c("IYW1pZ28")),
    EUI(C0729iu.m2670c("IbGV0dg")),
    Sense(C0729iu.m2670c("EaHRj")),
    LG(C0729iu.m2670c("EbGdl")),
    Google(C0729iu.m2670c("IZ29vZ2xl")),
    NubiaUI(C0729iu.m2670c("IbnViaWE")),
    Other("");


    /* JADX INFO: renamed from: n */
    private String f1870n;

    /* JADX INFO: renamed from: o */
    private int f1871o;

    /* JADX INFO: renamed from: p */
    private String f1872p;

    /* JADX INFO: renamed from: q */
    private String f1873q;

    /* JADX INFO: renamed from: r */
    private String f1874r = Build.MANUFACTURER;

    /* JADX INFO: renamed from: a */
    public final String m2848a() {
        return this.f1870n;
    }

    /* JADX INFO: renamed from: a */
    public final void m2849a(int i) {
        this.f1871o = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m2850a(String str) {
        this.f1872p = str;
    }

    /* JADX INFO: renamed from: b */
    public final String m2851b() {
        return this.f1872p;
    }

    /* JADX INFO: renamed from: b */
    public final void m2852b(String str) {
        this.f1873q = str;
    }

    EnumC0754js(String str) {
        this.f1870n = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return "ROM{name='" + name() + "',versionCode=" + this.f1871o + ", versionName='" + this.f1873q + "',ma=" + this.f1870n + "',manufacturer=" + this.f1874r + "'}";
    }
}
