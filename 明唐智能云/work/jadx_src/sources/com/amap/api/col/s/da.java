package com.amap.api.col.s;

import android.os.Build;

/* JADX INFO: compiled from: Rom.java */
/* JADX INFO: loaded from: classes.dex */
public enum da {
    MIUI(ci.c("IeGlhb21p")),
    Flyme(ci.c("IbWVpenU")),
    RH(ci.c("IaHVhd2Vp")),
    ColorOS(ci.c("Ib3Bwbw")),
    FuntouchOS(ci.c("Idml2bw")),
    SmartisanOS(ci.c("Mc21hcnRpc2Fu")),
    AmigoOS(ci.c("IYW1pZ28")),
    EUI(ci.c("IbGV0dg")),
    Sense(ci.c("EaHRj")),
    LG(ci.c("EbGdl")),
    Google(ci.c("IZ29vZ2xl")),
    NubiaUI(ci.c("IbnViaWE")),
    Other("");

    private String n;
    private int o;
    private String p;
    private String q;
    private String r = Build.MANUFACTURER;

    da(String str) {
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
