package com.taobao.sophix.e;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class g {
    public static Class a = a("android.app.ContextImpl");
    public static Class b = a("android.app.ActivityThread");

    private static Class a(String str) {
        try {
            return Class.forName(str);
        } catch (Exception e) {
            d.b("ReflectUtil", "fail to reflect", e, new Object[0]);
            return null;
        }
    }

    public static Method a(Class cls, String str, Class... clsArr) throws NoSuchMethodException {
        Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
        if (!declaredMethod.isAccessible()) {
            declaredMethod.setAccessible(true);
        }
        return declaredMethod;
    }

    public static Constructor a(Class cls, Class... clsArr) throws NoSuchMethodException {
        Constructor declaredConstructor = cls.getDeclaredConstructor(clsArr);
        if (!declaredConstructor.isAccessible()) {
            declaredConstructor.setAccessible(true);
        }
        return declaredConstructor;
    }

    public static Field a(Class cls, String str) throws NoSuchFieldException {
        Field declaredField = cls.getDeclaredField(str);
        if (!declaredField.isAccessible()) {
            declaredField.setAccessible(true);
        }
        return declaredField;
    }
}
