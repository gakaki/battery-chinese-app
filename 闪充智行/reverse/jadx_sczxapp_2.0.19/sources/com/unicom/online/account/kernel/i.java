package com.unicom.online.account.kernel;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.common.WXModule;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class i {
    private static volatile i b;
    public Context a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ExecutorService f564c = Executors.newSingleThreadExecutor();

    private i() {
    }

    public static i a() {
        if (b == null) {
            synchronized (i.class) {
                if (b == null) {
                    b = new i();
                }
            }
        }
        return b;
    }

    public static String a(Context context, String str, String str2) {
        return j.a(context, str, str2);
    }

    private static void a(int i, h hVar, String str) {
        ag.d("type:" + i + "\nmsg:" + str);
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(WXModule.RESULT_CODE, 1);
            jSONObject.put("resultMsg", str);
            jSONObject.put("resultData", "");
            jSONObject.put("seq", "");
            if (hVar != null) {
                hVar.onResult(jSONObject.toString());
            }
        } catch (Exception unused) {
            ag.b();
        }
    }

    public static void a(boolean z) {
        ag.a(z);
    }

    public static boolean a(Context context) {
        return k.a(context) && k.c(context);
    }

    public static boolean a(Context context, String str, String str2, String str3) {
        return j.a(context, str, str2, str3);
    }

    public static String b() {
        return aa.c();
    }

    public static void b(Context context) {
        k.b(context);
    }

    public static boolean b(String str) {
        if (str.equalsIgnoreCase(ah.f) || str.equalsIgnoreCase(ah.g) || str.equalsIgnoreCase(ah.e) || str.equalsIgnoreCase(ah.h)) {
            aa.g = str;
            return true;
        }
        aa.g = ah.e;
        return false;
    }

    public static String c() {
        String strA = ab.a();
        ag.b(strA);
        ah.h(Build.BRAND);
        return strA;
    }

    public static void c(Context context) {
        k.d(context);
    }

    public static String d() {
        return af.b();
    }

    public static boolean d(Context context) {
        int iB = ai.b(context);
        return iB == 0 || iB == 1;
    }

    public static void e() {
        af.a();
    }

    public static void e(Context context) {
        j.a(context);
    }

    public static boolean f() {
        return aa.a();
    }

    public static String g() {
        String str = aa.g;
        if (((str == null || str.length() == 0 || str.trim().length() == 0 || "null".equals(str)) ? Boolean.TRUE : Boolean.FALSE).booleanValue()) {
            aa.g = ah.e;
        }
        return aa.g;
    }

    public static String h() {
        return ah.i;
    }

    public static void i() {
        y.a = false;
        y.b = false;
    }

    public static void j() {
        ac.a().b();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x00d7, code lost:
    
        if (r1.equals("sha256") != false) goto L64;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String a(java.lang.String r7) {
        /*
            Method dump skipped, instruction units count: 362
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unicom.online.account.kernel.i.a(java.lang.String):java.lang.String");
    }

    public final boolean a(String str, int i, int i2, h hVar) {
        if (this.a == null || TextUtils.isEmpty(ah.b()) || TextUtils.isEmpty(ah.c())) {
            a(i2, hVar, "sdk未初始化");
            return false;
        }
        ai.b();
        ai.e(str);
        ai.c();
        ah.c(i);
        return true;
    }
}
