package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0728it;
import com.amap.api.col.p1093sl.C0764kb;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ka */
/* JADX INFO: compiled from: MsgProcessorDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0763ka {

    /* JADX INFO: renamed from: a */
    private Context f1960a;

    /* JADX INFO: renamed from: b */
    private C0728it f1961b;

    /* JADX INFO: renamed from: c */
    private boolean f1962c = true;

    /* JADX INFO: renamed from: d */
    private String f1963d = "40C27E38DCAD404B5465362914090908";

    /* JADX INFO: renamed from: e */
    private C0766kd f1964e = new C0766kd("40C27E38DCAD404B5465362914090908");

    /* JADX INFO: renamed from: a */
    public final void m2945a(Context context, boolean z, String str, String str2, String str3, String[] strArr) {
        try {
            C0728it c0728itM2650a = new C0728it.a(str, str2, str).m2649a(strArr).m2647a(str3).m2650a();
            if (context != null) {
                Context applicationContext = context.getApplicationContext();
                this.f1960a = applicationContext;
                this.f1961b = c0728itM2650a;
                this.f1962c = z;
                this.f1964e.m2953a(applicationContext, c0728itM2650a);
            }
        } catch (C0715ig unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m2946a(String str, String str2) {
        List<C0728it> listM2952a = this.f1964e.m2952a(this.f1960a);
        C0764kb c0764kb = C0764kb.a.f1965a;
        C0764kb.m2948a(this.f1960a, str, str2, listM2952a, this.f1962c, this.f1961b);
    }
}
