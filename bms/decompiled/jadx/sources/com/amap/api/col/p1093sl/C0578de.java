package com.amap.api.col.p1093sl;

import android.content.Context;
import android.util.Log;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: com.amap.api.col.3sl.de */
/* JADX INFO: compiled from: AuthLogUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0578de {

    /* JADX INFO: renamed from: a */
    static String f646a;

    static {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 80; i++) {
            sb.append("=");
        }
        f646a = sb.toString();
    }

    /* JADX INFO: renamed from: a */
    public static void m1414a() {
        m1418c(f646a);
        m1418c("当前使用的自定义地图样式文件和目前版本不匹配，请到官网(lbs.amap.com)更新新版样式文件");
        m1418c(f646a);
    }

    /* JADX INFO: renamed from: a */
    public static void m1416a(String str) {
        m1418c(f646a);
        m1418c(str);
        m1418c(f646a);
    }

    /* JADX INFO: renamed from: a */
    public static void m1415a(Context context, String str) {
        m1418c(f646a);
        if (context != null) {
            m1417b("key:" + C0716ih.m2415f(context));
        }
        m1418c(str);
        m1418c(f646a);
    }

    /* JADX INFO: renamed from: b */
    private static void m1417b(String str) {
        if (str.length() < 78) {
            StringBuilder sb = new StringBuilder("|");
            sb.append(str);
            for (int i = 0; i < 78 - str.length(); i++) {
                sb.append(Operators.SPACE_STR);
            }
            sb.append("|");
            m1418c(sb.toString());
            return;
        }
        m1418c("|" + str.substring(0, 78) + "|");
        m1417b(str.substring(78));
    }

    /* JADX INFO: renamed from: c */
    private static void m1418c(String str) {
        Log.i("authErrLog", str);
    }
}
