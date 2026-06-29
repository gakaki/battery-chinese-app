package com.amap.api.col.p0003l;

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
public final class gu {
    private static volatile gt a;
    private static Properties b = b();

    private gu() {
    }

    public static gt a() {
        if (a == null) {
            synchronized (gu.class) {
                if (a == null) {
                    try {
                        gt gtVarA = a(Build.MANUFACTURER);
                        if ("".equals(gtVarA.a())) {
                            Iterator it = Arrays.asList(gt.MIUI.a(), gt.Flyme.a(), gt.RH.a(), gt.ColorOS.a(), gt.FuntouchOS.a(), gt.SmartisanOS.a(), gt.AmigoOS.a(), gt.Sense.a(), gt.LG.a(), gt.Google.a(), gt.NubiaUI.a()).iterator();
                            while (true) {
                                if (it.hasNext()) {
                                    gt gtVarA2 = a((String) it.next());
                                    if (!"".equals(gtVarA2.a())) {
                                        gtVarA = gtVarA2;
                                        break;
                                    }
                                } else {
                                    gtVarA = gt.Other;
                                    break;
                                }
                            }
                        }
                        a = gtVarA;
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        return a;
    }

    private static gt a(String str) {
        if (str == null || str.length() <= 0) {
            return gt.Other;
        }
        if (str.equals(gt.MIUI.a())) {
            gt gtVar = gt.MIUI;
            if (a(gtVar)) {
                return gtVar;
            }
        } else if (str.equals(gt.Flyme.a())) {
            gt gtVar2 = gt.Flyme;
            if (b(gtVar2)) {
                return gtVar2;
            }
        } else if (str.equals(gt.RH.a())) {
            gt gtVar3 = gt.RH;
            if (c(gtVar3)) {
                return gtVar3;
            }
        } else if (str.equals(gt.ColorOS.a())) {
            gt gtVar4 = gt.ColorOS;
            if (d(gtVar4)) {
                return gtVar4;
            }
        } else if (str.equals(gt.FuntouchOS.a())) {
            gt gtVar5 = gt.FuntouchOS;
            if (e(gtVar5)) {
                return gtVar5;
            }
        } else if (str.equals(gt.SmartisanOS.a())) {
            gt gtVar6 = gt.SmartisanOS;
            if (f(gtVar6)) {
                return gtVar6;
            }
        } else if (str.equals(gt.AmigoOS.a())) {
            gt gtVar7 = gt.AmigoOS;
            if (g(gtVar7)) {
                return gtVar7;
            }
        } else if (str.equals(gt.EUI.a())) {
            gt gtVar8 = gt.EUI;
            if (h(gtVar8)) {
                return gtVar8;
            }
        } else if (str.equals(gt.Sense.a())) {
            gt gtVar9 = gt.Sense;
            if (i(gtVar9)) {
                return gtVar9;
            }
        } else if (str.equals(gt.LG.a())) {
            gt gtVar10 = gt.LG;
            if (j(gtVar10)) {
                return gtVar10;
            }
        } else if (str.equals(gt.Google.a())) {
            gt gtVar11 = gt.Google;
            if (k(gtVar11)) {
                return gtVar11;
            }
        } else if (str.equals(gt.NubiaUI.a())) {
            gt gtVar12 = gt.NubiaUI;
            if (l(gtVar12)) {
                return gtVar12;
            }
        }
        return gt.Other;
    }

    private static void a(gt gtVar, String str) {
        Matcher matcher = Pattern.compile("([\\d.]+)[^\\d]*").matcher(str);
        if (matcher.find()) {
            try {
                String strGroup = matcher.group(1);
                gtVar.a(strGroup);
                gtVar.a(Integer.parseInt(strGroup.split("\\.")[0]));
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

    private static boolean a(gt gtVar) {
        if (TextUtils.isEmpty(b("ro.miui.ui.version.name"))) {
            return false;
        }
        String strB = b("ro.build.version.incremental");
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean b(gt gtVar) {
        String strB = b("ro.flyme.published");
        String strB2 = b("ro.meizu.setupwizard.flyme");
        if (TextUtils.isEmpty(strB) && TextUtils.isEmpty(strB2)) {
            return false;
        }
        String strB3 = b("ro.build.display.id");
        a(gtVar, strB3);
        gtVar.b(strB3);
        return true;
    }

    private static boolean c(gt gtVar) {
        String strB = b("ro.build.version.emui");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean d(gt gtVar) {
        String strB = b("ro.build.version.opporom");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean e(gt gtVar) {
        String strB = b("ro.vivo.os.build.display.id");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean f(gt gtVar) {
        String strB = b("ro.smartisan.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean g(gt gtVar) {
        String strB = b("ro.build.display.id");
        if (TextUtils.isEmpty(strB) || !strB.matches("amigo([\\d.]+)[a-zA-Z]*")) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean h(gt gtVar) {
        String strB = b("ro.letv.release.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean i(gt gtVar) {
        String strB = b("ro.build.sense.version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean j(gt gtVar) {
        String strB = b("sys.lge.lgmdm_version");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }

    private static boolean k(gt gtVar) {
        if (!"android-google".equals(b("ro.com.google.clientidbase"))) {
            return false;
        }
        String strB = b("ro.build.version.release");
        gtVar.a(Build.VERSION.SDK_INT);
        gtVar.b(strB);
        return true;
    }

    private static boolean l(gt gtVar) {
        String strB = b("ro.build.nubia.rom.code");
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        a(gtVar, strB);
        gtVar.b(strB);
        return true;
    }
}
