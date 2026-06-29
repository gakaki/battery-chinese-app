package com.alipay.android.phone.mrpc.core;

import com.alipay.mobile.framework.service.annotation.OperationType;
import com.alipay.mobile.framework.service.annotation.ResetCookie;
import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class aa {
    private static final ThreadLocal<Object> a = new ThreadLocal<>();
    private static final ThreadLocal<Map<String, Object>> b = new ThreadLocal<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte f246c = 0;
    private AtomicInteger d = new AtomicInteger();
    private y e;

    public aa(y yVar) {
        this.e = yVar;
    }

    private void a(Object obj, Class<?> cls, Method method, Object[] objArr, Annotation[] annotationArr) {
    }

    private void a(Object obj, byte[] bArr, Class<?> cls, Method method, Object[] objArr, Annotation[] annotationArr) {
    }

    private void a(Object obj, byte[] bArr, Class<?> cls, Method method, Object[] objArr, Annotation[] annotationArr, RpcException rpcException) {
        throw rpcException;
    }

    private byte[] a(Method method, Object[] objArr, String str, int i, boolean z) {
        com.alipay.android.phone.mrpc.core.a.f fVarA = a(i, str, objArr);
        ThreadLocal<Map<String, Object>> threadLocal = b;
        if (threadLocal.get() != null) {
            fVarA.a(threadLocal.get());
        }
        byte[] bArr = (byte[]) a(method, i, str, fVarA.a(), z).a();
        threadLocal.set(null);
        return bArr;
    }

    public com.alipay.android.phone.mrpc.core.a.c a(Type type, byte[] bArr) {
        return new com.alipay.android.phone.mrpc.core.a.d(type, bArr);
    }

    public com.alipay.android.phone.mrpc.core.a.f a(int i, String str, Object[] objArr) {
        return new com.alipay.android.phone.mrpc.core.a.e(i, str, objArr);
    }

    public w a(Method method, int i, String str, byte[] bArr, boolean z) {
        return new j(this.e.a(), method, i, str, bArr, z);
    }

    public Object a(Object obj, Class<?> cls, Method method, Object[] objArr) {
        String str;
        Object[] objArr2;
        Method method2;
        Class<?> cls2;
        byte[] bArr;
        Object obj2;
        aa aaVar;
        if (ac.a()) {
            throw new IllegalThreadStateException("can't in main thread call rpc .");
        }
        OperationType operationType = (OperationType) method.getAnnotation(OperationType.class);
        boolean z = method.getAnnotation(ResetCookie.class) != null;
        Type genericReturnType = method.getGenericReturnType();
        Annotation[] annotations = method.getAnnotations();
        ThreadLocal<Object> threadLocal = a;
        byte[] bArrA = null;
        threadLocal.set(null);
        b.set(null);
        if (operationType == null) {
            throw new IllegalStateException("OperationType must be set.");
        }
        String strValue = operationType.value();
        int iIncrementAndGet = this.d.incrementAndGet();
        a(obj, cls, method, objArr, annotations);
        boolean z2 = z;
        try {
            if (this.f246c == 0) {
                str = strValue;
                try {
                    bArrA = a(method, objArr, str, iIncrementAndGet, z2);
                    Object objA = a(genericReturnType, bArrA).a();
                    if (genericReturnType != Void.TYPE) {
                        threadLocal.set(objA);
                    }
                } catch (RpcException e) {
                    e = e;
                    RpcException rpcException = e;
                    bArr = bArrA;
                    rpcException.setOperationType(str);
                    aaVar = this;
                    obj2 = obj;
                    cls2 = cls;
                    method2 = method;
                    objArr2 = objArr;
                    aaVar.a(obj2, bArr, cls2, method2, objArr2, annotations, rpcException);
                }
            }
            aaVar = this;
            obj2 = obj;
            cls2 = cls;
            method2 = method;
            objArr2 = objArr;
            bArr = bArrA;
        } catch (RpcException e2) {
            e = e2;
            str = strValue;
        }
        aaVar.a(obj2, bArr, cls2, method2, objArr2, annotations);
        return a.get();
    }
}
