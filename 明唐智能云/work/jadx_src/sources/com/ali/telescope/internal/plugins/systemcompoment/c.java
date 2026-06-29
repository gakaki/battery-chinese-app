package com.ali.telescope.internal.plugins.systemcompoment;

import android.app.Application;
import com.ali.telescope.util.AccessibleEnlarger;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: HandlerReplaceHook.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements d {
    @Override // com.ali.telescope.internal.plugins.systemcompoment.d
    public boolean a(Application application, f fVar) {
        try {
            com.ali.telescope.internal.plugins.b.d();
            Class<?> cls = Class.forName("android.app.ActivityThread");
            Constructor<?> declaredConstructor = cls.getDeclaredConstructor(new Class[0]);
            AccessibleEnlarger.enlargeClass(cls);
            AccessibleEnlarger.enlargeMethod(declaredConstructor);
            Object objNewInstance = Class.forName("com.ali.telescope.internal.plugins.systemcompoment.FakeActivityThread").newInstance();
            Class<?> cls2 = Class.forName("android.app.ActivityThread$H");
            Constructor<?>[] declaredConstructors = cls2.getDeclaredConstructors();
            AccessibleEnlarger.enlargeClass(cls2);
            for (Constructor<?> constructor : declaredConstructors) {
                AccessibleEnlarger.enlargeMethod(constructor);
            }
            Method declaredMethod = cls.getDeclaredMethod("currentActivityThread", new Class[0]);
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(null, new Object[0]);
            Field declaredField = cls.getDeclaredField("mH");
            declaredField.setAccessible(true);
            AccessibleEnlarger.enlargeField(declaredField);
            declaredField.set(objInvoke, Class.forName("com.ali.telescope.internal.plugins.systemcompoment.FakeActivityThread$FakeActivityThread$H").getDeclaredConstructors()[0].newInstance(objNewInstance, declaredField.get(objInvoke), application, objInvoke, fVar));
            return true;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }
}
