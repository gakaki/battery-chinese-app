package com.alibaba.sdk.android.feedback.xblink.g;

import javax.net.ssl.X509TrustManager;

/* JADX INFO: loaded from: classes.dex */
public class d {
    private static final String b = d.class.getSimpleName();
    protected static X509TrustManager a = null;

    public static X509TrustManager a() {
        if (a == null) {
            try {
                a = new a();
            } catch (Exception e) {
                e.printStackTrace();
                a = null;
            }
        }
        return a;
    }
}
