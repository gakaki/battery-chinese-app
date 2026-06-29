package com.amap.api.col.p1093sl;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ek */
/* JADX INFO: compiled from: MethodCallHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0611ek {

    /* JADX INFO: renamed from: b */
    private boolean f839b = false;

    /* JADX INFO: renamed from: a */
    ArrayList<a> f838a = new ArrayList<>();

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0024, code lost:
    
        r4 = r3.f841b.getClass();
     */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final synchronized void m1712a() {
        Class<?> cls;
        Method declaredMethod;
        if (this.f839b) {
            return;
        }
        this.f839b = true;
        for (int i = 0; i < this.f838a.size(); i++) {
            a aVar = this.f838a.get(i);
            try {
                try {
                    try {
                        if (aVar.f841b != null && cls != null) {
                            try {
                                declaredMethod = cls.getDeclaredMethod(aVar.f840a, aVar.f842c);
                            } catch (NoSuchMethodException unused) {
                                if (aVar.f842c.length > 0) {
                                    Class<?>[] clsArr = new Class[aVar.f842c.length];
                                    for (int i2 = 0; i2 < aVar.f842c.length; i2++) {
                                        if (aVar.f842c[i2].getInterfaces().length > 0) {
                                            clsArr[i2] = aVar.f842c[i2].getInterfaces()[0];
                                        }
                                    }
                                    declaredMethod = cls.getDeclaredMethod(aVar.f840a, clsArr);
                                } else {
                                    declaredMethod = null;
                                }
                            }
                            if (declaredMethod != null) {
                                declaredMethod.setAccessible(true);
                                declaredMethod.invoke(aVar.f841b, aVar.f843d);
                            }
                        }
                    } catch (NoSuchMethodException e) {
                        e.printStackTrace();
                    }
                } catch (IllegalAccessException e2) {
                    e2.printStackTrace();
                } catch (IllegalArgumentException e3) {
                    e3.printStackTrace();
                }
            } catch (SecurityException e4) {
                e4.printStackTrace();
            } catch (InvocationTargetException e5) {
                e5.printStackTrace();
            }
        }
        this.f838a.clear();
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m1713a(Object obj, Object... objArr) {
        try {
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            if (stackTrace != null && stackTrace.length >= 3) {
                this.f838a.add(new a(obj, stackTrace[3].getMethodName(), objArr));
            }
        } catch (Throwable unused) {
        }
        this.f839b = false;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ek$a */
    /* JADX INFO: compiled from: MethodCallHelper.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        private String f840a;

        /* JADX INFO: renamed from: b */
        private Object f841b;

        /* JADX INFO: renamed from: c */
        private Class<?>[] f842c;

        /* JADX INFO: renamed from: d */
        private Object[] f843d;

        public a(Object obj, String str, Object... objArr) {
            this.f841b = obj;
            this.f840a = str;
            if (objArr == null || objArr.length <= 0) {
                return;
            }
            this.f842c = new Class[objArr.length];
            for (int i = 0; i < objArr.length; i++) {
                this.f842c[i] = objArr[i].getClass();
            }
            this.f843d = new Object[objArr.length];
            for (int i2 = 0; i2 < objArr.length; i2++) {
                this.f843d[i2] = objArr[i2];
            }
        }
    }
}
