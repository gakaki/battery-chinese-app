package com.xiaomi.push.service;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes2.dex */
public class bd {
    private static long a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static String f1383a = "";

    public static String a() {
        if (TextUtils.isEmpty(f1383a)) {
            f1383a = com.xiaomi.push.bp.a(4);
        }
        StringBuilder sb = new StringBuilder();
        sb.append(f1383a);
        long j = a;
        a = 1 + j;
        sb.append(j);
        return sb.toString();
    }

    public static String a(String str) {
        if (TextUtils.isEmpty(str) || str.length() < 32) {
            return str;
        }
        try {
            return "BlockId_" + str.substring(8);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.d("Exception occurred when filtering registration packet id for log. " + e);
            return "UnexpectedId";
        }
    }

    public static String b() {
        return com.xiaomi.push.bp.a(32);
    }
}
