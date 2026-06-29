package c.t.m.g;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Date;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l0 {
    public static boolean a = false;
    public static boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f137c = "xiaowei";

    /* JADX INFO: compiled from: TML */
    public class a extends z2 {
        @Override // c.t.m.g.z2
        public void a(int i, String str, String str2, Throwable th) {
            if (l0.a) {
                l0.a(str, str2);
            }
        }
    }

    public static void a(String str, String str2) {
        a(str, 4, str2);
    }

    public static void a(String str, int i, String str2) {
        if (a) {
            String str3 = str2 + "," + System.currentTimeMillis() + ",线程:" + Thread.currentThread().getName();
            k0 k0VarB = k0.b();
            if (k0VarB != null) {
                k0VarB.a(str, i, str3);
            }
        }
    }

    public static void a(Context context) {
        if (!a || b) {
            return;
        }
        b = true;
        new SimpleDateFormat("yyyy_MM_dd_HH_mm_ss").format(new Date());
        k0.a(context, new File(a(context, "module_log")));
        x2.a(new a());
    }

    public static String a(Context context, String str) {
        File file;
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                file = new File(k4.b(context, "data").getAbsolutePath(), f137c + File.separator + str);
            } else {
                file = new File(Environment.getExternalStorageDirectory().getAbsolutePath(), f137c + File.separator + str);
            }
        } catch (Exception unused) {
            file = new File(context.getFilesDir().getAbsolutePath(), f137c + File.separator + str);
        }
        if (!file.exists()) {
            file.mkdirs();
        }
        return file.getAbsolutePath();
    }
}
