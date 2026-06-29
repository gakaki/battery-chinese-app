package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: compiled from: TimeUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class et extends eu {
    protected int a;
    protected long b;
    private String d;
    private Context e;

    public et(Context context, int i, String str, eu euVar) {
        super(euVar);
        this.a = i;
        this.d = str;
        this.e = context;
    }

    @Override // com.amap.api.col.s.eu
    protected final boolean a() {
        if (this.b == 0) {
            String strA = dd.a(this.e, this.d);
            this.b = TextUtils.isEmpty(strA) ? 0L : Long.parseLong(strA);
        }
        return System.currentTimeMillis() - this.b >= ((long) this.a);
    }

    @Override // com.amap.api.col.s.eu
    public final void a(boolean z) {
        super.a(z);
        if (z) {
            String str = this.d;
            long jCurrentTimeMillis = System.currentTimeMillis();
            this.b = jCurrentTimeMillis;
            dd.a(this.e, str, String.valueOf(jCurrentTimeMillis));
        }
    }
}
