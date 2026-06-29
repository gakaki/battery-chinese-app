package com.xiaomi.push;

import android.content.Context;
import com.xiaomi.push.service.XMJobService;

/* JADX INFO: loaded from: classes2.dex */
public final class eu {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static a f787a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final String f788a = XMJobService.class.getCanonicalName();
    private static int a = 0;

    interface a {
        void a();

        void a(boolean z);

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        boolean mo522a();
    }

    public static synchronized void a() {
        if (f787a == null) {
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("[Alarm] stop alarm.");
        f787a.a();
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0048  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x007f A[EDGE_INSN: B:49:0x007f->B:31:0x007f BREAK  A[LOOP:0: B:11:0x0032->B:28:0x0079], SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(android.content.Context r9) {
        /*
            Method dump skipped, instruction units count: 213
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.eu.a(android.content.Context):void");
    }

    public static synchronized void a(Context context, int i) {
        int i2 = a;
        if (!"com.xiaomi.xmsf".equals(context.getPackageName())) {
            if (i == 2) {
                a = 2;
            } else {
                a = 0;
            }
        }
        if (i2 != a && a == 2) {
            a();
            f787a = new ex(context);
        }
    }

    public static synchronized void a(boolean z) {
        if (f787a == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("timer is not initialized");
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("[Alarm] register alarm. (" + z + ")");
        f787a.a(z);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static synchronized boolean m521a() {
        if (f787a == null) {
            return false;
        }
        return f787a.mo522a();
    }
}
