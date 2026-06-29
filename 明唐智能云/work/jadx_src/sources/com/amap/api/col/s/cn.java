package com.amap.api.col.s;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDManager.java */
/* JADX INFO: loaded from: classes.dex */
public class cn {
    private static cn a = null;
    private static boolean b = false;
    private static boolean c = false;
    private Context d;

    private cn(Context context) {
        this.d = context;
    }

    public static cn a(Context context) {
        if (a == null) {
            synchronized (cn.class) {
                if (a == null) {
                    a = new cn(context);
                }
            }
        }
        return a;
    }

    public final String a() {
        String strC = "";
        try {
            if (ck.d) {
                strC = cj.c(this.d);
                long jD = cj.d(this.d);
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                if (TextUtils.isEmpty(strC)) {
                    ex.a().b(new ey() { // from class: com.amap.api.col.s.cn.1
                        @Override // com.amap.api.col.s.ey
                        public final void a() {
                            cn.this.b();
                        }
                    });
                } else if (jElapsedRealtime - jD > ck.b) {
                    ex.a().b(new ey() { // from class: com.amap.api.col.s.cn.2
                        @Override // com.amap.api.col.s.ey
                        public final void a() {
                            cn.this.c();
                        }
                    });
                }
            }
        } catch (Throwable unused) {
        }
        return strC;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        try {
            if (!b) {
                b = true;
                cl clVar = new cl(this.d);
                new dt();
                ea eaVarA = dt.a(clVar);
                if (eaVarA != null) {
                    JSONObject jSONObject = new JSONObject(ci.a(cm.a(eaVarA.a, ci.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                    if (jSONObject.optBoolean("suc")) {
                        cj.f(this.d, clVar.a);
                        cj.g(this.d, clVar.b);
                        cj.h(this.d, clVar.c);
                        cj.i(this.d, clVar.d);
                        cj.j(this.d, clVar.e);
                        cj.k(this.d, clVar.f);
                        cj.l(this.d, clVar.g);
                        cj.b(this.d, clVar.i);
                        cj.m(this.d, clVar.h);
                        cj.a(this.d, SystemClock.elapsedRealtime());
                        String strOptString = jSONObject.optString("aaid", "");
                        String strOptString2 = jSONObject.optString("resetToken", "");
                        String strOptString3 = jSONObject.optString("uabc", "");
                        if (!TextUtils.isEmpty(strOptString)) {
                            cj.c(this.d, strOptString);
                        }
                        if (!TextUtils.isEmpty(strOptString2)) {
                            cj.e(this.d, strOptString2);
                        }
                        if (!TextUtils.isEmpty(strOptString3)) {
                            cj.d(this.d, strOptString3);
                        }
                    }
                }
                b = false;
                return;
            }
            b = false;
        } catch (Throwable unused) {
            b = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        try {
            if (!c) {
                c = true;
                co coVar = new co(this.d);
                new dt();
                ea eaVarA = dt.a(coVar);
                if (eaVarA != null) {
                    JSONObject jSONObject = new JSONObject(ci.a(cm.a(eaVarA.a, ci.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                    if (jSONObject.optBoolean("suc")) {
                        cj.f(this.d, coVar.a);
                        cj.g(this.d, coVar.b);
                        cj.h(this.d, coVar.c);
                        cj.i(this.d, coVar.d);
                        cj.j(this.d, coVar.e);
                        cj.k(this.d, coVar.f);
                        cj.l(this.d, coVar.g);
                        cj.b(this.d, coVar.i);
                        cj.m(this.d, coVar.h);
                        cj.a(this.d, SystemClock.elapsedRealtime());
                        String strOptString = jSONObject.optString("aaid", "");
                        String strOptString2 = jSONObject.optString("resetToken", "");
                        String strOptString3 = jSONObject.optString("uabc", "");
                        if (!TextUtils.isEmpty(strOptString)) {
                            cj.c(this.d, strOptString);
                        }
                        if (!TextUtils.isEmpty(strOptString2)) {
                            cj.e(this.d, strOptString2);
                        }
                        if (!TextUtils.isEmpty(strOptString3)) {
                            cj.d(this.d, strOptString3);
                        }
                    }
                }
                c = false;
                return;
            }
            c = false;
        } catch (Throwable unused) {
            c = false;
        }
    }
}
