package com.taobao.monitor.impl.common;

import android.app.ActivityManager;
import android.os.Build;
import android.util.Log;
import com.taobao.monitor.impl.logger.Logger;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* JADX INFO: compiled from: ActivityManagerHook.java */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    public static void start() {
        Object objA;
        Log.d("ActivityManagerHook", "start Hook IActivityManager...");
        try {
            Class<?> cls = Class.forName("android.app.ActivityManagerNative");
            if (Build.VERSION.SDK_INT >= 26) {
                objA = com.taobao.monitor.impl.util.c.a(null, ActivityManager.class.getDeclaredField("IActivityManagerSingleton"));
            } else {
                objA = com.taobao.monitor.impl.util.c.a(null, cls.getDeclaredField("gDefault"));
            }
            Class<?> cls2 = Class.forName("android.util.Singleton");
            try {
                Method declaredMethod = cls2.getDeclaredMethod("get", new Class[0]);
                declaredMethod.setAccessible(true);
                declaredMethod.invoke(objA, new Object[0]);
            } catch (Exception unused) {
            }
            Field declaredField = cls2.getDeclaredField("mInstance");
            Object objA2 = com.taobao.monitor.impl.util.c.a(objA, declaredField);
            if (objA2 == null) {
                return;
            }
            com.taobao.monitor.impl.util.c.a(objA, declaredField, objA2, Proxy.newProxyInstance(b.class.getClassLoader(), new Class[]{Class.forName("android.app.IActivityManager")}, new c(objA2)));
            Logger.d("ActivityManagerHook", "Hook IActivityManager success");
        } catch (Exception unused2) {
            Logger.d("ActivityManagerHook", "Hook IActivityManager failed");
        }
    }
}
