package com.amap.api.col.p0003l;

import android.os.Build;

/* JADX INFO: compiled from: Rom.java */
/* JADX INFO: loaded from: classes.dex */
public enum gt {
    MIUI(fv.c("IeGlhb21p")),
    Flyme(fv.c("IbWVpenU")),
    RH(fv.c("IaHVhd2Vp")),
    ColorOS(fv.c("Ib3Bwbw")),
    FuntouchOS(fv.c("Idml2bw")),
    SmartisanOS(fv.c("Mc21hcnRpc2Fu")),
    AmigoOS(fv.c("IYW1pZ28")),
    EUI(fv.c("IbGV0dg")),
    Sense(fv.c("EaHRj")),
    LG(fv.c("EbGdl")),
    Google(fv.c("IZ29vZ2xl")),
    NubiaUI(fv.c("IbnViaWE")),
    Other("");

    private String n;
    private int o;
    private String p;
    private String q;
    private String r = Build.MANUFACTURER;

    gt(String str) {
        this.n = str;
    }

    public final String a() {
        return this.n;
    }

    public final void a(int i) {
        this.o = i;
    }

    public final String b() {
        return this.p;
    }

    public final void a(String str) {
        this.p = str;
    }

    public final void b(String str) {
        this.q = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return "ROM{name='" + name() + "',versionCode=" + this.o + ", versionName='" + this.q + "',ma=" + this.n + "',manufacturer=" + this.r + "'}";
    }
}
