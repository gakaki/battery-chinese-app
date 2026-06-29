package c.t.m.g;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.os.Process;
import com.facebook.soloader.MinElf;
import com.taobao.weex.el.parse.Operators;
import java.lang.reflect.Field;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class w0 {
    public static final String[] a = {"dex", "dex", MinElf.ISA.AARCH64, MinElf.ISA.ARM, "armeabi", "x86", MinElf.ISA.X86_64, "mips64"};
    public static int[] b = {0, 0, 0, 0, 0, 0, 0, 0};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile w0 f200c = null;
    public static String d = "armeabi";
    public static int e = 4;

    public w0(Context context) {
        String strA = a(context);
        d = strA;
        e = a(strA);
    }

    public static w0 b(Context context) {
        if (f200c == null) {
            synchronized (w0.class) {
                if (f200c == null) {
                    f200c = new w0(context);
                }
            }
        }
        return f200c;
    }

    public String a() {
        u4.c("JudeCpuAbiHandler", "current process cpuabi get is " + d);
        String[] strArr = a;
        if (strArr[3].equals(d) && b[3] == 0) {
            d = strArr[4];
            e = 4;
            u4.c("JudeCpuAbiHandler", "current is armv7a,but not in assets,so use armeabi replace " + d + " id=" + e);
        }
        return d;
    }

    public final String c(Context context) {
        try {
            ApplicationInfo applicationInfo = context.getApplicationContext().getPackageManager().getApplicationInfo(context.getApplicationContext().getPackageName(), 0);
            Field declaredField = ApplicationInfo.class.getDeclaredField("primaryCpuAbi");
            declaredField.setAccessible(true);
            String str = (String) declaredField.get(applicationInfo);
            u4.c("JudeCpuAbiHandler", "primaryCpuAbi : " + str);
            return str;
        } catch (Throwable th) {
            u4.a("JudeCpuAbiHandler", "", th);
            return "getError";
        }
    }

    public final boolean d(Context context) throws Exception {
        if (Build.VERSION.SDK_INT >= 23) {
            u4.c("JudeCpuAbiHandler", "Android API more than or equal 23,android.os.Process.is64Bit=" + Process.is64Bit());
            return Process.is64Bit();
        }
        u4.c("JudeCpuAbiHandler", "Android API more or equal 21,maye 64 bit.");
        String str = "";
        for (String str2 : Build.SUPPORTED_ABIS) {
            str = str + str2 + ",";
        }
        u4.c("JudeCpuAbiHandler", "Android support abis is " + str);
        if (!str.contains("64")) {
            u4.c("JudeCpuAbiHandler", "support abis is :" + str + ",must be 32 bit");
            return false;
        }
        String strC = c(context);
        if (strC == null) {
            u4.c("JudeCpuAbiHandler", "primaryAbi is null,app has no other so,process run in default,support abis contains 64,so is 64 bit");
            return true;
        }
        if (strC.equals("getError")) {
            u4.c("JudeCpuAbiHandler", "primaryCpuAbi getError, may be reflect error");
            throw new Exception("getError");
        }
        if (strC.contains("64")) {
            u4.c("JudeCpuAbiHandler", "primaryCpuAbi contains 64,so process is 64bit");
            return true;
        }
        u4.c("JudeCpuAbiHandler", "primaryCpuAbi no contains 64,so process is 32bit");
        return false;
    }

    public static boolean b() {
        String strA = "";
        try {
            strA = b(x3.a()).a();
            u4.c("JudeCpuAbiHandler", "CpuAbi is " + strA);
        } catch (Exception e2) {
            u4.a("JudeCpuAbiHandler", "judgeCpuAbi exception", e2);
        }
        return MinElf.ISA.AARCH64.equals(strA);
    }

    public final String a(Context context) {
        String strC = c(context);
        if (strC != null && !"getError".equals(strC)) {
            u4.b("JudeCpuAbiHandler", "getPrimaryCpuAbi=" + strC);
            return strC;
        }
        try {
            if (d(context) && Build.VERSION.SDK_INT >= 23) {
                return Build.SUPPORTED_64_BIT_ABIS[0];
            }
            if (Build.VERSION.SDK_INT < 23) {
                return strC;
            }
            u4.b("JudeCpuAbiHandler", "Build.CPUABI=" + Build.CPU_ABI);
            for (int i = 0; i < Build.SUPPORTED_ABIS.length; i++) {
                u4.b("JudeCpuAbiHandler", "support abis " + i + Operators.SPACE_STR + Build.SUPPORTED_ABIS[i]);
            }
            return Build.SUPPORTED_32_BIT_ABIS[0];
        } catch (Throwable th) {
            u4.a("JudeCpuAbiHandler", "", th);
            if (b(Build.CPU_ABI)) {
                return Build.CPU_ABI;
            }
            return b(Build.CPU_ABI2) ? Build.CPU_ABI2 : "armeabi";
        }
    }

    public final boolean b(String str) {
        if (str == null) {
            return false;
        }
        int i = 0;
        while (true) {
            String[] strArr = a;
            if (i >= strArr.length) {
                return false;
            }
            if (str.equals(strArr[i])) {
                return true;
            }
            i++;
        }
    }

    public final int a(String str) {
        if (str == null) {
            return 4;
        }
        int i = 0;
        while (true) {
            String[] strArr = a;
            if (i >= strArr.length) {
                return 4;
            }
            if (str.equals(strArr[i])) {
                return i;
            }
            i++;
        }
    }
}
