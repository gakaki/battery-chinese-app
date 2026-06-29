package com.getui.gtc.i.c;

import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.log.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class a {
    public final Logger a;

    /* JADX INFO: renamed from: com.getui.gtc.i.c.a$a, reason: collision with other inner class name */
    public static class C0072a {
        private static final a a = new a(0);
    }

    private a() {
        Logger logger = new Logger(GtcProvider.context());
        this.a = logger;
        logger.setGlobalTag("gtc");
        logger.setFileEnableProperty("gtc.fileLog");
        logger.setLogcatEnable(false);
        logger.setLogFileNameSuffix("gtc");
        logger.setStackOffset(1);
    }

    /* synthetic */ a(byte b) {
        this();
    }

    public static void a(String str) {
        C0072a.a.a.d(str);
    }

    public static void a(String str, Throwable th) {
        C0072a.a.a.e(str, th);
    }

    public static void a(Throwable th) {
        C0072a.a.a.d(th);
    }

    public static void b(String str) {
        C0072a.a.a.w(str);
    }

    public static void b(Throwable th) {
        C0072a.a.a.w(th);
    }

    public static void c(String str) {
        C0072a.a.a.e(str);
    }

    public static void c(Throwable th) {
        C0072a.a.a.e(th);
    }

    public static void d(String str) {
        C0072a.a.a.filelog(2, null, str, null);
    }

    public static void d(Throwable th) {
        C0072a.a.a.filelog(2, null, null, th);
    }
}
