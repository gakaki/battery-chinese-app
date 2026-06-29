package com.g.gysdk.a;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.ae;
import com.g.gysdk.a.aq;
import com.g.gysdk.a.as;
import io.dcloud.common.util.net.NetCheckReceiver;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class e {
    private static final AtomicInteger a = new AtomicInteger(0);
    private static boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile com.g.gysdk.b f440c;

    static abstract class a extends BroadcastReceiver {
        final Context d;

        a(Context context) {
            this.d = context;
        }

        void a() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(NetCheckReceiver.netACTION);
            this.d.registerReceiver(this, intentFilter);
        }

        protected abstract void a(Context context);

        void b() {
            this.d.unregisterReceiver(this);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent != null && NetCheckReceiver.netACTION.equals(intent.getAction()) && aw.b(context)) {
                try {
                    a(context);
                } catch (Throwable th) {
                    try {
                        ap.e("NetworkBroadcastReceiver", th);
                    } finally {
                        b();
                    }
                }
            }
        }
    }

    public static com.g.gysdk.b a() {
        return f440c;
    }

    private static void a(ae.c cVar, boolean z) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("a", d.e);
            jSONObject.put("b", System.currentTimeMillis());
            jSONObject.put("c", d.g);
            jSONObject.put("d", cVar.a());
            jSONObject.put("e", b || !z);
            if (TextUtils.isEmpty(d.h)) {
                d.h = cVar.a();
            }
        } catch (Throwable th) {
            ap.e(th);
        }
        h.a().a(1, jSONObject.toString());
        t.a().a("register", cVar.h(), cVar.b(), cVar.d(), cVar.c());
    }

    public static int b() {
        return a.get();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static com.g.gysdk.b b(boolean z) {
        ae.c cVarA = ae.a(z);
        int iE = cVarA != null ? cVarA.e() : -1;
        if (iE != 1000) {
            if (iE == 40004) {
                return new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, GyErrorCode.APPID_INVALID, cVarA.g());
            }
            if (iE != 29001 && iE != 29002) {
                return new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, GyErrorCode.SERVER_RETURN_ERROR, cVarA != null ? cVarA.g() : "注册网络请求错误");
            }
        }
        a(cVarA, z);
        return new com.g.gysdk.b(GyCode.SUCCESS, GyErrorCode.SUCCESS, "注册成功");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final as asVar, final int i, final boolean z, final long j) {
        aq.a(aq.b.Work, new Runnable() { // from class: com.g.gysdk.a.e.2
            @Override // java.lang.Runnable
            public void run() {
                int i2;
                try {
                    ap.a("checkRegister retryCount=" + i);
                    com.g.gysdk.b bVarB = e.b(z);
                    if (bVarB.g() == GyErrorCode.SERVER_RETURN_ERROR && (i2 = i) > 0) {
                        e.b(asVar, i2 - 1, z, j);
                        return;
                    }
                    if (bVarB.a()) {
                        asVar.a((Object) true);
                        ap.a("checkRegister http success");
                    } else {
                        asVar.a(bVarB);
                        ap.c("checkRegister http failed, response: " + bVarB);
                    }
                } catch (Throwable th) {
                    asVar.a(com.g.gysdk.b.a(GyCode.UNKNOWN_ERROR, th));
                    ap.e("checkRegister http error :" + th);
                }
            }
        }, ((long) (2 - i)) * 100);
    }

    public static void c() {
        if (!a.compareAndSet(0, 1)) {
            ap.c("checkRegister already done");
        } else {
            final long jCurrentTimeMillis = System.currentTimeMillis();
            as.b("register").a(new as.b() { // from class: com.g.gysdk.a.e.1
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    ap.a("checkRegister start");
                    int iH = e.h();
                    if (iH == 1) {
                        ap.a("checkRegister success and not expired");
                        asVar.a((Object) true);
                        if (e.b) {
                            return;
                        }
                    } else if (iH == 2) {
                        ap.a("checkRegister success but expired");
                        asVar.a((Object) true);
                    }
                    Context contextC = d.c();
                    final boolean z = iH == 0;
                    if (aw.b(contextC)) {
                        ap.a("checkRegister http start because has network");
                        e.b(asVar, 2, z, jCurrentTimeMillis);
                    } else {
                        ap.c("checkRegister http failed because no network");
                        new a(contextC) { // from class: com.g.gysdk.a.e.1.1
                            @Override // com.g.gysdk.a.e.a
                            protected void a(Context context) {
                                ap.a("checkRegister http restart because has network");
                                e.b(asVar, 2, z, jCurrentTimeMillis);
                            }
                        }.a();
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    boolean z = (obj instanceof Boolean) && ((Boolean) obj).booleanValue();
                    e.a.set(z ? 2 : 3);
                    if (z) {
                        ao.a("checkRegister success");
                        t.a().c();
                        return;
                    }
                    if (obj instanceof com.g.gysdk.b) {
                        com.g.gysdk.b unused = e.f440c = (com.g.gysdk.b) obj;
                    }
                    StringBuilder sb = new StringBuilder("checkRegister failed, response:");
                    sb.append(e.f440c != null ? e.f440c.toString() : "");
                    ao.c(sb.toString());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int h() {
        try {
            String strA = h.a().a(1);
            if (TextUtils.isEmpty(strA)) {
                return 0;
            }
            JSONObject jSONObject = new JSONObject(strA);
            String string = jSONObject.getString("a");
            String string2 = jSONObject.getString("d");
            b = jSONObject.optBoolean("e", false);
            if (!TextUtils.equals(string, d.e) || TextUtils.isEmpty(string2)) {
                return 0;
            }
            if (TextUtils.isEmpty(d.h)) {
                d.h = string2;
            }
            if (TextUtils.equals(d.g, jSONObject.getString("c")) && TextUtils.equals(d.h, string2)) {
                return System.currentTimeMillis() - jSONObject.getLong("b") > k.c() * 1000 ? 2 : 1;
            }
            return 0;
        } catch (Throwable th) {
            ap.c(th);
            return 0;
        }
    }
}
