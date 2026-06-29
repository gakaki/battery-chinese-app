package com.g.gysdk.a;

import android.content.Context;
import android.text.TextUtils;
import com.g.gysdk.GyErrorCode;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.http.Interceptor;
import com.getui.gtc.base.http.crypt.PtRASCryptoInterceptor;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class d {
    public static int a = 0;
    public static Context b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f438c = "GY-3.2.0.0";
    public static String d = "android";
    public static String e = "";
    public static String f = "";
    public static String g = "";
    public static String h = "";
    public static boolean i = true;
    public static boolean j = true;
    public static ak k = null;
    public static int l = 0;
    public static int m = 0;
    public static int n = 0;
    private static String o = "MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB";
    private static String p = "69d747c4b9f641baf4004be4297e9f3b";
    private static String q = "";
    private static String r = "";

    public enum a {
        DEBUG_UI,
        NOT_TOKEN_UPLOAD
    }

    public static GyErrorCode a(Context context) {
        String str;
        if (b == null) {
            b = context.getApplicationContext();
        }
        if (b == null) {
            throw new IllegalStateException("context null in init");
        }
        String strA = av.a("GY_APP_ID", "");
        e = strA;
        if (TextUtils.isEmpty(strA)) {
            e = av.a("GETUI_APPID", "");
        }
        if (TextUtils.isEmpty(e)) {
            ao.c("GY_APP_ID and GETUI_APPID are all empty");
            return GyErrorCode.APPID_EMPTY;
        }
        if (TextUtils.isEmpty(f)) {
            f = av.a("GT_INSTALL_CHANNEL", "");
        }
        o = av.a("GY_PK", o);
        p = av.a("GY_KI", p);
        q = av.a("GY_AS_CRYPT", "");
        r = av.a("GY_BS_CRYPT", "");
        i = !"none".equalsIgnoreCase(av.a("GY_AUTO_PRE", ""));
        try {
            boolean zExists = b.getDatabasePath("new-gy3.db").exists();
            j = zExists;
            if (zExists) {
                String strA2 = h.a().a(1);
                if (TextUtils.isEmpty(strA2)) {
                    str = "gtcid not found from db";
                } else {
                    String string = new JSONObject(strA2).getString("c");
                    g = string;
                    h = string;
                    str = "gtcid from db:" + h;
                }
            } else {
                str = "db file not exist";
            }
            ap.a(str);
        } catch (Throwable th) {
            ap.e(th);
        }
        return GyErrorCode.SUCCESS;
    }

    public static Interceptor a(boolean z) {
        String str = z ? q : r;
        if ("none".equalsIgnoreCase(str)) {
            return null;
        }
        return "default".equalsIgnoreCase(str) ? new PtRASCryptoInterceptor("69d747c4b9f641baf4004be4297e9f3b", "MHwwDQYJKoZIhvcNAQEBBQADawAwaAJhAJp1rROuvBF7sBSnvLaesj2iFhMcY8aXyLvpnNLKs2wjL3JmEnyr++SlVa35liUlzi83tnAFkn3A9GB7pHBNzawyUkBh8WUhq5bnFIkk2RaDa6+5MpG84DEv52p7RR+aWwIDAQAB") : new PtRASCryptoInterceptor(p, o);
    }

    public static String a() {
        return "initApi_" + l + "-loginApi_" + m + "-uiApi_" + n;
    }

    public static void a(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        f = str;
    }

    public static boolean a(a aVar) {
        return ((a >> aVar.ordinal()) & 1) != 0;
    }

    public static ak b() {
        if (k == null) {
            k = new ak(b);
        }
        return k;
    }

    public static Context c() {
        Context context = b;
        return context != null ? context : GtcProvider.context();
    }
}
