package io.dcloud.p036e.p038c.p039h;

import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.utils.tools.TimeCalculator;

/* JADX INFO: renamed from: io.dcloud.e.c.h.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2072d {

    /* JADX INFO: renamed from: a */
    private static String f5551a = "";

    /* JADX INFO: renamed from: b */
    private static String f5552b = "";

    /* JADX INFO: renamed from: a */
    private static boolean m5793a() {
        try {
            Class<?> cls = Class.forName("com.huawei.system.BuildEx");
            return !TextUtils.isEmpty((String) cls.getMethod("getOsBrand", new Class[0]).invoke(cls, new Object[0]));
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m5794b(String str) {
        if (TextUtils.isEmpty(f5551a)) {
            m5797e(str);
        }
        return f5551a;
    }

    /* JADX INFO: renamed from: c */
    public static String m5795c(String str) {
        if (TextUtils.isEmpty(f5551a)) {
            m5797e(str);
        }
        return f5552b;
    }

    /* JADX INFO: renamed from: d */
    private static String m5796d(String str) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            return (String) cls.getDeclaredMethod("get", String.class).invoke(cls, str);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:36:0x0075  */
    /* JADX INFO: renamed from: e */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void m5797e(String str) {
        try {
            switch (m5792a(str)) {
                case "HUAWEI":
                    if (m5793a()) {
                        f5552b = m5796d("hw_sc.build.platform.version");
                        f5551a = "HarmonyOS";
                        break;
                    } else {
                        f5551a = "EMUI";
                        f5552b = m5796d("ro.build.version.emui");
                        break;
                    }
                    break;
                case "HONOR":
                    if (m5793a()) {
                        f5551a = "HarmonyOS";
                        if (!TextUtils.isEmpty(m5796d("hw_sc.build.platform.version"))) {
                            f5552b = m5796d("hw_sc.build.platform.version");
                        } else {
                            f5552b = "";
                        }
                        break;
                    } else {
                        if (!TextUtils.isEmpty(m5796d("ro.build.version.magic"))) {
                            f5551a = "MagicUI";
                            f5552b = m5796d("ro.build.version.magic");
                        } else {
                            f5551a = "EMUI";
                            f5552b = m5796d("ro.build.version.emui");
                        }
                        break;
                    }
                    break;
                case "XIAOMI":
                case "REDMI":
                    f5551a = "MIUI";
                    f5552b = m5796d("ro.miui.ui.version.name");
                    break;
                case "REALME":
                case "OPPO":
                    f5551a = "ColorOS";
                    f5552b = m5796d("ro.build.version.opporom");
                    break;
                case "VIVO":
                    f5551a = "Funtouch";
                    f5552b = m5796d("ro.vivo.os.version");
                    break;
                case "ONEPLUS":
                    f5551a = "HydrogenOS";
                    f5552b = m5796d("ro.rom.version");
                    break;
                case "MEIZU":
                    f5551a = "Flyme";
                    f5552b = m5796d("ro.build.display.id");
                    break;
                case "NUBIA":
                    f5551a = m5796d("ro.build.nubia.rom.name");
                    f5552b = m5796d("ro.build.nubia.rom.code");
                    break;
                default:
                    f5551a = TimeCalculator.PLATFORM_ANDROID;
                    f5552b = Build.VERSION.RELEASE;
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m5792a(String str) {
        return TextUtils.isEmpty(str) ? "" : str.replaceAll(Operators.SPACE_STR, "").toUpperCase();
    }
}
