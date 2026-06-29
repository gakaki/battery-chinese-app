package com.unicom.online.account.kernel;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes2.dex */
public final class af {
    private static ExecutorService a = Executors.newSingleThreadExecutor();

    public static void a() {
        aa.a();
    }

    public static String b() {
        aa.a();
        return "";
    }

    public static void c() {
    }
}
