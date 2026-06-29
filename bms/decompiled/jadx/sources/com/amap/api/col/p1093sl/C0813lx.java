package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import io.dcloud.common.adapter.util.Logger;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lx */
/* JADX INFO: compiled from: MobileUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0813lx extends AbstractC0817ma {

    /* JADX INFO: renamed from: b */
    private Context f2256b;

    /* JADX INFO: renamed from: d */
    private boolean f2257d;

    /* JADX INFO: renamed from: e */
    private int f2258e;

    /* JADX INFO: renamed from: f */
    private int f2259f;

    /* JADX INFO: renamed from: a */
    private String f2255a = "iKey";

    /* JADX INFO: renamed from: g */
    private int f2260g = 0;

    /* JADX INFO: renamed from: a */
    private void m3224a(Context context, boolean z, int i, int i2, String str, int i3) {
        this.f2256b = context;
        this.f2257d = z;
        this.f2258e = i;
        this.f2259f = i2;
        this.f2255a = str;
        this.f2260g = i3;
    }

    public C0813lx(Context context, boolean z, int i, int i2, String str) {
        m3224a(context, z, i, i2, str, 0);
    }

    public C0813lx(Context context, boolean z, int i, int i2, String str, int i3) {
        m3224a(context, z, i, i2, str, i3);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: c */
    protected final boolean mo2787c() {
        if (C0720il.m2531j(this.f2256b) == 1) {
            return true;
        }
        if (!this.f2257d) {
            return false;
        }
        String strM2875a = C0757jv.m2875a(this.f2256b, this.f2255a);
        if (TextUtils.isEmpty(strM2875a)) {
            return true;
        }
        String[] strArrSplit = strM2875a.split("\\|");
        if (strArrSplit != null && strArrSplit.length >= 2) {
            return !C0729iu.m2653a(System.currentTimeMillis(), Logger.TIMESTAMP_YYYY_MM_DD).equals(strArrSplit[0]) || Integer.parseInt(strArrSplit[1]) < this.f2259f;
        }
        C0757jv.m2881b(this.f2256b, this.f2255a);
        return true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: a */
    public final int mo2783a() {
        int i;
        if ((C0720il.m2531j(this.f2256b) == 1 || (i = this.f2258e) <= 0) && ((i = this.f2260g) <= 0 || i >= Integer.MAX_VALUE)) {
            i = Integer.MAX_VALUE;
        }
        return this.f2477c != null ? Math.max(i, this.f2477c.mo2783a()) : i;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: a_ */
    public final void mo3225a_(int i) {
        if (C0720il.m2531j(this.f2256b) == 1) {
            return;
        }
        String strM2653a = C0729iu.m2653a(System.currentTimeMillis(), Logger.TIMESTAMP_YYYY_MM_DD);
        String strM2875a = C0757jv.m2875a(this.f2256b, this.f2255a);
        if (!TextUtils.isEmpty(strM2875a)) {
            String[] strArrSplit = strM2875a.split("\\|");
            if (strArrSplit == null || strArrSplit.length < 2) {
                C0757jv.m2881b(this.f2256b, this.f2255a);
            } else if (strM2653a.equals(strArrSplit[0])) {
                i += Integer.parseInt(strArrSplit[1]);
            }
        }
        C0757jv.m2878a(this.f2256b, this.f2255a, strM2653a + "|" + i);
    }
}
