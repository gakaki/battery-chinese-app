package com.alibaba.sdk.android.feedback.xblink.f.a;

import kotlin.UShort;

/* JADX INFO: loaded from: classes.dex */
public class t extends com.alibaba.sdk.android.feedback.xblink.f.a {
    private static short d;

    private static int a(short s) {
        return s & UShort.MAX_VALUE;
    }

    public static synchronized long d() {
        long jCurrentTimeMillis;
        short s;
        jCurrentTimeMillis = (((System.currentTimeMillis() / 1000) << 16) & (-1)) | 6269010681299730432L;
        s = d;
        d = (short) (s + 1);
        return jCurrentTimeMillis | ((long) a(s));
    }

    public synchronized void a(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        mVar.a("msgId", String.valueOf(d()));
        if (bVar != null) {
            bVar.a(mVar);
        }
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if (!"getMsgId".equals(str)) {
            return false;
        }
        a(bVar, str2);
        return true;
    }
}
