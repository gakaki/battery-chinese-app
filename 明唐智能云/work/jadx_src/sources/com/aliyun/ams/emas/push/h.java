package com.aliyun.ams.emas.push;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import com.alibaba.sdk.android.logger.ILog;
import com.aliyun.ams.emas.push.notification.CPushMessage;
import com.taobao.accs.utl.AccsLogger;
import com.uc.crashsdk.export.CrashStatKey;
import java.util.Random;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class h {
    public static final ILog imortantLogger = AccsLogger.getLogger("[MPS]");
    public static String a = "com.alibaba.sdk.android.push.NOTIFY_ACTION";
    private static Class b = null;
    private static f c = null;
    private static IReportPushArrive d = null;
    private static int e = 0;
    private static int f = 0;
    private static SharedPreferences g = null;
    private static Random h = null;

    public static void a(Context context) {
        c = new f(context.getApplicationContext());
        g = PreferenceManager.getDefaultSharedPreferences(context.getApplicationContext());
    }

    public static void a(IReportPushArrive iReportPushArrive) {
        d = iReportPushArrive;
    }

    public static void a(Class cls) {
        b = cls;
    }

    public static Class a() {
        return b;
    }

    public static void a(boolean z) {
        c.a(z);
    }

    public static void a(int i, int i2, int i3, int i4, CommonCallback commonCallback) {
        c.a(i, i2, i3, i4, commonCallback);
    }

    public static boolean b() {
        return c.a();
    }

    public static void a(Context context, String str, int i) {
        IReportPushArrive iReportPushArrive = d;
        if (iReportPushArrive != null) {
            iReportPushArrive.reportPushArrive(context, str, i);
        }
    }

    public static int c() {
        if (f == 0) {
            if (h == null) {
                h = new Random(System.currentTimeMillis());
            }
            int iNextInt = h.nextInt(CrashStatKey.STATS_REPORT_FINISHED);
            f = iNextInt;
            if (iNextInt < 0) {
                f = iNextInt * (-1);
            }
        }
        int i = f;
        f = i + 1;
        return i;
    }

    public static int d() {
        if (e == 0) {
            if (h == null) {
                h = new Random(System.currentTimeMillis());
            }
            int iNextInt = h.nextInt(CrashStatKey.STATS_REPORT_FINISHED);
            e = iNextInt;
            if (iNextInt < 0) {
                e = iNextInt * (-1);
            }
        }
        int i = e;
        e = i + 1;
        return i;
    }

    public static void a(CPushMessage cPushMessage) {
        c.a(cPushMessage);
    }

    public static void b(CPushMessage cPushMessage) {
        c.b(cPushMessage);
    }
}
