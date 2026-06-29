package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lz */
/* JADX INFO: compiled from: TimeUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0815lz extends AbstractC0817ma {

    /* JADX INFO: renamed from: a */
    protected int f2262a;

    /* JADX INFO: renamed from: b */
    protected long f2263b;

    /* JADX INFO: renamed from: d */
    private String f2264d;

    /* JADX INFO: renamed from: e */
    private Context f2265e;

    public C0815lz(Context context, int i, String str, AbstractC0817ma abstractC0817ma) {
        super(abstractC0817ma);
        this.f2262a = i;
        this.f2264d = str;
        this.f2265e = context;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: a_ */
    public final void mo3226a_(boolean z) {
        super.mo3226a_(z);
        if (z) {
            String str = this.f2264d;
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.f2263b = jCurrentTimeMillis;
            C0757jv.m2878a(this.f2265e, str, String.valueOf(jCurrentTimeMillis));
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0817ma
    /* JADX INFO: renamed from: c */
    protected final boolean mo2787c() {
        if (this.f2263b == 0) {
            String strM2875a = C0757jv.m2875a(this.f2265e, this.f2264d);
            this.f2263b = TextUtils.isEmpty(strM2875a) ? 0L : Long.parseLong(strM2875a);
        }
        return System.currentTimeMillis() - this.f2263b >= ((long) this.f2262a);
    }
}
