package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Handler;
import com.autonavi.aps.amapapi.config.C1053a;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.c */
/* JADX INFO: compiled from: CellAgeEstimator.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1059c extends AbstractC1057a<C1060d> {
    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: a */
    final /* bridge */ /* synthetic */ void mo4326a(C1060d c1060d, long j) {
        a2(c1060d, j);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: b */
    public final /* synthetic */ String mo4330b(C1060d c1060d) {
        return m4345a(c1060d);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: c */
    final /* synthetic */ int mo4331c(C1060d c1060d) {
        return b2(c1060d);
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: d */
    final /* synthetic */ long mo4333d(C1060d c1060d) {
        return c2(c1060d);
    }

    public C1059c(Context context, String str, Handler handler) {
        super(context, str, handler);
    }

    /* JADX INFO: renamed from: a */
    private static String m4345a(C1060d c1060d) {
        return c1060d == null ? "" : c1060d.m4349b();
    }

    /* JADX INFO: renamed from: b, reason: avoid collision after fix types in other method */
    private static int b2(C1060d c1060d) {
        if (c1060d == null) {
            return 99;
        }
        return c1060d.f4136s;
    }

    /* JADX INFO: renamed from: c, reason: avoid collision after fix types in other method */
    private static long c2(C1060d c1060d) {
        if (c1060d == null) {
            return 0L;
        }
        return c1060d.f4137t;
    }

    /* JADX INFO: renamed from: a, reason: avoid collision after fix types in other method */
    private static void a2(C1060d c1060d, long j) {
        if (c1060d != null) {
            c1060d.f4137t = j;
        }
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: b */
    final long mo4329b() {
        return C1053a.f4056g;
    }

    @Override // com.autonavi.aps.amapapi.restruct.AbstractC1057a
    /* JADX INFO: renamed from: c */
    final long mo4332c() {
        return C1053a.f4057h;
    }
}
