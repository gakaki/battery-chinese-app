package com.alipay.sdk.m.o;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.widget.TextView;
import com.alipay.sdk.app.OpenAuthTask;
import com.alipay.sdk.m.y.f;
import com.alipay.sdk.m.y.j;
import com.alipay.sdk.m.y.o;
import com.taobao.weex.el.parse.Operators;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public class c {
    public static final String d = "virtualImeiAndImsi";
    public static final String e = "virtual_imei";
    public static final String f = "virtual_imsi";
    public static volatile c g;
    public String a;
    public String b = "sdk-and-lite";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f314c;

    public c() {
        String strA = com.alipay.sdk.m.l.a.a();
        if (com.alipay.sdk.m.l.a.b()) {
            return;
        }
        this.b += '_' + strA;
    }

    public static synchronized c a() {
        if (g == null) {
            g = new c();
        }
        return g;
    }

    public static String b() {
        return Long.toHexString(System.currentTimeMillis()) + (new Random().nextInt(OpenAuthTask.OK) + 1000);
    }

    public static String d() {
        return "-1;-1";
    }

    public static String e() {
        return "1";
    }

    public static String f() {
        Context contextB = com.alipay.sdk.m.w.b.c().b();
        SharedPreferences sharedPreferences = contextB.getSharedPreferences(d, 0);
        String string = sharedPreferences.getString(e, null);
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        String strB = TextUtils.isEmpty(com.alipay.sdk.m.x.a.a(contextB).f()) ? b() : com.alipay.sdk.m.y.c.b(contextB).b();
        sharedPreferences.edit().putString(e, strB).apply();
        return strB;
    }

    public static String g() {
        String strC;
        Context contextB = com.alipay.sdk.m.w.b.c().b();
        SharedPreferences sharedPreferences = contextB.getSharedPreferences(d, 0);
        String string = sharedPreferences.getString(f, null);
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        if (TextUtils.isEmpty(com.alipay.sdk.m.x.a.a(contextB).f())) {
            String strD = com.alipay.sdk.m.w.b.c().d();
            strC = (TextUtils.isEmpty(strD) || strD.length() < 18) ? b() : strD.substring(3, 18);
        } else {
            strC = com.alipay.sdk.m.y.c.b(contextB).c();
        }
        sharedPreferences.edit().putString(f, strC).apply();
        return strC;
    }

    public static String h() {
        return "00";
    }

    public static String i() {
        return "-1";
    }

    public String c() {
        return this.f314c;
    }

    public static synchronized void a(String str) {
        f.b(com.alipay.sdk.m.n.a.B, "setRsaPublicKey");
        if (TextUtils.isEmpty(str)) {
            return;
        }
        PreferenceManager.getDefaultSharedPreferences(com.alipay.sdk.m.w.b.c().b()).edit().putString(com.alipay.sdk.m.n.b.i, str).apply();
        com.alipay.sdk.m.n.a.g = str;
    }

    public static String b(Context context) {
        if (context != null) {
            try {
                StringBuilder sb = new StringBuilder(Operators.BRACKET_START_STR);
                String packageName = context.getPackageName();
                PackageInfo packageInfo = context.getPackageManager().getPackageInfo(packageName, 0);
                sb.append(packageName);
                sb.append(j.b);
                sb.append(packageInfo.versionCode);
                sb.append(Operators.BRACKET_END_STR);
                return sb.toString();
            } catch (Exception unused) {
                return "";
            }
        }
        return "";
    }

    public static String a(Context context) {
        return Float.toString(new TextView(context).getTextSize());
    }

    public String a(com.alipay.sdk.m.w.a aVar, com.alipay.sdk.m.x.a aVar2, boolean z) {
        Context contextB = com.alipay.sdk.m.w.b.c().b();
        com.alipay.sdk.m.y.c cVarB = com.alipay.sdk.m.y.c.b(contextB);
        if (TextUtils.isEmpty(this.a)) {
            this.a = "Msp/15.8.38 (" + o.f() + j.b + o.e() + j.b + o.c(contextB) + j.b + o.e(contextB) + j.b + o.f(contextB) + j.b + a(contextB);
        }
        String strB = com.alipay.sdk.m.y.c.d(contextB).b();
        String strB2 = o.b(contextB);
        String strE = e();
        String strC = cVarB.c();
        String strB3 = cVarB.b();
        String strG = g();
        String strF = f();
        if (aVar2 != null) {
            this.f314c = aVar2.e();
        }
        String strReplace = Build.MANUFACTURER.replace(j.b, Operators.SPACE_STR);
        String strReplace2 = Build.MODEL.replace(j.b, Operators.SPACE_STR);
        boolean zE = com.alipay.sdk.m.w.b.e();
        String strD = cVarB.d();
        String strI = i();
        String strH = h();
        StringBuilder sb = new StringBuilder();
        sb.append(this.a);
        sb.append(j.b);
        sb.append(strB);
        sb.append(j.b);
        sb.append(strB2);
        sb.append(j.b);
        sb.append(strE);
        sb.append(j.b);
        sb.append(strC);
        sb.append(j.b);
        sb.append(strB3);
        sb.append(j.b);
        sb.append(this.f314c);
        sb.append(j.b);
        sb.append(strReplace);
        sb.append(j.b);
        sb.append(strReplace2);
        sb.append(j.b);
        sb.append(zE);
        sb.append(j.b);
        sb.append(strD);
        sb.append(j.b);
        sb.append(d());
        sb.append(j.b);
        sb.append(this.b);
        sb.append(j.b);
        sb.append(strG);
        sb.append(j.b);
        sb.append(strF);
        sb.append(j.b);
        sb.append(strI);
        sb.append(j.b);
        sb.append(strH);
        if (aVar2 != null) {
            String strA = com.alipay.sdk.m.a0.b.a(aVar, contextB, com.alipay.sdk.m.x.a.a(contextB).f(), com.alipay.sdk.m.a0.b.c(aVar, contextB));
            if (!TextUtils.isEmpty(strA)) {
                sb.append(";;;");
                sb.append(strA);
            }
        }
        sb.append(Operators.BRACKET_END_STR);
        return sb.toString();
    }
}
