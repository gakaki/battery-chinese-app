package com.xiaomi.push;

import java.net.InetSocketAddress;

/* JADX INFO: loaded from: classes2.dex */
public final class ct {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f646a;

    public ct(String str, int i) {
        this.f646a = str;
        this.a = i;
    }

    public static ct a(String str, int i) {
        int iLastIndexOf = str.lastIndexOf(":");
        if (iLastIndexOf != -1) {
            String strSubstring = str.substring(0, iLastIndexOf);
            try {
                int i2 = Integer.parseInt(str.substring(iLastIndexOf + 1));
                if (i2 > 0) {
                    i = i2;
                }
            } catch (NumberFormatException unused) {
            }
            str = strSubstring;
        }
        return new ct(str, i);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static InetSocketAddress m397a(String str, int i) {
        ct ctVarA = a(str, i);
        return new InetSocketAddress(ctVarA.m398a(), ctVarA.a());
    }

    public int a() {
        return this.a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m398a() {
        return this.f646a;
    }

    public String toString() {
        if (this.a <= 0) {
            return this.f646a;
        }
        return this.f646a + ":" + this.a;
    }
}
