package com.xiaomi.push;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import com.taobao.accs.common.Constants;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class hb {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static ao f914a = new ao(true);
    private static volatile int a = -1;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static long f913a = System.currentTimeMillis();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final Object f916a = new Object();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static List<a> f918a = Collections.synchronizedList(new ArrayList());

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static String f917a = "";

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static com.xiaomi.push.providers.a f915a = null;

    static class a {
        public int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public long f919a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public String f920a;
        public int b;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        public long f921b;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        public String f922b;

        public a(String str, long j, int i, int i2, String str2, long j2) {
            this.f920a = "";
            this.f919a = 0L;
            this.a = -1;
            this.b = -1;
            this.f922b = "";
            this.f921b = 0L;
            this.f920a = str;
            this.f919a = j;
            this.a = i;
            this.b = i2;
            this.f922b = str2;
            this.f921b = j2;
        }

        public boolean a(a aVar) {
            return TextUtils.equals(aVar.f920a, this.f920a) && TextUtils.equals(aVar.f922b, this.f922b) && aVar.a == this.a && aVar.b == this.b && Math.abs(aVar.f919a - this.f919a) <= com.heytap.mcssdk.constant.a.r;
        }
    }

    public static int a(Context context) {
        if (a == -1) {
            a = b(context);
        }
        return a;
    }

    public static int a(String str) {
        try {
            return str.getBytes("UTF-8").length;
        } catch (UnsupportedEncodingException unused) {
            return str.getBytes().length;
        }
    }

    private static long a(int i, long j, boolean z, long j2, boolean z2) {
        if (z && z2) {
            long j3 = f913a;
            f913a = j2;
            if (j2 - j3 > 30000 && j > PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) {
                return j * 2;
            }
        }
        return (j * ((long) (i == 0 ? 13 : 11))) / 10;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static com.xiaomi.push.providers.a m595a(Context context) {
        com.xiaomi.push.providers.a aVar = f915a;
        if (aVar != null) {
            return aVar;
        }
        com.xiaomi.push.providers.a aVar2 = new com.xiaomi.push.providers.a(context);
        f915a = aVar2;
        return aVar2;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static synchronized String m596a(Context context) {
        if (TextUtils.isEmpty(f917a)) {
            return "";
        }
        return f917a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static void m598a(Context context) {
        a = b(context);
    }

    private static void a(Context context, String str, long j, boolean z, long j2) {
        int iA;
        boolean zIsEmpty;
        if (context == null || TextUtils.isEmpty(str) || !"com.xiaomi.xmsf".equals(context.getPackageName()) || "com.xiaomi.xmsf".equals(str) || -1 == (iA = a(context))) {
            return;
        }
        synchronized (f916a) {
            zIsEmpty = f918a.isEmpty();
            a(new a(str, j2, iA, z ? 1 : 0, iA == 0 ? m596a(context) : "", j));
        }
        if (zIsEmpty) {
            f914a.a(new hc(context), com.heytap.mcssdk.constant.a.r);
        }
    }

    public static void a(Context context, String str, long j, boolean z, boolean z2, long j2) {
        a(context, str, a(a(context), j, z, j2, z2), z, j2);
    }

    private static void a(a aVar) {
        for (a aVar2 : f918a) {
            if (aVar2.a(aVar)) {
                aVar2.f921b += aVar.f921b;
                return;
            }
        }
        f918a.add(aVar);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static synchronized void m599a(String str) {
        if (!m.m773d() && !TextUtils.isEmpty(str)) {
            f917a = str;
        }
    }

    private static int b(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager == null) {
                return -1;
            }
            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo == null) {
                return -1;
            }
            return activeNetworkInfo.getType();
        } catch (Exception unused) {
            return -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, List<a> list) {
        try {
            synchronized (com.xiaomi.push.providers.a.f1284a) {
                SQLiteDatabase writableDatabase = m595a(context).getWritableDatabase();
                writableDatabase.beginTransaction();
                try {
                    for (a aVar : list) {
                        ContentValues contentValues = new ContentValues();
                        contentValues.put("package_name", aVar.f920a);
                        contentValues.put("message_ts", Long.valueOf(aVar.f919a));
                        contentValues.put(com.umeng.analytics.pro.ak.T, Integer.valueOf(aVar.a));
                        contentValues.put("bytes", Long.valueOf(aVar.f921b));
                        contentValues.put("rcv", Integer.valueOf(aVar.b));
                        contentValues.put(Constants.KEY_IMSI, aVar.f922b);
                        writableDatabase.insert(com.umeng.analytics.pro.d.F, null, contentValues);
                    }
                    writableDatabase.setTransactionSuccessful();
                } finally {
                    writableDatabase.endTransaction();
                }
            }
        } catch (Throwable th) {
            com.xiaomi.channel.commonutils.logger.b.a(th);
        }
    }
}
