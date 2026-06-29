package com.amap.api.col.p1093sl;

import android.os.Build;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Properties;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jt */
/* JADX INFO: compiled from: RomIdentifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0755jt {

    /* JADX INFO: renamed from: a */
    private static volatile EnumC0754js f1875a;

    /* JADX INFO: renamed from: b */
    private static Properties f1876b;

    private C0755jt() {
    }

    /* JADX INFO: renamed from: a */
    public static EnumC0754js m2853a() {
        if (f1875a == null) {
            synchronized (C0755jt.class) {
                if (f1875a == null) {
                    try {
                        EnumC0754js enumC0754jsM2854a = m2854a(Build.MANUFACTURER);
                        if ("".equals(enumC0754jsM2854a.m2848a())) {
                            Iterator it = Arrays.asList(EnumC0754js.MIUI.m2848a(), EnumC0754js.Flyme.m2848a(), EnumC0754js.RH.m2848a(), EnumC0754js.ColorOS.m2848a(), EnumC0754js.FuntouchOS.m2848a(), EnumC0754js.SmartisanOS.m2848a(), EnumC0754js.AmigoOS.m2848a(), EnumC0754js.Sense.m2848a(), EnumC0754js.LG.m2848a(), EnumC0754js.Google.m2848a(), EnumC0754js.NubiaUI.m2848a()).iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    EnumC0754js enumC0754jsM2854a2 = m2854a((String) it.next());
                                    if (!"".equals(enumC0754jsM2854a2.m2848a())) {
                                        enumC0754jsM2854a = enumC0754jsM2854a2;
                                        break;
                                    }
                                } else {
                                    enumC0754jsM2854a = EnumC0754js.Other;
                                    break;
                                }
                            }
                        }
                        f1875a = enumC0754jsM2854a;
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        return f1875a;
    }

    /* JADX INFO: renamed from: a */
    private static EnumC0754js m2854a(String str) {
        if (str == null || str.length() <= 0) {
            return EnumC0754js.Other;
        }
        if (str.equalsIgnoreCase(EnumC0754js.MIUI.m2848a())) {
            EnumC0754js enumC0754js = EnumC0754js.MIUI;
            if (m2856a(enumC0754js)) {
                return enumC0754js;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.Flyme.m2848a())) {
            EnumC0754js enumC0754js2 = EnumC0754js.Flyme;
            if (m2858b(enumC0754js2)) {
                return enumC0754js2;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.RH.m2848a())) {
            EnumC0754js enumC0754js3 = EnumC0754js.RH;
            if (m2860c(enumC0754js3)) {
                return enumC0754js3;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.ColorOS.m2848a())) {
            EnumC0754js enumC0754js4 = EnumC0754js.ColorOS;
            if (m2861d(enumC0754js4)) {
                return enumC0754js4;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.FuntouchOS.m2848a())) {
            EnumC0754js enumC0754js5 = EnumC0754js.FuntouchOS;
            if (m2862e(enumC0754js5)) {
                return enumC0754js5;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.SmartisanOS.m2848a())) {
            EnumC0754js enumC0754js6 = EnumC0754js.SmartisanOS;
            if (m2863f(enumC0754js6)) {
                return enumC0754js6;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.AmigoOS.m2848a())) {
            EnumC0754js enumC0754js7 = EnumC0754js.AmigoOS;
            if (m2864g(enumC0754js7)) {
                return enumC0754js7;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.EUI.m2848a())) {
            EnumC0754js enumC0754js8 = EnumC0754js.EUI;
            if (m2865h(enumC0754js8)) {
                return enumC0754js8;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.Sense.m2848a())) {
            EnumC0754js enumC0754js9 = EnumC0754js.Sense;
            if (m2866i(enumC0754js9)) {
                return enumC0754js9;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.LG.m2848a())) {
            EnumC0754js enumC0754js10 = EnumC0754js.LG;
            if (m2867j(enumC0754js10)) {
                return enumC0754js10;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.Google.m2848a())) {
            EnumC0754js enumC0754js11 = EnumC0754js.Google;
            if (m2868k(enumC0754js11)) {
                return enumC0754js11;
            }
        } else if (str.equalsIgnoreCase(EnumC0754js.NubiaUI.m2848a())) {
            EnumC0754js enumC0754js12 = EnumC0754js.NubiaUI;
            if (m2869l(enumC0754js12)) {
                return enumC0754js12;
            }
        }
        return EnumC0754js.Other;
    }

    /* JADX INFO: renamed from: a */
    private static void m2855a(EnumC0754js enumC0754js, String str) {
        Matcher matcher = Pattern.compile("([\\d.]+)[^\\d]*").matcher(str);
        if (matcher.find()) {
            try {
                String strGroup = matcher.group(1);
                enumC0754js.m2850a(strGroup);
                enumC0754js.m2849a(Integer.parseInt(strGroup.split("\\.")[0]));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m2857b(String str) {
        Properties properties = f1876b;
        String property = null;
        if (properties != null) {
            property = properties.getProperty(Operators.ARRAY_START_STR + str + Operators.ARRAY_END_STR, null);
        }
        if (TextUtils.isEmpty(property)) {
            return m2859c(str);
        }
        return property.replace(Operators.ARRAY_START_STR, "").replace(Operators.ARRAY_END_STR, "");
    }

    /* JADX INFO: renamed from: c */
    private static String m2859c(String str) throws Throwable {
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2 = null;
        try {
            bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("getprop ".concat(String.valueOf(str))).getInputStream()), 1024);
        } catch (IOException unused) {
            bufferedReader = null;
        } catch (Throwable th) {
            th = th;
        }
        try {
            String line = bufferedReader.readLine();
            bufferedReader.close();
            try {
                bufferedReader.close();
            } catch (IOException unused2) {
            }
            return line;
        } catch (IOException unused3) {
            if (bufferedReader != null) {
                try {
                    bufferedReader.close();
                } catch (IOException unused4) {
                }
            }
            return null;
        } catch (Throwable th2) {
            th = th2;
            bufferedReader2 = bufferedReader;
            if (bufferedReader2 != null) {
                try {
                    bufferedReader2.close();
                } catch (IOException unused5) {
                }
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2856a(EnumC0754js enumC0754js) {
        if (TextUtils.isEmpty(m2857b("ro.miui.ui.version.name"))) {
            return false;
        }
        String strM2857b = m2857b("ro.build.version.incremental");
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m2858b(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.flyme.published");
        String strM2857b2 = m2857b("ro.meizu.setupwizard.flyme");
        if (TextUtils.isEmpty(strM2857b) && TextUtils.isEmpty(strM2857b2)) {
            return false;
        }
        String strM2857b3 = m2857b("ro.build.display.id");
        m2855a(enumC0754js, strM2857b3);
        enumC0754js.m2852b(strM2857b3);
        return true;
    }

    /* JADX INFO: renamed from: c */
    private static boolean m2860c(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.build.version.emui");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: d */
    private static boolean m2861d(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.build.version.opporom");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: e */
    private static boolean m2862e(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.vivo.os.build.display.id");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: f */
    private static boolean m2863f(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.smartisan.version");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: g */
    private static boolean m2864g(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.build.display.id");
        if (TextUtils.isEmpty(strM2857b) || !strM2857b.matches("amigo([\\d.]+)[a-zA-Z]*")) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: h */
    private static boolean m2865h(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.letv.release.version");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: i */
    private static boolean m2866i(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.build.sense.version");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: j */
    private static boolean m2867j(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("sys.lge.lgmdm_version");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: k */
    private static boolean m2868k(EnumC0754js enumC0754js) {
        if (!"android-google".equals(m2857b("ro.com.google.clientidbase"))) {
            return false;
        }
        String strM2857b = m2857b("ro.build.version.release");
        enumC0754js.m2849a(Build.VERSION.SDK_INT);
        enumC0754js.m2852b(strM2857b);
        return true;
    }

    /* JADX INFO: renamed from: l */
    private static boolean m2869l(EnumC0754js enumC0754js) {
        String strM2857b = m2857b("ro.build.nubia.rom.code");
        if (TextUtils.isEmpty(strM2857b)) {
            return false;
        }
        m2855a(enumC0754js, strM2857b);
        enumC0754js.m2852b(strM2857b);
        return true;
    }
}
