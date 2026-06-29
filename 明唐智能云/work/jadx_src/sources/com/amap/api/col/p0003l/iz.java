package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: compiled from: TimeUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class iz extends ja {
    protected int a;
    protected long b;
    private String d;
    private Context e;

    public iz(Context context, int i, String str, ja jaVar) {
        super(jaVar);
        this.a = i;
        this.d = str;
        this.e = context;
    }

    @Override // com.amap.api.col.p0003l.ja
    protected final boolean c() {
        if (this.b == 0) {
            String strA = gw.a(this.e, this.d);
            this.b = TextUtils.isEmpty(strA) ? 0L : Long.parseLong(strA);
        }
        return System.currentTimeMillis() - this.b >= ((long) this.a);
    }

    @Override // com.amap.api.col.p0003l.ja
    public final void a_(boolean z) {
        super.a_(z);
        if (z) {
            String str = this.d;
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.b = jCurrentTimeMillis;
            gw.a(this.e, str, String.valueOf(jCurrentTimeMillis));
        }
    }
}
