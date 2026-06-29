package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.ThreadFactoryC0819mc;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dx */
/* JADX INFO: compiled from: ThreadUtilPoolFactory.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0597dx {
    /* JADX INFO: renamed from: a */
    public static C0820md m1510a(String str) {
        return C0820md.m3333a(new ThreadFactoryC0819mc.a().m3328a(str).m3331b());
    }

    /* JADX INFO: renamed from: a */
    public static C0820md m1509a(int i, BlockingQueue<Runnable> blockingQueue, String str) {
        return C0820md.m3333a(new ThreadFactoryC0819mc.a().m3326a().m3327a(i).m3330a(blockingQueue).m3328a(str).m3331b());
    }
}
