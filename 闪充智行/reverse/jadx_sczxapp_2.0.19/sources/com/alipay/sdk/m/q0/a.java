package com.alipay.sdk.m.q0;

import android.content.Context;
import android.content.SharedPreferences;
import com.alipay.sdk.m.p0.f;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public String a;
    public SharedPreferences b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SharedPreferences.Editor f321c = null;
    public Context d;
    public boolean e;

    public a(Context context, String str, String str2, boolean z, boolean z2) {
        this.b = null;
        this.e = z2;
        this.a = str2;
        this.d = context;
        if (context != null) {
            this.b = context.getSharedPreferences(str2, 0);
        }
    }

    public final void a() {
        SharedPreferences sharedPreferences;
        if (this.f321c != null || (sharedPreferences = this.b) == null) {
            return;
        }
        this.f321c = sharedPreferences.edit();
    }

    public void b(String str) {
        if (f.b(str) || str.equals("t")) {
            return;
        }
        a();
        SharedPreferences.Editor editor = this.f321c;
        if (editor != null) {
            editor.remove(str);
        }
    }

    public void a(String str, String str2) {
        if (f.b(str) || str.equals("t")) {
            return;
        }
        a();
        SharedPreferences.Editor editor = this.f321c;
        if (editor != null) {
            editor.putString(str, str2);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0020  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean b() {
        /*
            r5 = this;
            long r0 = java.lang.System.currentTimeMillis()
            android.content.SharedPreferences$Editor r2 = r5.f321c
            r3 = 0
            if (r2 == 0) goto L20
            boolean r4 = r5.e
            if (r4 != 0) goto L16
            android.content.SharedPreferences r4 = r5.b
            if (r4 == 0) goto L16
            java.lang.String r4 = "t"
            r2.putLong(r4, r0)
        L16:
            android.content.SharedPreferences$Editor r0 = r5.f321c
            boolean r0 = r0.commit()
            if (r0 != 0) goto L20
            r0 = 0
            goto L21
        L20:
            r0 = 1
        L21:
            android.content.SharedPreferences r1 = r5.b
            if (r1 == 0) goto L31
            android.content.Context r1 = r5.d
            if (r1 == 0) goto L31
            java.lang.String r2 = r5.a
            android.content.SharedPreferences r1 = r1.getSharedPreferences(r2, r3)
            r5.b = r1
        L31:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.m.q0.a.b():boolean");
    }

    public String a(String str) {
        SharedPreferences sharedPreferences = this.b;
        if (sharedPreferences != null) {
            String string = sharedPreferences.getString(str, "");
            if (!f.b(string)) {
                return string;
            }
        }
        return "";
    }
}
