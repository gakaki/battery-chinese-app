package com.alibaba.sdk.android.httpdns.probe;

import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
class a implements Runnable {
    private f a;
    private ConcurrentHashMap<String, Long> b = new ConcurrentHashMap<>();
    private String host;
    private String[] ips;
    private long j;
    private int port;

    public a(long j, String str, String[] strArr, int i, f fVar) {
        this.a = null;
        this.j = j;
        this.host = str;
        this.ips = strArr;
        this.port = i;
        this.a = fVar;
    }

    private c a(String[] strArr) {
        String[] strArr2 = this.ips;
        if (strArr2 == null || strArr2.length == 0 || strArr == null || strArr.length == 0) {
            return null;
        }
        String str = strArr2[0];
        String str2 = strArr[0];
        return new c(this.host, strArr, str, str2, this.b.containsKey(str) ? this.b.get(str).longValue() : 2147483647L, this.b.containsKey(str2) ? this.b.get(str2).longValue() : 2147483647L);
    }

    private String[] a(ConcurrentHashMap<String, Long> concurrentHashMap) {
        if (concurrentHashMap == null) {
            return null;
        }
        int size = concurrentHashMap.size();
        String[] strArr = new String[size];
        Iterator<String> it = concurrentHashMap.keySet().iterator();
        int i = 0;
        while (it.hasNext()) {
            strArr[i] = new String(it.next());
            i++;
        }
        for (int i2 = 0; i2 < size - 1; i2++) {
            int i3 = 0;
            while (i3 < (size - i2) - 1) {
                int i4 = i3 + 1;
                if (concurrentHashMap.get(strArr[i3]).longValue() > concurrentHashMap.get(strArr[i4]).longValue()) {
                    String str = strArr[i3];
                    strArr[i3] = strArr[i4];
                    strArr[i4] = str;
                }
                i3 = i4;
            }
        }
        return strArr;
    }

    @Override // java.lang.Runnable
    public void run() {
        String[] strArrA;
        String[] strArr = this.ips;
        if (strArr == null || strArr.length == 0) {
            return;
        }
        CountDownLatch countDownLatch = new CountDownLatch(this.ips.length);
        for (int i = 0; i < this.ips.length; i++) {
            com.alibaba.sdk.android.httpdns.c.a().execute(new g(this.ips[i], this.port, countDownLatch, this.b));
        }
        try {
            countDownLatch.await(com.heytap.mcssdk.constant.a.q, TimeUnit.MILLISECONDS);
            if (this.a == null || (strArrA = a(this.b)) == null || strArrA.length == 0) {
                return;
            }
            this.a.a(this.j, a(strArrA));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
