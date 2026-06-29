package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.jc;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: compiled from: ThreadUtilPoolFactory.java */
/* JADX INFO: loaded from: classes.dex */
public final class dw {
    public static jd a(String str) {
        return jd.a(new jc.a().a(str).b());
    }

    public static jd a(int i, BlockingQueue<Runnable> blockingQueue, String str) {
        return jd.a(new jc.a().a().a(i).a(blockingQueue).a(str).b());
    }
}
