package io.dcloud.p058h.p066c.p070c.p072b.p075d;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.WXEnvironment;
import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.d */
/* JADX INFO: loaded from: classes.dex */
public class C2501d {

    /* JADX INFO: renamed from: a */
    private static String[] f6526a = {"sdcard/Android/data/com.bluestacks.home", "sdcard/Android/data/com.bluestacks.settings", "sdcard/Android/data/com.microvirt.guide", "sdcard/Android/data/com.microvirt.launcher2"};

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.d$b */
    public static class b {

        /* JADX INFO: renamed from: a */
        public int f6527a;

        /* JADX INFO: renamed from: b */
        public String f6528b;

        public b(int i, String str) {
            this.f6527a = i;
            this.f6528b = str;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.d.d$c */
    private static class c {

        /* JADX INFO: renamed from: a */
        private static final C2501d f6529a = new C2501d();
    }

    /* JADX INFO: renamed from: b */
    private String m6797b(String str) throws IllegalAccessException, InvocationTargetException {
        String strM6795a = m6795a(str);
        if (TextUtils.isEmpty(strM6795a)) {
            return null;
        }
        return strM6795a;
    }

    /* JADX INFO: renamed from: c */
    private b m6799c() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("ro.build.flavor");
        if (strM6797b == null) {
            return new b(0, null);
        }
        String lowerCase = strM6797b.toLowerCase(Locale.ENGLISH);
        return new b((lowerCase.contains("vbox") || lowerCase.contains("sdk_gphone")) ? 1 : 2, strM6797b);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:8:0x0026  */
    /* JADX INFO: renamed from: d */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private b m6801d() throws IllegalAccessException, InvocationTargetException {
        int i;
        String strM6797b = m6797b("ro.hardware");
        if (strM6797b == null) {
            return new b(0, null);
        }
        String lowerCase = strM6797b.toLowerCase(Locale.ENGLISH);
        lowerCase.hashCode();
        lowerCase.hashCode();
        i = 2;
        switch (lowerCase) {
            case "cancro":
            case "vbox86":
            case "nox":
            case "ttvm":
            case "vbox":
            case "intel":
            case "android_x86":
                i = 1;
                break;
        }
        return new b(i, strM6797b);
    }

    /* JADX INFO: renamed from: e */
    private b m6802e() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("ro.product.manufacturer");
        if (strM6797b == null) {
            return new b(0, null);
        }
        String lowerCase = strM6797b.toLowerCase(Locale.ENGLISH);
        return new b((lowerCase.contains("genymotion") || lowerCase.contains("netease")) ? 1 : 2, strM6797b);
    }

    /* JADX INFO: renamed from: f */
    private b m6803f() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("ro.product.model");
        if (strM6797b == null) {
            return new b(0, null);
        }
        String lowerCase = strM6797b.toLowerCase(Locale.ENGLISH);
        return new b((lowerCase.contains("google_sdk") || lowerCase.contains("emulator") || lowerCase.contains("android sdk built for x86")) ? 1 : 2, strM6797b);
    }

    /* JADX INFO: renamed from: g */
    private b m6804g() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("ro.board.platform");
        if (strM6797b == null) {
            return new b(0, null);
        }
        return new b(strM6797b.toLowerCase(Locale.ENGLISH).contains(WXEnvironment.f4644OS) ? 1 : 2, strM6797b);
    }

    /* JADX INFO: renamed from: h */
    public static b m6805h() {
        int i = 0;
        int i2 = 0;
        int i3 = 2;
        while (true) {
            String[] strArr = f6526a;
            if (i >= strArr.length) {
                break;
            }
            if (new File(strArr[i]).exists()) {
                i2++;
            } else {
                i3 = 0;
            }
            if (i2 > 2) {
                break;
            }
            i++;
        }
        return new b(i2 != 1 ? i2 != 2 ? i3 : 1 : 0, "PkgName");
    }

    /* JADX INFO: renamed from: i */
    public static final C2501d m6806i() {
        return c.f6529a;
    }

    /* JADX INFO: renamed from: a */
    public boolean m6807a(Context context) {
        int i;
        if (context == null) {
            throw new IllegalArgumentException("context must not be null");
        }
        int i2 = m6801d().f6527a;
        if (i2 == 0) {
            i = 1;
        } else {
            if (i2 == 1) {
                return true;
            }
            i = 0;
        }
        int i3 = m6805h().f6527a;
        if (i3 == 0) {
            i++;
        } else if (i3 == 1) {
            return true;
        }
        int i4 = m6799c().f6527a;
        if (i4 == 0) {
            i++;
        } else if (i4 == 1) {
            return true;
        }
        int i5 = m6803f().f6527a;
        if (i5 == 0) {
            i++;
        } else if (i5 == 1) {
            return true;
        }
        int i6 = m6802e().f6527a;
        if (i6 == 0) {
            i++;
        } else if (i6 == 1) {
            return true;
        }
        int i7 = m6796b().f6527a;
        if (i7 == 0) {
            i++;
        } else if (i7 == 1) {
            return true;
        }
        int i8 = m6804g().f6527a;
        if (i8 == 0) {
            i++;
        } else if (i8 == 1) {
            return true;
        }
        int i9 = m6794a().f6527a;
        if (i9 == 0) {
            i += 2;
        } else if (i9 == 1) {
            return true;
        }
        if (!m6800c(context)) {
            i++;
        }
        if (!m6798b(context)) {
            i++;
        }
        return i > 3;
    }

    private C2501d() {
    }

    /* JADX INFO: renamed from: b */
    private b m6796b() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("ro.product.board");
        if (strM6797b == null) {
            return new b(0, null);
        }
        String lowerCase = strM6797b.toLowerCase(Locale.ENGLISH);
        return new b((lowerCase.contains(WXEnvironment.f4644OS) || lowerCase.contains("goldfish")) ? 1 : 2, strM6797b);
    }

    /* JADX INFO: renamed from: c */
    private boolean m6800c(Context context) {
        return context.getPackageManager().hasSystemFeature("android.hardware.camera.flash");
    }

    /* JADX INFO: renamed from: b */
    private boolean m6798b(Context context) {
        return context.getPackageManager().hasSystemFeature("android.hardware.bluetooth");
    }

    /* JADX INFO: renamed from: a */
    private String m6795a(String str) throws IllegalAccessException, InvocationTargetException {
        try {
            Object objInvoke = Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, str);
            if (objInvoke != null) {
                return (String) objInvoke;
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private b m6794a() throws IllegalAccessException, InvocationTargetException {
        String strM6797b = m6797b("gsm.version.baseband");
        if (strM6797b == null) {
            return new b(0, null);
        }
        return new b(strM6797b.contains("1.0.0.0") ? 1 : 2, strM6797b);
    }
}
