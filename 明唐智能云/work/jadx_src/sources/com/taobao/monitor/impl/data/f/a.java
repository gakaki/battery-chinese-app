package com.taobao.monitor.impl.data.f;

import android.net.TrafficStats;
import android.os.Process;

/* JADX INFO: compiled from: TrafficTracker.java */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private static long[] a = new long[2];
    private static int j = -1;
    private static boolean n;

    static {
        int iMyUid = Process.myUid();
        j = iMyUid;
        long[] jArr = a;
        long uidRxBytes = TrafficStats.getUidRxBytes(iMyUid);
        boolean z = false;
        jArr[0] = uidRxBytes;
        a[1] = TrafficStats.getUidTxBytes(j);
        long[] jArr2 = a;
        if (jArr2[0] >= 0 && jArr2[1] >= 0) {
            z = true;
        }
        n = z;
    }

    public static long[] a() {
        int i;
        if (n && (i = j) > 0) {
            a[0] = TrafficStats.getUidRxBytes(i);
            a[1] = TrafficStats.getUidTxBytes(j);
            return a;
        }
        return a;
    }
}
