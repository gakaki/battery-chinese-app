package com.taobao.sophix.a;

import com.alibaba.sdk.android.oss.common.OSSHeaders;
import com.taobao.sophix.e.i;
import java.lang.Thread;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class a implements Thread.UncaughtExceptionHandler {
    private static a e = new a();
    private volatile boolean b = false;
    private volatile boolean a = false;
    private volatile int c = i.a(com.taobao.sophix.b.b.b, "happ_crash_num", 0);
    private Thread.UncaughtExceptionHandler d = Thread.getDefaultUncaughtExceptionHandler();

    public static void a(boolean z) {
        Thread.UncaughtExceptionHandler uncaughtExceptionHandler;
        if (z == e.b) {
            return;
        }
        e.b = z;
        if (z) {
            Thread.setDefaultUncaughtExceptionHandler(e);
            com.taobao.sophix.e.d.b("CrashHandler", "set", "crash number", String.valueOf(e.c));
            return;
        }
        Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Object[] objArr = new Object[6];
        objArr[0] = "current";
        objArr[1] = defaultUncaughtExceptionHandler == null ? "null" : defaultUncaughtExceptionHandler.toString();
        objArr[2] = "sophix";
        a aVar = e;
        objArr[3] = aVar == null ? "null" : aVar.toString();
        objArr[4] = OSSHeaders.ORIGIN;
        a aVar2 = e;
        objArr[5] = (aVar2 == null || (uncaughtExceptionHandler = aVar2.d) == null) ? "null" : uncaughtExceptionHandler.toString();
        com.taobao.sophix.e.d.b("CrashHandler", "handlers", objArr);
        a aVar3 = e;
        if (defaultUncaughtExceptionHandler == aVar3) {
            Object[] objArr2 = new Object[1];
            Thread.UncaughtExceptionHandler uncaughtExceptionHandler2 = aVar3.d;
            objArr2[0] = uncaughtExceptionHandler2 != null ? uncaughtExceptionHandler2.toString() : "null";
            com.taobao.sophix.e.d.b("handler", "recove", objArr2);
            Thread.setDefaultUncaughtExceptionHandler(e.d);
        }
    }

    public static boolean a() {
        return e.b;
    }

    public static boolean b() {
        return e.a;
    }

    private a() {
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public void uncaughtException(Thread thread, Throwable th) {
        com.taobao.sophix.e.d.d("CrashHandler", "crash happend", new Object[0]);
        if (e.b) {
            if (!(th instanceof OutOfMemoryError)) {
                this.a = true;
                this.c++;
                i.b(com.taobao.sophix.b.b.b, "happ_crash_num", this.c);
                com.taobao.sophix.e.d.d("CrashHandler", "crash is found", "crashNum", Integer.valueOf(this.c));
            }
            a(false);
        }
        this.d.uncaughtException(thread, th);
    }
}
