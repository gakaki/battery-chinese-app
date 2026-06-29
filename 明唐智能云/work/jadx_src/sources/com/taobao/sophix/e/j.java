package com.taobao.sophix.e;

import android.os.Build;
import android.text.TextUtils;
import anetwork.channel.util.RequestConstant;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class j {
    private static boolean a = false;
    private static List<a> b = new ArrayList();

    public static void a(String str, int i) {
        d.b("SupportUtils", "addModelToBlackList", "modelName", str, "sdkVersion", Integer.valueOf(i));
        b.add(new a(str, i));
    }

    public static boolean a() {
        return a || !b();
    }

    private static boolean b() {
        String str = Build.MODEL;
        int i = Build.VERSION.SDK_INT;
        if (i < 14) {
            d.e("SupportUtils", "isInBlackList", "don't support sdk " + i);
            return true;
        }
        for (a aVar : b) {
            if (i == aVar.b || aVar.b == 0) {
                if (str.equals(aVar.a)) {
                    return true;
                }
            }
        }
        try {
            Method methodA = g.a(Class.forName("android.os.SystemProperties"), "get", String.class);
            String str2 = (String) methodA.invoke(null, "ro.yunos.version");
            if (!TextUtils.isEmpty(str2)) {
                d.c("SupportUtils", "isInBlackList", "yun os version", str2);
                if (Build.VERSION.SDK_INT < 21) {
                    d.e("SupportUtils", "isInBlackList", "don't support this yun os device");
                    return true;
                }
            }
            if (Build.VERSION.SDK_INT == 23 && !com.taobao.sophix.b.b.f) {
                String str3 = (String) methodA.invoke(null, "dalvik.vm.usejit");
                if (!TextUtils.isEmpty(str3) && str3.equals(RequestConstant.TRUE)) {
                    d.e("SupportUtils", "isInBlackList", "don't support art device with jit enabled of low version");
                    return true;
                }
            }
        } catch (Exception e) {
            d.b("SupportUtils", "isInBlackList", e, new Object[0]);
        }
        return false;
    }

    /* JADX INFO: compiled from: Sophix */
    private static class a {
        String a;
        int b;

        a(String str, int i) {
            this.a = str;
            this.b = i;
        }
    }
}
