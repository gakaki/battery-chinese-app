package io.dcloud.p058h.p066c.p070c.p072b.p075d;

import android.text.TextUtils;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.e */
/* JADX INFO: loaded from: classes.dex */
public class C2502e {

    /* JADX INFO: renamed from: a */
    private static String f6530a;

    /* JADX INFO: renamed from: b */
    private static String f6531b;

    /* JADX INFO: renamed from: a */
    public static String m6809a() {
        if (TextUtils.isEmpty(f6531b)) {
            try {
                f6531b = m6810a("@\\ED=XD][Z]F\\AEM");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f6531b;
    }

    /* JADX INFO: renamed from: b */
    public static String m6811b() {
        if (TextUtils.isEmpty(f6530a)) {
            try {
                f6530a = m6810a("LKdg}l.:\"8V9+>88");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f6530a;
    }

    /* JADX INFO: renamed from: a */
    private static String m6810a(String str) throws Exception {
        byte[] bytes = str.getBytes("GBK");
        for (int i = 0; i < bytes.length; i++) {
            bytes[i] = (byte) (bytes[i] ^ 8);
        }
        return new String(bytes, "GBK");
    }
}
