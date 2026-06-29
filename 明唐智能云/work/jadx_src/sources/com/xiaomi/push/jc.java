package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class jc {
    public final byte a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public final String f1269a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public final short f1270a;

    public jc() {
        this("", (byte) 0, (short) 0);
    }

    public jc(String str, byte b, short s) {
        this.f1269a = str;
        this.a = b;
        this.f1270a = s;
    }

    public String toString() {
        return "<TField name:'" + this.f1269a + "' type:" + ((int) this.a) + " field-id:" + ((int) this.f1270a) + ">";
    }
}
