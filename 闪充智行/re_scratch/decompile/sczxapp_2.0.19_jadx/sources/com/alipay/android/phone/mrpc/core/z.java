package com.alipay.android.phone.mrpc.core;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class z implements InvocationHandler {
    public g a;
    public Class<?> b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public aa f254c;

    public z(g gVar, Class<?> cls, aa aaVar) {
        this.a = gVar;
        this.b = cls;
        this.f254c = aaVar;
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) {
        return this.f254c.a(obj, this.b, method, objArr);
    }
}
