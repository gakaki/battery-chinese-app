package c.t.m.g;

import com.taobao.weex.el.parse.Operators;
import java.io.PrintWriter;
import java.io.StringWriter;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class n0 {
    public static void a(String str, String str2) {
        u4.a(str, str2);
    }

    public static void a(String str, String str2, Throwable th) {
        u4.a(str, str2, th);
    }

    public static String a(Throwable th) {
        try {
            StringBuffer stringBuffer = new StringBuffer();
            StringWriter stringWriter = new StringWriter();
            PrintWriter printWriter = new PrintWriter(stringWriter);
            th.printStackTrace(printWriter);
            for (Throwable cause = th.getCause(); cause != null; cause = cause.getCause()) {
                cause.printStackTrace(printWriter);
            }
            printWriter.close();
            stringBuffer.append(stringWriter.toString());
            return stringBuffer.toString().replaceAll("\n", Operators.DOLLAR_STR);
        } catch (Throwable unused) {
            return "";
        }
    }
}
