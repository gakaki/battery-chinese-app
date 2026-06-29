package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Handler;
import com.amap.api.col.p1093sl.C0862ns;
import com.autonavi.aps.amapapi.config.C1053a;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.i */
/* JADX INFO: compiled from: WifiAgeEstimator.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1065i extends AbstractC1057a<C0862ns> {
    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: a */
    final /* bridge */ /* synthetic */ void mo4326a(C0862ns c0862ns, long j) {
        a2(c0862ns, j);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: b */
    public final /* synthetic */ String mo4330b(C0862ns c0862ns) {
        return m4420a(c0862ns);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: c */
    final /* synthetic */ int mo4331c(C0862ns c0862ns) {
        return b2(c0862ns);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: d */
    final /* synthetic */ long mo4333d(C0862ns c0862ns) {
        return c2(c0862ns);
    }

    public C1065i(Context context, String str, Handler handler) {
        super(context, str, handler);
    }

    /* JADX INFO: renamed from: a */
    private static String m4420a(C0862ns c0862ns) {
        return c0862ns == null ? "" : c0862ns.m3542a();
    }

    /* JADX INFO: renamed from: b, reason: avoid collision after fix types in other method */
    private static int b2(C0862ns c0862ns) {
        if (c0862ns == null) {
            return -113;
        }
        return c0862ns.f2615c;
    }

    /* JADX INFO: renamed from: c, reason: avoid collision after fix types in other method */
    private static long c2(C0862ns c0862ns) {
        if (c0862ns == null) {
            return 0L;
        }
        return c0862ns.f2618f;
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: b */
    final long mo4329b() {
        return C1053a.f4054e;
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: c */
    final long mo4332c() {
        return C1053a.f4055f;
    }

    /* JADX INFO: renamed from: a, reason: avoid collision after fix types in other method */
    private static void a2(C0862ns c0862ns, long j) {
        if (c0862ns != null) {
            c0862ns.f2618f = j;
        }
    }
}
