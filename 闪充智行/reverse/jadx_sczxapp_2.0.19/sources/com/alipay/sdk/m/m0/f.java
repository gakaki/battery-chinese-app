package com.alipay.sdk.m.m0;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class f {
    public static volatile f g = null;
    public static boolean h = false;
    public BroadcastReceiver f;
    public a a = new a("udid");
    public a b = new a("oaid");
    public a d = new a("vaid");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f304c = new a("aaid");
    public c e = new c();

    public static d a(Cursor cursor) {
        d dVar = new d(null, 0);
        if (cursor == null) {
            a("parseValue fail, cursor is null.");
            return dVar;
        }
        if (cursor.isClosed()) {
            a("parseValue fail, cursor is closed.");
            return dVar;
        }
        cursor.moveToFirst();
        int columnIndex = cursor.getColumnIndex("value");
        if (columnIndex >= 0) {
            dVar.a = cursor.getString(columnIndex);
        } else {
            a("parseValue fail, index < 0.");
        }
        int columnIndex2 = cursor.getColumnIndex("code");
        if (columnIndex2 >= 0) {
            dVar.b = cursor.getInt(columnIndex2);
        } else {
            a("parseCode fail, index < 0.");
        }
        int columnIndex3 = cursor.getColumnIndex("expired");
        if (columnIndex3 >= 0) {
            dVar.f303c = cursor.getLong(columnIndex3);
            return dVar;
        }
        a("parseExpired fail, index < 0.");
        return dVar;
    }

    public static final f a() {
        if (g == null) {
            synchronized (f.class) {
                if (g == null) {
                    g = new f();
                }
            }
        }
        return g;
    }

    public static String a(PackageManager packageManager, String str) {
        ProviderInfo providerInfoResolveContentProvider;
        if (packageManager == null || (providerInfoResolveContentProvider = packageManager.resolveContentProvider(str, 0)) == null || (providerInfoResolveContentProvider.applicationInfo.flags & 1) == 0) {
            return null;
        }
        return providerInfoResolveContentProvider.packageName;
    }

    public static void a(String str) {
        if (h) {
            Log.d("OpenIdManager", str);
        }
    }

    public static void a(boolean z) {
        h = z;
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x0058 A[PHI: r8
      0x0058: PHI (r8v3 android.database.Cursor) = (r8v2 android.database.Cursor), (r8v4 android.database.Cursor) binds: [B:19:0x0056, B:12:0x0039] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0034  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean a(android.content.Context r9) {
        /*
            java.lang.String r0 = "querySupport version : 1.0.8"
            a(r0)
            java.lang.String r0 = "content://com.meizu.flyme.openidsdk/"
            android.net.Uri r2 = android.net.Uri.parse(r0)
            r7 = 0
            r8 = 0
            android.content.ContentResolver r1 = r9.getContentResolver()     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            java.lang.String r9 = "supported"
            java.lang.String[] r5 = new java.lang.String[]{r9}     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            r6 = 0
            r3 = 0
            r4 = 0
            android.database.Cursor r8 = r1.query(r2, r3, r4, r5, r6)     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            if (r8 == 0) goto L39
            com.alipay.sdk.m.m0.d r9 = a(r8)     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            int r0 = r9.b     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            r1 = 1000(0x3e8, float:1.401E-42)
            if (r1 != r0) goto L34
            java.lang.String r0 = "0"
            java.lang.String r9 = r9.a     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            boolean r9 = r0.equals(r9)     // Catch: java.lang.Throwable -> L3c java.lang.Exception -> L3f
            if (r9 == 0) goto L35
        L34:
            r7 = 1
        L35:
            r8.close()
            return r7
        L39:
            if (r8 == 0) goto L5b
            goto L58
        L3c:
            r0 = move-exception
            r9 = r0
            goto L5c
        L3f:
            r0 = move-exception
            r9 = r0
            java.lang.StringBuilder r0 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L3c
            java.lang.String r1 = "querySupport, Exception : "
            r0.<init>(r1)     // Catch: java.lang.Throwable -> L3c
            java.lang.String r9 = r9.getMessage()     // Catch: java.lang.Throwable -> L3c
            r0.append(r9)     // Catch: java.lang.Throwable -> L3c
            java.lang.String r9 = r0.toString()     // Catch: java.lang.Throwable -> L3c
            a(r9)     // Catch: java.lang.Throwable -> L3c
            if (r8 == 0) goto L5b
        L58:
            r8.close()
        L5b:
            return r7
        L5c:
            if (r8 == 0) goto L61
            r8.close()
        L61:
            throw r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.m.m0.f.a(android.content.Context):boolean");
    }

    public static String b(PackageManager packageManager, String str) {
        try {
            PackageInfo packageInfo = packageManager.getPackageInfo(str, 0);
            if (packageInfo != null) {
                return packageInfo.versionName;
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            a("getAppVersion, Exception : " + e.getMessage());
            return null;
        }
    }

    public final String a(Context context, a aVar) {
        String str;
        if (aVar == null) {
            str = "getId, openId = null.";
        } else {
            if (aVar.a()) {
                return aVar.b;
            }
            if (a(context, true)) {
                return b(context, aVar);
            }
            str = "getId, isSupported = false.";
        }
        a(str);
        return null;
    }

    public final boolean a(Context context, boolean z) {
        if (this.e.a() && !z) {
            return this.e.b();
        }
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null) {
            return false;
        }
        String strA = a(packageManager, "com.meizu.flyme.openidsdk");
        if (TextUtils.isEmpty(strA)) {
            return false;
        }
        String strB = b(packageManager, strA);
        if (this.e.a() && this.e.a(strB)) {
            a("use same version cache, safeVersion : ".concat(String.valueOf(strB)));
            return this.e.b();
        }
        this.e.b(strB);
        boolean zA = a(context);
        a("query support, result : ".concat(String.valueOf(zA)));
        this.e.a(zA);
        return zA;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x008e A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String b(android.content.Context r9, com.alipay.sdk.m.m0.a r10) throws java.lang.Throwable {
        /*
            r8 = this;
            java.lang.StringBuilder r0 = new java.lang.StringBuilder
            java.lang.String r1 = "queryId : "
            r0.<init>(r1)
            java.lang.String r1 = r10.f302c
            r0.append(r1)
            java.lang.String r0 = r0.toString()
            a(r0)
            java.lang.String r0 = "content://com.meizu.flyme.openidsdk/"
            android.net.Uri r2 = android.net.Uri.parse(r0)
            r7 = 0
            android.content.ContentResolver r1 = r9.getContentResolver()     // Catch: java.lang.Throwable -> L98 java.lang.Exception -> L9b
            java.lang.String r0 = r10.f302c     // Catch: java.lang.Throwable -> L98 java.lang.Exception -> L9b
            java.lang.String[] r5 = new java.lang.String[]{r0}     // Catch: java.lang.Throwable -> L98 java.lang.Exception -> L9b
            r6 = 0
            r3 = 0
            r4 = 0
            android.database.Cursor r1 = r1.query(r2, r3, r4, r5, r6)     // Catch: java.lang.Throwable -> L98 java.lang.Exception -> L9b
            r0 = 1
            r2 = 0
            if (r1 == 0) goto L7b
            com.alipay.sdk.m.m0.d r3 = a(r1)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r7 = r3.a     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r10.a(r7)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            long r4 = r3.f303c     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r10.a(r4)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            int r4 = r3.b     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r10.a(r4)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r4.<init>()     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r5 = r10.f302c     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r4.append(r5)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r5 = " errorCode : "
            r4.append(r5)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            int r10 = r10.d     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r4.append(r10)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r10 = r4.toString()     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            a(r10)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            int r10 = r3.b     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            r3 = 1000(0x3e8, float:1.401E-42)
            if (r10 == r3) goto L8b
            r8.b(r9)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            boolean r10 = r8.a(r9, r2)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            if (r10 != 0) goto L8b
            boolean r9 = r8.a(r9, r0)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r10 = "not support, forceQuery isSupported: "
        L72:
            java.lang.String r9 = java.lang.String.valueOf(r9)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r9 = r10.concat(r9)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            goto L88
        L7b:
            boolean r10 = r8.a(r9, r2)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            if (r10 == 0) goto L8b
            boolean r9 = r8.a(r9, r0)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
            java.lang.String r10 = "forceQuery isSupported : "
            goto L72
        L88:
            a(r9)     // Catch: java.lang.Throwable -> L8f java.lang.Exception -> L93
        L8b:
            if (r1 == 0) goto L8e
            goto Lb7
        L8e:
            return r7
        L8f:
            r0 = move-exception
            r9 = r0
            r7 = r1
            goto Lbc
        L93:
            r0 = move-exception
            r9 = r0
            r10 = r7
            r7 = r1
            goto L9e
        L98:
            r0 = move-exception
            r9 = r0
            goto Lbc
        L9b:
            r0 = move-exception
            r9 = r0
            r10 = r7
        L9e:
            java.lang.StringBuilder r0 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L98
            java.lang.String r1 = "queryId, Exception : "
            r0.<init>(r1)     // Catch: java.lang.Throwable -> L98
            java.lang.String r9 = r9.getMessage()     // Catch: java.lang.Throwable -> L98
            r0.append(r9)     // Catch: java.lang.Throwable -> L98
            java.lang.String r9 = r0.toString()     // Catch: java.lang.Throwable -> L98
            a(r9)     // Catch: java.lang.Throwable -> L98
            if (r7 == 0) goto Lbb
            r1 = r7
            r7 = r10
        Lb7:
            r1.close()
            r10 = r7
        Lbb:
            return r10
        Lbc:
            if (r7 == 0) goto Lc1
            r7.close()
        Lc1:
            throw r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.m.m0.f.b(android.content.Context, com.alipay.sdk.m.m0.a):java.lang.String");
    }

    public final synchronized void b(Context context) {
        if (this.f != null) {
            return;
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("com.meizu.flyme.openid.ACTION_OPEN_ID_CHANGE");
        e eVar = new e();
        this.f = eVar;
        context.registerReceiver(eVar, intentFilter, "com.meizu.flyme.openid.permission.OPEN_ID_CHANGE", null);
    }
}
