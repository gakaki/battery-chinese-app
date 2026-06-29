package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Handler;
import com.amap.api.col.p0003l.ks;

/* JADX INFO: compiled from: WifiAgeEstimator.java */
/* JADX INFO: loaded from: classes.dex */
public final class h extends a<ks> {
    @Override // com.autonavi.aps.amapapi.restruct.a
    final /* bridge */ /* synthetic */ void a(ks ksVar, long j) {
        a2(ksVar, j);
    }

    @Override // com.autonavi.aps.amapapi.restruct.a
    public final /* synthetic */ String b(ks ksVar) {
        return a(ksVar);
    }

    @Override // com.autonavi.aps.amapapi.restruct.a
    final /* synthetic */ int c(ks ksVar) {
        return b2(ksVar);
    }

    @Override // com.autonavi.aps.amapapi.restruct.a
    final /* synthetic */ long d(ks ksVar) {
        return c2(ksVar);
    }

    public h(Context context, String str, Handler handler) {
        super(context, str, handler);
    }

    private static String a(ks ksVar) {
        return ksVar == null ? "" : ksVar.a();
    }

    /* JADX INFO: renamed from: b, reason: avoid collision after fix types in other method */
    private static int b2(ks ksVar) {
        if (ksVar == null) {
            return -113;
        }
        return ksVar.c;
    }

    /* JADX INFO: renamed from: c, reason: avoid collision after fix types in other method */
    private static long c2(ks ksVar) {
        if (ksVar == null) {
            return 0L;
        }
        return ksVar.f;
    }

    @Override // com.autonavi.aps.amapapi.restruct.a
    final long b() {
        return com.autonavi.aps.amapapi.config.a.e;
    }

    @Override // com.autonavi.aps.amapapi.restruct.a
    final long c() {
        return com.autonavi.aps.amapapi.config.a.f;
    }

    /* JADX INFO: renamed from: a, reason: avoid collision after fix types in other method */
    private static void a2(ks ksVar, long j) {
        if (ksVar != null) {
            ksVar.f = j;
        }
    }
}
