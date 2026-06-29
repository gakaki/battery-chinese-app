package c.t.m.g;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.util.Md5Utils;
import java.util.HashMap;
import java.util.UUID;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g5 {
    public static volatile boolean a = false;
    public static volatile String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile String f118c = "";
    public static volatile String d = "";
    public static volatile boolean e = true;
    public static boolean f = true;
    public static int g;
    public static final byte[] h = new byte[0];
    public static HashMap<String, Object> i = new HashMap<>();

    public static synchronized void a(boolean z) {
        a = z;
    }

    public static synchronized Object b(String str) {
        Object systemService;
        systemService = i.get(str);
        if (systemService == null && (systemService = x3.a().getSystemService(str)) != null) {
            i.put(str, systemService);
        }
        return systemService;
    }

    @Deprecated
    public static String b() {
        return "";
    }

    public static String c() {
        return a(x3.a());
    }

    public static String d() {
        Context contextA = x3.a();
        CharSequence charSequenceLoadLabel = contextA.getApplicationInfo().loadLabel(contextA.getPackageManager());
        return charSequenceLoadLabel == null ? "UNKNOWN" : charSequenceLoadLabel.toString();
    }

    public static String e() {
        return b(x3.a());
    }

    public static String f() {
        Context contextA = x3.a();
        try {
            return contextA.getPackageManager().getPackageInfo(contextA.getPackageName(), 16384).versionName;
        } catch (Throwable unused) {
            return "unknown";
        }
    }

    public static String g() {
        String strH = h();
        try {
            if (TextUtils.isEmpty(d)) {
                d = f5.a(f5.a(), "loc_build_model_encr", "");
                if (TextUtils.isEmpty(d)) {
                    d = x4.a(strH, Md5Utils.ALGORITHM);
                    if (d.length() > 8) {
                        d = d.substring(0, 8);
                    }
                    f5.b(f5.a(), "loc_build_model_encr", d);
                }
            }
        } catch (Exception unused) {
        }
        if (!e) {
            return "_" + d;
        }
        e = false;
        return strH + "_" + d;
    }

    public static String h() {
        r();
        if (TextUtils.isEmpty(f118c)) {
            f118c = f5.a(f5.a(), "loc_build_model", "");
            if (TextUtils.isEmpty(f118c)) {
                f118c = Build.MODEL;
                f5.b(f5.a(), "loc_build_model", f118c);
            }
        }
        return f118c;
    }

    @Deprecated
    public static String i() {
        return "";
    }

    @Deprecated
    public static String j() {
        return "";
    }

    public static String k() {
        if (b5.a(b)) {
            synchronized (h) {
                b = (String) f5.a(f5.a(), "loc_id_LocCommId", (Object) "");
                if (b5.a(b)) {
                    long jA = a();
                    b = x4.a("" + jA, Md5Utils.ALGORITHM);
                    u4.a("SystemUtil", "generate LocCommId : " + jA + "," + b);
                    f5.b(f5.a(), "loc_id_LocCommId", (Object) b);
                }
            }
        }
        return b;
    }

    @Deprecated
    public static String l() {
        return "";
    }

    public static String m() {
        return g() + "_" + ((String) f5.a(f5.a(), "loc_build_model", (Object) ""));
    }

    public static String n() {
        return b1.b();
    }

    public static String o() {
        return x3.a().getPackageName();
    }

    @Deprecated
    public static String p() {
        return "";
    }

    public static String q() {
        try {
            String strReplaceAll = UUID.randomUUID().toString().replaceAll(Operators.SUB, "");
            return strReplaceAll.substring(0, 5) + strReplaceAll.substring(8, 10) + strReplaceAll.substring(14, 16) + strReplaceAll.substring(16, 18) + strReplaceAll.substring(20, 25);
        } catch (Exception unused) {
            return "".length() > 16 ? "".substring(0, 16) : "";
        }
    }

    public static synchronized void r() {
    }

    public static synchronized boolean s() {
        return a;
    }

    public static int a(TelephonyManager telephonyManager) {
        if (f && telephonyManager != null) {
            g = telephonyManager.getSimState();
            f = false;
        }
        return g;
    }

    @Deprecated
    public static String b(Context context) {
        try {
            return context.getPackageName();
        } catch (Throwable unused) {
            return "UNKNOWN";
        }
    }

    @Deprecated
    public static String a(Context context) {
        try {
            CharSequence charSequenceLoadLabel = context.getApplicationInfo().loadLabel(context.getPackageManager());
            String strReplaceAll = charSequenceLoadLabel == null ? "UNKNOWN" : charSequenceLoadLabel.toString().replaceAll("_", "");
            String strReplaceAll2 = context.getPackageName().replaceAll("_", "");
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 16384);
            return strReplaceAll + "_" + strReplaceAll2 + "_" + packageInfo.versionCode + "_" + packageInfo.versionName;
        } catch (Throwable unused) {
            return "UNKNOWN AppInfo";
        }
    }

    public static String a(String str) {
        return TextUtils.isEmpty(str) ? BinTools.hex : str;
    }

    public static long a() {
        return (System.currentTimeMillis() * 1000000) + (System.nanoTime() % 1000000);
    }
}
