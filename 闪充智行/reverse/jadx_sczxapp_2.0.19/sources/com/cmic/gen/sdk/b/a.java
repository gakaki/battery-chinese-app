package com.cmic.gen.sdk.b;

import android.content.Context;
import android.os.Build;
import android.telephony.SubscriptionManager;
import com.cmic.gen.sdk.e.c;
import com.cmic.gen.sdk.e.m;
import io.dcloud.WebAppActivity;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private static a a;
    private static long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private C0048a f379c = null;

    /* JADX INFO: renamed from: com.cmic.gen.sdk.b.a$a, reason: collision with other inner class name */
    public static class C0048a {
        private int a = -1;
        private int b = -1;

        public int a() {
            return this.b;
        }
    }

    private a() {
    }

    public static a a() {
        if (a == null) {
            a = new a();
        }
        return a;
    }

    private void a(Context context) {
        if (Build.VERSION.SDK_INT < 22) {
            this.f379c.a = -1;
            return;
        }
        SubscriptionManager subscriptionManagerFrom = SubscriptionManager.from(context.getApplicationContext());
        if (subscriptionManagerFrom != null) {
            try {
                if (this.f379c.a == -1 && Build.VERSION.SDK_INT >= 24) {
                    this.f379c.b = SubscriptionManager.getDefaultDataSubscriptionId();
                    c.b("UMCTelephonyManagement", "android 7.0及以上手机getDefaultDataSubscriptionId适配成功: dataSubId = " + this.f379c.b);
                    return;
                }
            } catch (Exception unused) {
                c.a("UMCTelephonyManagement", "android 7.0及以上手机getDefaultDataSubscriptionId适配失败");
            }
            try {
                Object objInvoke = subscriptionManagerFrom.getClass().getMethod("getDefaultDataSubId", null).invoke(subscriptionManagerFrom, null);
                if ((objInvoke instanceof Integer) || (objInvoke instanceof Long)) {
                    this.f379c.b = ((Integer) objInvoke).intValue();
                    c.b("UMCTelephonyManagement", "android 7.0以下手机getDefaultDataSubId适配成功: dataSubId = " + this.f379c.b);
                    return;
                }
            } catch (Exception unused2) {
                c.a("UMCTelephonyManagement", "readDefaultDataSubId-->getDefaultDataSubId 反射出错");
            }
            try {
                Object objInvoke2 = subscriptionManagerFrom.getClass().getMethod("getDefaultDataSubscriptionId", null).invoke(subscriptionManagerFrom, null);
                if ((objInvoke2 instanceof Integer) || (objInvoke2 instanceof Long)) {
                    this.f379c.b = ((Integer) objInvoke2).intValue();
                    c.b("UMCTelephonyManagement", "反射getDefaultDataSubscriptionId适配成功: dataSubId = " + this.f379c.b);
                }
            } catch (Exception unused3) {
                c.a("UMCTelephonyManagement", "getDefaultDataSubscriptionId-->getDefaultDataSubscriptionId 反射出错");
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x0089 A[PHI: r11
      0x0089: PHI (r11v4 android.database.Cursor) = (r11v2 android.database.Cursor), (r11v6 android.database.Cursor) binds: [B:21:0x0087, B:18:0x007f] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void b(android.content.Context r11) {
        /*
            r10 = this;
            java.lang.String r0 = "sim_id"
            java.lang.String r1 = "_id"
            java.lang.String r2 = "readSimInfoDbStart"
            java.lang.String r3 = "UMCTelephonyManagement"
            com.cmic.gen.sdk.e.c.b(r3, r2)
            java.lang.String r2 = "content://telephony/siminfo"
            android.net.Uri r5 = android.net.Uri.parse(r2)
            android.content.ContentResolver r4 = r11.getContentResolver()
            r11 = 0
            java.lang.String[] r6 = new java.lang.String[]{r1, r0}     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            java.lang.String r7 = "sim_id>=?"
            java.lang.String r2 = "0"
            java.lang.String[] r8 = new java.lang.String[]{r2}     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            r9 = 0
            android.database.Cursor r11 = r4.query(r5, r6, r7, r8, r9)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            if (r11 == 0) goto L7f
        L29:
            boolean r2 = r11.moveToNext()     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            if (r2 == 0) goto L7f
            int r2 = r11.getColumnIndex(r0)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r2 = r11.getInt(r2)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r4 = r11.getColumnIndex(r1)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r4 = r11.getInt(r4)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            com.cmic.gen.sdk.b.a$a r5 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r5 = com.cmic.gen.sdk.b.a.C0048a.b(r5)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            r6 = -1
            if (r5 != r6) goto L71
            com.cmic.gen.sdk.b.a$a r5 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r5 = com.cmic.gen.sdk.b.a.C0048a.a(r5)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            if (r5 == r6) goto L71
            com.cmic.gen.sdk.b.a$a r5 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r5 = com.cmic.gen.sdk.b.a.C0048a.a(r5)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            if (r5 != r4) goto L71
            com.cmic.gen.sdk.b.a$a r5 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            com.cmic.gen.sdk.b.a.C0048a.a(r5, r2)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            r5.<init>()     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            java.lang.String r6 = "通过读取sim db获取数据流量卡的卡槽值："
            r5.append(r6)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            r5.append(r2)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            java.lang.String r5 = r5.toString()     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            com.cmic.gen.sdk.e.c.b(r3, r5)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
        L71:
            com.cmic.gen.sdk.b.a$a r5 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            int r5 = com.cmic.gen.sdk.b.a.C0048a.b(r5)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            if (r5 != r2) goto L29
            com.cmic.gen.sdk.b.a$a r2 = r10.f379c     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            com.cmic.gen.sdk.b.a.C0048a.b(r2, r4)     // Catch: java.lang.Exception -> L82 java.lang.Throwable -> L92
            goto L29
        L7f:
            if (r11 == 0) goto L8c
            goto L89
        L82:
            java.lang.String r0 = "readSimInfoDb error"
            com.cmic.gen.sdk.e.c.a(r3, r0)     // Catch: java.lang.Throwable -> L92
            if (r11 == 0) goto L8c
        L89:
            r11.close()
        L8c:
            java.lang.String r11 = "readSimInfoDbEnd"
            com.cmic.gen.sdk.e.c.b(r3, r11)
            return
        L92:
            r0 = move-exception
            if (r11 == 0) goto L98
            r11.close()
        L98:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.cmic.gen.sdk.b.a.b(android.content.Context):void");
    }

    public void a(Context context, boolean z) {
        long jCurrentTimeMillis = System.currentTimeMillis() - b;
        if (jCurrentTimeMillis >= WebAppActivity.SPLASH_SECOND || jCurrentTimeMillis <= 0) {
            this.f379c = new C0048a();
            if (z) {
                a(context);
                if (m.e() && m.d()) {
                    c.b("UMCTelephonyManagement", "华为手机兼容性处理");
                    if (this.f379c.b == 0 || this.f379c.b == 1) {
                        if (this.f379c.a == -1) {
                            C0048a c0048a = this.f379c;
                            c0048a.a = c0048a.b;
                        }
                        this.f379c.b = -1;
                    }
                    if (this.f379c.a != -1 || this.f379c.b != -1) {
                        b(context);
                    }
                }
                b = System.currentTimeMillis();
            }
        }
    }

    public C0048a b() {
        C0048a c0048a = this.f379c;
        return c0048a == null ? new C0048a() : c0048a;
    }
}
