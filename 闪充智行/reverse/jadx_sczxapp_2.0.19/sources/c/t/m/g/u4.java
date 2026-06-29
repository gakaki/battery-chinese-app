package c.t.m.g;

import android.util.Log;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.net.UnknownHostException;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class u4 {
    public static final boolean a() {
        if (x2.d()) {
            return true;
        }
        z2 z2VarC = x2.c();
        return z2VarC != null && z2VarC.a();
    }

    public static void b(String str, String str2) {
        a(6, str, str2, (Throwable) null);
    }

    public static void c(String str, String str2) {
        a(4, str, str2, (Throwable) null);
    }

    public static void d(String str, String str2) {
        a(1006, str, str2);
    }

    public static void e(String str, String str2) {
        a(1004, str, str2);
    }

    public static void a(String str, String str2) {
        a(3, str, str2, (Throwable) null);
    }

    public static void a(String str, String str2, Throwable th) {
        try {
            a(6, str, str2, th);
        } catch (Throwable th2) {
            if ((th2 instanceof OutOfMemoryError) || !a()) {
                return;
            }
            a("LogUtil", "", th2);
        }
    }

    public static void a(int i, String str, String str2, Throwable th) {
        a(str, i, str2, th);
        if (x2.c() != null) {
            x2.c().a(i, str, str2, th);
        }
    }

    public static void a(String str, int i, String str2, Throwable th) {
        if (x2.d()) {
            if (th != null) {
                str2 = str2 + ". exception: " + Log.getStackTraceString(th);
            }
            Log.println(i, str, str2);
        }
    }

    public static String a(Throwable th) {
        if (th == null) {
            return "no crash";
        }
        for (Throwable cause = th; cause != null; cause = cause.getCause()) {
            if (cause instanceof UnknownHostException) {
                return "no crash";
            }
        }
        StringWriter stringWriter = new StringWriter();
        PrintWriter printWriter = new PrintWriter(stringWriter);
        th.printStackTrace(printWriter);
        printWriter.flush();
        String string = stringWriter.toString();
        return string.contains("\n") ? string.replaceAll("\n", "") : string;
    }

    public static void a(int i, String str, String str2) {
        a(str, 3, str2, (Throwable) null);
        if (x2.b() != null) {
            x2.b().a(i, str, str2);
        }
    }
}
