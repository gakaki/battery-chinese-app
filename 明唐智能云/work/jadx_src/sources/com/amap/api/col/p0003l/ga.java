package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import org.json.JSONObject;

/* JADX INFO: compiled from: AAIDManager.java */
/* JADX INFO: loaded from: classes.dex */
public class ga {
    private static ga a = null;
    private static boolean b = false;
    private static boolean c = false;
    private Context d;

    private ga(Context context) {
        this.d = context;
    }

    public static ga a(Context context) {
        if (a == null) {
            synchronized (ga.class) {
                if (a == null) {
                    a = new ga(context);
                }
            }
        }
        return a;
    }

    public final String a() {
        String strC = "";
        try {
            if (fx.d) {
                strC = fw.c(this.d);
                long jD = fw.d(this.d);
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                if (TextUtils.isEmpty(strC)) {
                    jd.a().a(new je() { // from class: com.amap.api.col.3l.ga.1
                        @Override // com.amap.api.col.p0003l.je
                        public final void runTask() {
                            ga.this.b();
                        }
                    });
                } else if (jElapsedRealtime - jD > fx.b) {
                    jd.a().a(new je() { // from class: com.amap.api.col.3l.ga.2
                        @Override // com.amap.api.col.p0003l.je
                        public final void runTask() {
                            ga.this.c();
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
                fy fyVar = new fy(this.d);
                new hw();
                ie ieVarA = hw.a(fyVar);
                if (ieVarA != null) {
                    JSONObject jSONObject = new JSONObject(fv.a(fz.a(ieVarA.a, fv.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                    if (jSONObject.optBoolean("suc")) {
                        fw.f(this.d, fyVar.a);
                        fw.g(this.d, fyVar.b);
                        fw.h(this.d, fyVar.c);
                        fw.i(this.d, fyVar.d);
                        fw.j(this.d, fyVar.e);
                        fw.k(this.d, fyVar.f);
                        fw.l(this.d, fyVar.g);
                        fw.b(this.d, fyVar.i);
                        fw.m(this.d, fyVar.h);
                        fw.a(this.d, SystemClock.elapsedRealtime());
                        String strOptString = jSONObject.optString("aaid", "");
                        String strOptString2 = jSONObject.optString("resetToken", "");
                        String strOptString3 = jSONObject.optString("uabc", "");
                        if (!TextUtils.isEmpty(strOptString)) {
                            fw.c(this.d, strOptString);
                        }
                        if (!TextUtils.isEmpty(strOptString2)) {
                            fw.e(this.d, strOptString2);
                        }
                        if (!TextUtils.isEmpty(strOptString3)) {
                            fw.d(this.d, strOptString3);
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
                gb gbVar = new gb(this.d);
                new hw();
                ie ieVarA = hw.a(gbVar);
                if (ieVarA != null) {
                    JSONObject jSONObject = new JSONObject(fv.a(fz.a(ieVarA.a, fv.c("YWDR1a2R2WEd0M3RXdHRocg==").getBytes())));
                    if (jSONObject.optBoolean("suc")) {
                        fw.f(this.d, gbVar.a);
                        fw.g(this.d, gbVar.b);
                        fw.h(this.d, gbVar.c);
                        fw.i(this.d, gbVar.d);
                        fw.j(this.d, gbVar.e);
                        fw.k(this.d, gbVar.f);
                        fw.l(this.d, gbVar.g);
                        fw.b(this.d, gbVar.i);
                        fw.m(this.d, gbVar.h);
                        fw.a(this.d, SystemClock.elapsedRealtime());
                        String strOptString = jSONObject.optString("aaid", "");
                        String strOptString2 = jSONObject.optString("resetToken", "");
                        String strOptString3 = jSONObject.optString("uabc", "");
                        if (!TextUtils.isEmpty(strOptString)) {
                            fw.c(this.d, strOptString);
                        }
                        if (!TextUtils.isEmpty(strOptString2)) {
                            fw.e(this.d, strOptString2);
                        }
                        if (!TextUtils.isEmpty(strOptString3)) {
                            fw.d(this.d, strOptString3);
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
