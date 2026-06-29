package com.alipay.sdk.m.e;

import android.util.Log;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public static final String a = "OpenId";
    public static boolean b = false;

    public static void a(boolean z) {
        Log.d(a, "setDebug:" + z);
        b = z;
    }

    public static void b(String str, Object... objArr) {
        if (b) {
            Log.d(a, a(str, objArr));
        }
    }

    public static void c(String str, Object... objArr) {
        if (b) {
            Log.e(a, a(str, objArr));
        }
    }

    public static void d(String str, Object... objArr) {
        if (b) {
            Log.i(a, a(str, objArr));
        }
    }

    public static void e(String str, Object... objArr) {
        if (b) {
            Log.w(a, a(str, objArr));
        }
    }

    public static String a(String str, Object... objArr) {
        if (str == null && objArr == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        if (str == null) {
            str = Operators.SUB;
        }
        int i = 0;
        sb.append(String.format("[%s] ", str));
        if (objArr != null) {
            int length = objArr.length;
            while (true) {
                int i2 = i + 1;
                if (i2 >= objArr.length) {
                    break;
                }
                sb.append(a(objArr[i], objArr[i2]));
                if (i2 < length - 1) {
                    sb.append(",");
                }
                i += 2;
            }
            if (i == objArr.length - 1) {
                sb.append(objArr[i]);
            }
        }
        return sb.toString();
    }

    public static String a(Object obj, Object obj2) {
        if (obj == null) {
            obj = "";
        }
        if (obj2 == null) {
            obj2 = "";
        }
        return String.format("%s:%s", obj, obj2);
    }
}
