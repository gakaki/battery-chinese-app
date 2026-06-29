package com.amap.api.col.p0003l;

import android.content.Context;
import com.amap.api.col.p0003l.fu;
import com.amap.api.col.p0003l.hc;
import java.util.List;

/* JADX INFO: compiled from: MsgProcessorDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public final class hb {
    private Context a;
    private fu b;
    private boolean c = true;
    private String d = "40C27E38DCAD404B5465362914090908";
    private he e = new he("40C27E38DCAD404B5465362914090908");

    public final void a(Context context, boolean z, String str, String str2, String str3, String[] strArr) {
        try {
            fu fuVarA = new fu.a(str, str2, str).a(strArr).a(str3).a();
            if (context != null) {
                Context applicationContext = context.getApplicationContext();
                this.a = applicationContext;
                this.b = fuVarA;
                this.c = z;
                this.e.a(applicationContext, fuVarA);
            }
        } catch (fi unused) {
        }
    }

    public final void a(String str, String str2) {
        List<fu> listA = this.e.a(this.a);
        hc hcVar = hc.a.a;
        hc.a(this.a, str, str2, listA, this.c, this.b);
    }
}
