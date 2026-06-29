package com.g.gysdk.a;

/* JADX INFO: loaded from: classes.dex */
public class ar {
    public static String a(Throwable th) {
        return a(th, null);
    }

    public static String a(Throwable th, String str) {
        String str2;
        if (th == null) {
            return str != null ? str : "nullThrowable";
        }
        Throwable cause = th.getCause();
        StringBuilder sb = new StringBuilder();
        sb.append(th.toString());
        if (cause == null) {
            str2 = "";
        } else {
            str2 = ", Caused by: " + cause.toString();
        }
        sb.append(str2);
        return sb.toString();
    }
}
