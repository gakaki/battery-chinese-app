package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class u {
    public static String a(String str, String str2) {
        try {
            return (String) v.a(null, "android.os.SystemProperties").getMethod("get", String.class, String.class).invoke(null, str, str2);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("SystemProperties.get: " + e);
            return str2;
        }
    }
}
