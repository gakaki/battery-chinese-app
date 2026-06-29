package com.alipay.android.phone.mrpc.core;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements w {
    public Method a;
    public byte[] b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f244c;
    public int d;
    public String e;
    public boolean f;

    public a(Method method, int i, String str, byte[] bArr, String str2, boolean z) {
        this.a = method;
        this.d = i;
        this.f244c = str;
        this.b = bArr;
        this.e = str2;
        this.f = z;
    }
}
