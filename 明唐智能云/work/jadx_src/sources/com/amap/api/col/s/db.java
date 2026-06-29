package com.amap.api.col.s;

import android.os.Build;
import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Properties;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: RomIdentifier.java */
/* JADX INFO: loaded from: classes.dex */
public final class db {
    private static volatile da a;
    private static Properties b = b();

    private db() {
    }

    public static da a() {
        if (a == null) {
            synchronized (db.class) {
                if (a == null) {
                    try {
                        da daVarA = a(Build.MANUFACTURER);
                        if ("".equals(daVarA.a())) {
                            Iterator it = Arrays.asList(da.MIUI.a(), da.Flyme.a(), da.RH.a(), da.ColorOS.a(), da.FuntouchOS.a(), da.SmartisanOS.a(), da.AmigoOS.a(), da.Sense.a(), da.LG.a(), da.Google.a(), da.NubiaUI.a()).iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    da daVarA2 = a((String) it.next());
                                    if (!"".equals(daVarA2.a())) {
                                        daVarA = daVarA2;
                                        break;
                                    }
                                } else {
                                    daVarA = da.Other;
                                    break;
                                }
                            }
                        }
                        a = daVarA;
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        return a;
    }

    private static da a(String str) {
        if (str == null || str.length() <= 0) {
            return da.Other;
        }
        if (str.equals(da.MIUI.a())) {
            da daVar = da.MIUI;
            if (a(daVar)) {
                return daVar;
            }
        } else if (str.equals(da.Flyme.a())) {
            da daVar2 = da.Flyme;
            if (b(daVar2)) {
                return daVar2;
            }
        } else if (str.equals(da.RH.a())) {
            da daVar3 = da.RH;
            if (c(daVar3)) {
                return daVar3;
            }
        } else if (str.equals(da.ColorOS.a())) {
            da daVar4 = da.ColorOS;
            if (d(daVar4)) {
                return daVar4;
            }
        } else if (str.equals(da.FuntouchOS.a())) {
            da daVar5 = da.FuntouchOS;
            if (e(daVar5)) {
                return daVar5;
            }
        } else if (str.equals(da.SmartisanOS.a())) {
            da daVar6 = da.SmartisanOS;
            if (f(daVar6)) {
                return daVar6;
            }
        } else if (str.equals(da.AmigoOS.a())) {
            da daVar7 = da.AmigoOS;
            if (g(daVar7)) {
                return daVar7;
            }
        } else if (str.equals(da.EUI.a())) {
            da daVar8 = da.EUI;
            if (h(daVar8)) {
                return daVar8;
            }
        } else if (str.equals(da.Sense.a())) {
            da daVar9 = da.Sense;
            if (i(daVar9)) {
                return daVar9;
            }
        } else if (str.equals(da.LG.a())) {
            da daVar10 = da.LG;
            if (j(daVar10)) {
                return daVar10;
            }
        } else if (str.equals(da.Google.a())) {
            da daVar11 = da.Google;
            if (k(daVar11)) {
                return daVar11;
            }
        } else if (str.equals(da.NubiaUI.a())) {
            da daVar12 = da.NubiaUI;
            if (l(daVar12)) {
                return daVar12;
            }
        }
        return da.Other;
    }

    private static void a(da daVar, String str) {
        Matcher matcher = Pattern.compile("([\\d.]+)[^\\d]*").matcher(str);
        if (matcher.find()) {
            try {
                String strGroup = matcher.group(1);
                daVar.a(strGroup);
                daVar.a(Integer.parseInt(strGroup.split("\\.")[0]));
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    private static String b(String str) {
        String property = b.getProperty("[" + str + "]", null);
        if (TextUtils.isEmpty(property)) {
            return c(str);
        }
        return property.replace("[", "").replace("]", "");
    }

    private static String c(String str) throws Throwable {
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

    private static Properties b() {
        Properties properties = new Properties();
        try {
            properties.load(Runtime.getRuntime().exec("getprop").getInputStream());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return properties;
    }

    private static boolean a(da daVar) {
        if (TextUtils.isEmpty(b("ro.miui.ui.version.name"))) {
            return false;
        }
        String strB = b("ro.build.version.incremental");
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean b(da daVar) {
        String strB = b("ro.flyme.published");
        String strB2 = b("ro.meizu.setupwizard.flyme");
        if (TextUtils.isEmpty(strB) && TextUtils.isEmpty(strB2)) {
            return false;
        }
        String strB3 = b("ro.build.display.id");
        a(daVar, strB3);
        daVar.b(strB3);
        return true;
    }

    private static boolean c(da daVar) {
        String strB = b("ro.build.version.emui");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean d(da daVar) {
        String strB = b("ro.build.version.opporom");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean e(da daVar) {
        String strB = b("ro.vivo.os.build.display.id");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean f(da daVar) {
        String strB = b("ro.smartisan.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean g(da daVar) {
        String strB = b("ro.build.display.id");
        if (TextUtils.isEmpty(strB) || !strB.matches("amigo([\\d.]+)[a-zA-Z]*")) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean h(da daVar) {
        String strB = b("ro.letv.release.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean i(da daVar) {
        String strB = b("ro.build.sense.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean j(da daVar) {
        String strB = b("sys.lge.lgmdm_version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }

    private static boolean k(da daVar) {
        if (!"android-google".equals(b("ro.com.google.clientidbase"))) {
            return false;
        }
        String strB = b("ro.build.version.release");
        daVar.a(Build.VERSION.SDK_INT);
        daVar.b(strB);
        return true;
    }

    private static boolean l(da daVar) {
        String strB = b("ro.build.nubia.rom.code");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(daVar, strB);
        daVar.b(strB);
        return true;
    }
}
