package com.autonavi.aps.amapapi.utils;

import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.f */
/* JADX INFO: compiled from: Reflect.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1083f {
    /* JADX INFO: renamed from: a */
    public static Object m4651a(String str, String str2) throws Exception {
        Class<?> cls = Class.forName(str);
        Field field = cls.getField(str2);
        field.setAccessible(true);
        return field.get(cls);
    }

    /* JADX INFO: renamed from: b */
    public static int m4654b(String str, String str2) throws Exception {
        return ((Integer) m4651a(str, str2)).intValue();
    }

    /* JADX INFO: renamed from: a */
    public static Object m4650a(Object obj, String str, Object... objArr) {
        try {
            return m4649a(obj, obj.getClass(), str, objArr);
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    public static int m4653b(Object obj, String str, Object... objArr) throws Exception {
        return ((Integer) m4650a(obj, str, objArr)).intValue();
    }

    /* JADX INFO: renamed from: a */
    public static Object m4652a(String str, String str2, Object[] objArr, Class<?>[] clsArr) throws Exception {
        return m4648a(Class.forName(str), str2, objArr, clsArr);
    }

    /* JADX INFO: renamed from: a */
    private static Object m4648a(Class<?> cls, String str, Object[] objArr, Class<?>[] clsArr) throws Exception {
        Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
        if (!declaredMethod.isAccessible()) {
            declaredMethod.setAccessible(true);
        }
        return declaredMethod.invoke(null, objArr);
    }

    /* JADX INFO: renamed from: a */
    public static Object m4649a(Object obj, Class<?> cls, String str, Object... objArr) throws Exception {
        Class<?>[] clsArr = new Class[objArr.length];
        int length = objArr.length;
        for (int i = 0; i < length; i++) {
            Class<?> cls2 = objArr[i].getClass();
            clsArr[i] = cls2;
            if (cls2 == Integer.class) {
                clsArr[i] = Integer.TYPE;
            }
            if (clsArr[i] == Boolean.class) {
                clsArr[i] = Boolean.TYPE;
            }
            if (clsArr[i] == Double.class) {
                clsArr[i] = Double.TYPE;
            }
        }
        Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
        if (!declaredMethod.isAccessible()) {
            declaredMethod.setAccessible(true);
        }
        try {
            return declaredMethod.invoke(obj, objArr);
        } catch (Throwable th) {
            try {
                if (th instanceof InvocationTargetException) {
                    C1079b.m4607a(th.getTargetException(), "Reflect", "invokeMethod ".concat(String.valueOf(str)));
                }
            } catch (Throwable unused) {
            }
            return null;
        }
    }
}
