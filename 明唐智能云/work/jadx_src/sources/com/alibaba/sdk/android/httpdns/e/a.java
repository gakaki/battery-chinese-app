package com.alibaba.sdk.android.httpdns.e;

import android.util.Log;
import com.efs.sdk.base.core.util.NetworkUtil;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private String u;

    /* JADX INFO: renamed from: com.alibaba.sdk.android.httpdns.e.a$a, reason: collision with other inner class name */
    private static final class C0024a {
        private static final a a = new a();
    }

    private a() {
        try {
            Random random = new Random();
            char[] cArr = new char[12];
            for (int i = 0; i < 12; i++) {
                cArr[i] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789".charAt(random.nextInt(62));
            }
            this.u = new String(cArr);
        } catch (Exception e) {
            Log.d("SessionTrackMgr", e.getMessage(), e);
        }
    }

    public static a a() {
        return C0024a.a;
    }

    public String getSessionId() {
        return this.u;
    }

    public String j() {
        return com.alibaba.sdk.android.httpdns.c.a.a().j();
    }

    public String m() {
        int networkType = com.alibaba.sdk.android.httpdns.c.a.a().getNetworkType();
        return networkType != 1 ? networkType != 2 ? networkType != 3 ? networkType != 4 ? "unknown" : NetworkUtil.NETWORK_CLASS_4G : NetworkUtil.NETWORK_CLASS_3G : NetworkUtil.NETWORK_CLASS_2G : "wifi";
    }
}
