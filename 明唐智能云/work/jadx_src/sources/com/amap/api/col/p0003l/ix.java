package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;

/* JADX INFO: compiled from: MobileUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class ix extends ja {
    private Context b;
    private boolean d;
    private int e;
    private int f;
    private String a = "iKey";
    private int g = 0;

    public ix(Context context, boolean z, int i, int i2, String str) {
        a(context, z, i, i2, str, 0);
    }

    public ix(Context context, boolean z, int i, int i2, String str, int i3) {
        a(context, z, i, i2, str, i3);
    }

    private void a(Context context, boolean z, int i, int i2, String str, int i3) {
        this.b = context;
        this.d = z;
        this.e = i;
        this.f = i2;
        this.a = str;
        this.g = i3;
    }

    @Override // com.amap.api.col.p0003l.ja
    protected final boolean c() {
        if (fm.j(this.b) == 1) {
            return true;
        }
        if (!this.d) {
            return false;
        }
        String strA = gw.a(this.b, this.a);
        if (TextUtils.isEmpty(strA)) {
            return true;
        }
        String[] strArrSplit = strA.split("\\|");
        if (strArrSplit != null && strArrSplit.length >= 2) {
            return !fv.a(System.currentTimeMillis(), "yyyyMMdd").equals(strArrSplit[0]) || Integer.parseInt(strArrSplit[1]) < this.f;
        }
        gw.b(this.b, this.a);
        return true;
    }

    @Override // com.amap.api.col.p0003l.ja
    public final int a() {
        int i;
        int i2 = Integer.MAX_VALUE;
        if ((fm.j(this.b) != 1 && (i = this.e) > 0) || ((i = this.g) > 0 && i < Integer.MAX_VALUE)) {
            i2 = i;
        }
        return this.c != null ? Math.max(i2, this.c.a()) : i2;
    }

    @Override // com.amap.api.col.p0003l.ja
    public final void a_(int i) {
        if (fm.j(this.b) == 1) {
            return;
        }
        String strA = fv.a(System.currentTimeMillis(), "yyyyMMdd");
        String strA2 = gw.a(this.b, this.a);
        if (!TextUtils.isEmpty(strA2)) {
            String[] strArrSplit = strA2.split("\\|");
            if (strArrSplit == null || strArrSplit.length < 2) {
                gw.b(this.b, this.a);
            } else if (strA.equals(strArrSplit[0])) {
                i += Integer.parseInt(strArrSplit[1]);
            }
        }
        gw.a(this.b, this.a, strA + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + i);
    }
}
