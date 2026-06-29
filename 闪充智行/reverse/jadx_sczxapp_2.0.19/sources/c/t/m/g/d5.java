package c.t.m.g;

import java.lang.reflect.Method;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d5 {
    public static Object a(Object obj, String str, Class[] clsArr, Object[] objArr) {
        return a(obj.getClass(), obj, str, clsArr, objArr);
    }

    public static Object a(Class<?> cls, Object obj, String str, Class[] clsArr, Object[] objArr) {
        try {
            Method declaredMethod = b5.c(clsArr) ? cls.getDeclaredMethod(str, null) : cls.getDeclaredMethod(str, clsArr);
            if (declaredMethod != null) {
                boolean zIsAccessible = declaredMethod.isAccessible();
                declaredMethod.setAccessible(true);
                Object objInvoke = declaredMethod.invoke(obj, objArr);
                declaredMethod.setAccessible(zIsAccessible);
                return objInvoke;
            }
            if (u4.a()) {
                u4.b("ReflectUtil", "method " + str + "() is null.");
            }
            return null;
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("ReflectUtil", "invoke " + str + " error.", th);
            }
            return null;
        }
    }
}
