package com.xiaomi.push;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextUtils;
import com.xiaomi.mipush.sdk.Constants;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class m {
    private static volatile int a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static Map<String, q> f1279a = null;
    private static int b = -1;

    public static int a() {
        if (a == 0) {
            try {
                int i = 1;
                if (!((TextUtils.isEmpty(m765a("ro.miui.ui.version.code")) && TextUtils.isEmpty(m765a("ro.miui.ui.version.name"))) ? false : true)) {
                    i = 2;
                }
                a = i;
            } catch (Throwable th) {
                com.xiaomi.channel.commonutils.logger.b.a("get isMIUI failed", th);
                a = 0;
            }
            com.xiaomi.channel.commonutils.logger.b.b("isMIUI's value is: " + a);
        }
        return a;
    }

    public static int a(Context context) {
        String strM765a = m765a("ro.miui.ui.version.code");
        if (TextUtils.isEmpty(strM765a) || !TextUtils.isDigitsOnly(strM765a)) {
            return 0;
        }
        return Integer.parseInt(strM765a);
    }

    public static q a(String str) {
        q qVarB = b(str);
        return qVarB == null ? q.Global : qVarB;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static String m764a() {
        int iA = v.a();
        return (!m767a() || iA <= 0) ? "" : iA < 2 ? "alpha" : iA < 3 ? "development" : "stable";
    }

    public static String a(Intent intent) {
        if (intent == null) {
            return null;
        }
        return intent.toString() + " " + a(intent.getExtras());
    }

    public static String a(Bundle bundle) {
        String strA;
        StringBuilder sb = new StringBuilder("Bundle[");
        if (bundle == null) {
            sb.append("null");
        } else {
            boolean z = true;
            for (String str : bundle.keySet()) {
                if (!z) {
                    sb.append(", ");
                }
                sb.append(str);
                sb.append('=');
                Object obj = bundle.get(str);
                if (obj instanceof int[]) {
                    strA = Arrays.toString((int[]) obj);
                } else if (obj instanceof byte[]) {
                    strA = Arrays.toString((byte[]) obj);
                } else if (obj instanceof boolean[]) {
                    strA = Arrays.toString((boolean[]) obj);
                } else if (obj instanceof short[]) {
                    strA = Arrays.toString((short[]) obj);
                } else if (obj instanceof long[]) {
                    strA = Arrays.toString((long[]) obj);
                } else if (obj instanceof float[]) {
                    strA = Arrays.toString((float[]) obj);
                } else if (obj instanceof double[]) {
                    strA = Arrays.toString((double[]) obj);
                } else if (obj instanceof String[]) {
                    strA = Arrays.toString((String[]) obj);
                } else if (obj instanceof CharSequence[]) {
                    strA = Arrays.toString((CharSequence[]) obj);
                } else if (obj instanceof Parcelable[]) {
                    strA = Arrays.toString((Parcelable[]) obj);
                } else if (obj instanceof Bundle) {
                    strA = a((Bundle) obj);
                } else {
                    sb.append(obj);
                    z = false;
                }
                sb.append(strA);
                z = false;
            }
        }
        sb.append("]");
        return sb.toString();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static String m765a(String str) {
        try {
            try {
                return (String) bk.a("android.os.SystemProperties", "get", str, "");
            } catch (Exception e) {
                com.xiaomi.channel.commonutils.logger.b.d("fail to get property. " + e);
                return null;
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static void m766a() {
        if (f1279a != null) {
            return;
        }
        HashMap map = new HashMap();
        f1279a = map;
        map.put("CN", q.China);
        f1279a.put("FI", q.Europe);
        f1279a.put("SE", q.Europe);
        f1279a.put("NO", q.Europe);
        f1279a.put("FO", q.Europe);
        f1279a.put("EE", q.Europe);
        f1279a.put("LV", q.Europe);
        f1279a.put("LT", q.Europe);
        f1279a.put("BY", q.Europe);
        f1279a.put("MD", q.Europe);
        f1279a.put("UA", q.Europe);
        f1279a.put("PL", q.Europe);
        f1279a.put("CZ", q.Europe);
        f1279a.put("SK", q.Europe);
        f1279a.put("HU", q.Europe);
        f1279a.put("DE", q.Europe);
        f1279a.put("AT", q.Europe);
        f1279a.put("CH", q.Europe);
        f1279a.put("LI", q.Europe);
        f1279a.put("GB", q.Europe);
        f1279a.put("IE", q.Europe);
        f1279a.put("NL", q.Europe);
        f1279a.put("BE", q.Europe);
        f1279a.put("LU", q.Europe);
        f1279a.put("FR", q.Europe);
        f1279a.put("RO", q.Europe);
        f1279a.put("BG", q.Europe);
        f1279a.put("RS", q.Europe);
        f1279a.put("MK", q.Europe);
        f1279a.put("AL", q.Europe);
        f1279a.put("GR", q.Europe);
        f1279a.put("SI", q.Europe);
        f1279a.put("HR", q.Europe);
        f1279a.put("IT", q.Europe);
        f1279a.put("SM", q.Europe);
        f1279a.put("MT", q.Europe);
        f1279a.put("ES", q.Europe);
        f1279a.put("PT", q.Europe);
        f1279a.put("AD", q.Europe);
        f1279a.put("CY", q.Europe);
        f1279a.put("DK", q.Europe);
        f1279a.put("IS", q.Europe);
        f1279a.put("UK", q.Europe);
        f1279a.put("EL", q.Europe);
        f1279a.put("RU", q.Russia);
        f1279a.put("IN", q.India);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m767a() {
        return a() == 1;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m768a(Context context) {
        return context != null && m769a(context.getPackageName());
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m769a(String str) {
        return "com.xiaomi.xmsf".equals(str);
    }

    public static int b(Context context) {
        try {
            return context.getPackageManager().getPackageInfo("com.xiaomi.xmsf", 0).versionCode;
        } catch (Exception unused) {
            return 0;
        }
    }

    private static q b(String str) {
        m766a();
        return f1279a.get(str.toUpperCase());
    }

    public static String b() {
        String strA = u.a("ro.miui.region", "");
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("persist.sys.oppo.region", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("ro.oppo.regionmark", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("ro.vendor.oplus.regionmark", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("ro.hw.country", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("ro.csc.countryiso_code", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = m770b(u.a("ro.product.country.region", ""));
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("gsm.vivo.countrycode", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("persist.sys.oem.region", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("ro.product.locale.region", "");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = u.a("persist.sys.country", "");
        }
        if (!TextUtils.isEmpty(strA)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("get region from system, region = " + strA);
        }
        if (!TextUtils.isEmpty(strA)) {
            return strA;
        }
        String country = Locale.getDefault().getCountry();
        com.xiaomi.channel.commonutils.logger.b.m235a("locale.default.country = " + country);
        return country;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    private static String m770b(String str) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        String[] strArrSplit = str.split(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
        return strArrSplit.length > 0 ? strArrSplit[0] : str;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public static boolean m771b() {
        return a() == 2;
    }

    public static String c() {
        return m765a("ro.miui.ui.version.name");
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public static boolean m772c() {
        if (b < 0) {
            b = !m774e() ? 1 : 0;
        }
        return b > 0;
    }

    public static String d() {
        return m765a("ro.build.characteristics");
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public static boolean m773d() {
        return !q.China.name().equalsIgnoreCase(a(b()).name());
    }

    public static String e() {
        return m765a("ro.product.manufacturer");
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    public static boolean m774e() {
        String strA = "";
        try {
            strA = u.a("ro.miui.ui.version.code", "");
        } catch (Exception unused) {
        }
        return !TextUtils.isEmpty(strA);
    }
}
