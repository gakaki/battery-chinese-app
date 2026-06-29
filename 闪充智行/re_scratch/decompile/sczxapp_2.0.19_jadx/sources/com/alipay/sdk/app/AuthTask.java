package com.alipay.sdk.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import com.alipay.sdk.R;
import com.alipay.sdk.m.o.b;
import com.alipay.sdk.m.w.a;
import com.alipay.sdk.m.w.b;
import com.alipay.sdk.m.y.i;
import com.alipay.sdk.m.y.m;
import com.alipay.sdk.m.y.o;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AuthTask {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f266c = i.class;
    public Activity a;
    public com.alipay.sdk.m.b0.a b;

    public class a implements i.f {
        public a() {
        }

        @Override // com.alipay.sdk.m.y.i.f
        public void a() {
            AuthTask.this.a();
        }

        @Override // com.alipay.sdk.m.y.i.f
        public void b() {
        }
    }

    public AuthTask(Activity activity) {
        this.a = activity;
        b.c().a(this.a);
        this.b = new com.alipay.sdk.m.b0.a(activity, this.a.getString(R.string.loading_go_auth));
    }

    public synchronized String auth(String str, boolean z) {
        return innerAuth(new com.alipay.sdk.m.w.a(this.a, str, com.alipay.sdk.m.m.b.n), str, z);
    }

    public synchronized Map<String, String> authV2(String str, boolean z) {
        com.alipay.sdk.m.w.a aVar;
        aVar = new com.alipay.sdk.m.w.a(this.a, str, "authV2");
        return m.a(aVar, innerAuth(aVar, str, z));
    }

    public final i.f b() {
        return new a();
    }

    public final void c() {
        com.alipay.sdk.m.b0.a aVar = this.b;
        if (aVar != null) {
            aVar.d();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x00bd A[Catch: all -> 0x012e, PHI: r10
      0x00bd: PHI (r10v11 java.lang.String) = (r10v2 java.lang.String), (r10v13 java.lang.String) binds: [B:17:0x00bb, B:10:0x006c] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {, blocks: (B:5:0x0009, B:6:0x000c, B:9:0x0026, B:19:0x00c6, B:18:0x00bd, B:22:0x00d2, B:24:0x011a, B:25:0x0123, B:26:0x012d, B:16:0x0075, B:8:0x0020, B:15:0x0072), top: B:30:0x0009, inners: #1, #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized java.lang.String innerAuth(com.alipay.sdk.m.w.a r8, java.lang.String r9, boolean r10) {
        /*
            Method dump skipped, instruction units count: 305
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.AuthTask.innerAuth(com.alipay.sdk.m.w.a, java.lang.String, boolean):java.lang.String");
    }

    public final void a() {
        com.alipay.sdk.m.b0.a aVar = this.b;
        if (aVar != null) {
            aVar.a();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x006d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String b(android.app.Activity r4, java.lang.String r5, com.alipay.sdk.m.w.a r6) {
        /*
            r3 = this;
            r3.c()
            r0 = 0
            com.alipay.sdk.m.u.a r1 = new com.alipay.sdk.m.u.a     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            r1.<init>()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            com.alipay.sdk.m.t.b r4 = r1.a(r6, r4, r5)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            org.json.JSONObject r4 = r4.c()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            java.lang.String r5 = "form"
            org.json.JSONObject r4 = r4.optJSONObject(r5)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            java.lang.String r5 = "onload"
            org.json.JSONObject r4 = r4.optJSONObject(r5)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            java.util.List r4 = com.alipay.sdk.m.v.b.a(r4)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            r3.a()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            r5 = 0
        L25:
            int r1 = r4.size()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            if (r5 >= r1) goto L4a
            java.lang.Object r1 = r4.get(r5)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            com.alipay.sdk.m.v.b r1 = (com.alipay.sdk.m.v.b) r1     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            com.alipay.sdk.m.v.a r1 = r1.a()     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            com.alipay.sdk.m.v.a r2 = com.alipay.sdk.m.v.a.WapPay     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            if (r1 != r2) goto L47
            java.lang.Object r4 = r4.get(r5)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            com.alipay.sdk.m.v.b r4 = (com.alipay.sdk.m.v.b) r4     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            java.lang.String r4 = r3.a(r6, r4)     // Catch: java.lang.Throwable -> L4e java.io.IOException -> L57
            r3.a()
            return r4
        L47:
            int r5 = r5 + 1
            goto L25
        L4a:
            r3.a()
            goto L6b
        L4e:
            r4 = move-exception
            java.lang.String r5 = "biz"
            java.lang.String r1 = "H5AuthDataAnalysisError"
            com.alipay.sdk.m.m.a.a(r6, r5, r1, r4)     // Catch: java.lang.Throwable -> L86
            goto L68
        L57:
            r4 = move-exception
            com.alipay.sdk.m.l.c r5 = com.alipay.sdk.m.l.c.NETWORK_ERROR     // Catch: java.lang.Throwable -> L86
            int r5 = r5.b()     // Catch: java.lang.Throwable -> L86
            com.alipay.sdk.m.l.c r5 = com.alipay.sdk.m.l.c.a(r5)     // Catch: java.lang.Throwable -> L86
            java.lang.String r0 = "net"
            com.alipay.sdk.m.m.a.a(r6, r0, r4)     // Catch: java.lang.Throwable -> L86
            r0 = r5
        L68:
            r3.a()
        L6b:
            if (r0 != 0) goto L77
            com.alipay.sdk.m.l.c r4 = com.alipay.sdk.m.l.c.FAILED
            int r4 = r4.b()
            com.alipay.sdk.m.l.c r0 = com.alipay.sdk.m.l.c.a(r4)
        L77:
            int r4 = r0.b()
            java.lang.String r5 = r0.a()
            java.lang.String r6 = ""
            java.lang.String r4 = com.alipay.sdk.m.l.b.a(r4, r5, r6)
            return r4
        L86:
            r4 = move-exception
            r3.a()
            throw r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alipay.sdk.app.AuthTask.b(android.app.Activity, java.lang.String, com.alipay.sdk.m.w.a):java.lang.String");
    }

    public final String a(Activity activity, String str, com.alipay.sdk.m.w.a aVar) {
        String strA = aVar.a(str);
        List<b.C0025b> listM = com.alipay.sdk.m.o.b.i().m();
        if (!com.alipay.sdk.m.o.b.i().g || listM == null) {
            listM = com.alipay.sdk.m.l.a.d;
        }
        if (o.a(aVar, (Context) this.a, listM, true)) {
            i iVar = new i(activity, aVar, b());
            String strA2 = iVar.a(strA, false);
            iVar.a();
            if (!TextUtils.equals(strA2, "failed") && !TextUtils.equals(strA2, i.k)) {
                return TextUtils.isEmpty(strA2) ? com.alipay.sdk.m.l.b.a() : strA2;
            }
            com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.i0);
            return b(activity, strA, aVar);
        }
        com.alipay.sdk.m.m.a.a(aVar, com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.j0);
        return b(activity, strA, aVar);
    }

    public final String a(com.alipay.sdk.m.w.a aVar, com.alipay.sdk.m.v.b bVar) {
        String[] strArrC = bVar.c();
        Bundle bundle = new Bundle();
        bundle.putString("url", strArrC[0]);
        Intent intent = new Intent(this.a, (Class<?>) H5AuthActivity.class);
        intent.putExtras(bundle);
        a.C0037a.a(aVar, intent);
        this.a.startActivity(intent);
        Object obj = f266c;
        synchronized (obj) {
            try {
                obj.wait();
            } catch (InterruptedException unused) {
                return com.alipay.sdk.m.l.b.a();
            }
        }
        String strD = com.alipay.sdk.m.l.b.d();
        return TextUtils.isEmpty(strD) ? com.alipay.sdk.m.l.b.a() : strD;
    }
}
