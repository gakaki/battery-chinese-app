package com.amap.api.col.s;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;

/* JADX INFO: compiled from: MobileUpdateStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class er extends eu {
    private Context b;
    private boolean d;
    private int e;
    private int f;
    private String a = "iKey";
    private int g = 0;

    public er(Context context, boolean z, int i, int i2, String str, int i3) {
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

    @Override // com.amap.api.col.s.eu
    protected final boolean a() {
        if (ca.i(this.b) == 1) {
            return true;
        }
        if (!this.d) {
            return false;
        }
        String strA = dd.a(this.b, this.a);
        if (TextUtils.isEmpty(strA)) {
            return true;
        }
        String[] strArrSplit = strA.split("\\|");
        if (strArrSplit != null && strArrSplit.length >= 2) {
            return !ci.a(System.currentTimeMillis(), "yyyyMMdd").equals(strArrSplit[0]) || Integer.parseInt(strArrSplit[1]) < this.f;
        }
        dd.b(this.b, this.a);
        return true;
    }

    @Override // com.amap.api.col.s.eu
    public final int b() {
        int i;
        int i2 = Integer.MAX_VALUE;
        if ((ca.i(this.b) != 1 && (i = this.e) > 0) || ((i = this.g) > 0 && i < Integer.MAX_VALUE)) {
            i2 = i;
        }
        return this.c != null ? Math.max(i2, this.c.b()) : i2;
    }

    @Override // com.amap.api.col.s.eu
    public final void a(int i) {
        if (ca.i(this.b) == 1) {
            return;
        }
        String strA = ci.a(System.currentTimeMillis(), "yyyyMMdd");
        String strA2 = dd.a(this.b, this.a);
        if (!TextUtils.isEmpty(strA2)) {
            String[] strArrSplit = strA2.split("\\|");
            if (strArrSplit == null || strArrSplit.length < 2) {
                dd.b(this.b, this.a);
            } else if (strA.equals(strArrSplit[0])) {
                i += Integer.parseInt(strArrSplit[1]);
            }
        }
        dd.a(this.b, this.a, strA + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + i);
    }
}
