package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.col.p1093sl.C0717ii;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fz */
/* JADX INFO: compiled from: ManifestConfig.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0653fz {

    /* JADX INFO: renamed from: a */
    public static C0728it f1042a;

    /* JADX INFO: renamed from: b */
    private static C0653fz f1043b;

    /* JADX INFO: renamed from: c */
    private static Context f1044c;

    /* JADX INFO: renamed from: d */
    private a f1045d;

    /* JADX INFO: renamed from: e */
    private HandlerThread f1046e = new HandlerThread("manifestThread") { // from class: com.amap.api.col.3sl.fz.1
        @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
        public final void run() {
            Thread.currentThread().setName("ManifestConfigThread");
            C0728it c0728itM1895a = C0643fp.m1895a(false);
            C0653fz.m2036c(C0653fz.f1044c);
            C0717ii.m2426a(C0653fz.f1044c, c0728itM1895a, "11K;001;184;185", new C0717ii.a() { // from class: com.amap.api.col.3sl.fz.1.1
                @Override // com.amap.api.col.p1093sl.C0717ii.a
                /* JADX INFO: renamed from: a */
                public final void mo2039a(C0717ii.b bVar) {
                    a aVar;
                    JSONObject jSONObjectOptJSONObject;
                    JSONObject jSONObjectOptJSONObject2;
                    Message message = new Message();
                    if (bVar != null) {
                        try {
                            if (bVar.f1512g != null) {
                                message.obj = new C0655ga(bVar.f1512g.f1516b, bVar.f1512g.f1515a);
                            }
                        } catch (Throwable th) {
                            try {
                                C0644fq.m1911a(th, "ManifestConfig", "run");
                                if (aVar == null) {
                                    return;
                                }
                            } finally {
                                message.what = 3;
                                if (C0653fz.this.f1045d != null) {
                                    C0653fz.this.f1045d.sendMessage(message);
                                }
                            }
                        }
                    }
                    if (bVar != null && bVar.f1511f != null && (jSONObjectOptJSONObject2 = bVar.f1511f.optJSONObject("184")) != null) {
                        C0653fz.m2038d(jSONObjectOptJSONObject2);
                        C0679gy.m2179a(C0653fz.f1044c, "amap_search", "cache_control", jSONObjectOptJSONObject2.toString());
                    }
                    if (bVar != null && bVar.f1511f != null && (jSONObjectOptJSONObject = bVar.f1511f.optJSONObject("185")) != null) {
                        C0653fz.m2037c(jSONObjectOptJSONObject);
                        C0679gy.m2179a(C0653fz.f1044c, "amap_search", "parm_control", jSONObjectOptJSONObject.toString());
                    }
                    message.what = 3;
                    if (C0653fz.this.f1045d == null) {
                    }
                }
            });
            try {
                Thread.sleep(10000L);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static void m2036c(Context context) {
        try {
            String str = (String) C0679gy.m2180b(context, "amap_search", "cache_control", "");
            if (!TextUtils.isEmpty(str)) {
                m2038d(new JSONObject(str));
            }
            String str2 = (String) C0679gy.m2180b(context, "amap_search", "parm_control", "");
            if (TextUtils.isEmpty(str2)) {
                return;
            }
            m2037c(new JSONObject(str2));
        } catch (Throwable th) {
            C0644fq.m1911a(th, "ManifestConfig", "ManifestConfig-readAuthFromCache");
        }
    }

    private C0653fz(Context context) {
        f1044c = context;
        f1042a = C0643fp.m1895a(false);
        try {
            m2033b();
            this.f1045d = new a(Looper.getMainLooper());
            this.f1046e.start();
        } catch (Throwable th) {
            C0644fq.m1911a(th, "ManifestConfig", "ManifestConfig");
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m2033b() {
        C0669go.m2113a();
    }

    /* JADX INFO: renamed from: a */
    public static C0653fz m2029a(Context context) {
        if (f1043b == null) {
            f1043b = new C0653fz(context);
        }
        return f1043b;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static void m2037c(JSONObject jSONObject) {
        if (jSONObject != null) {
            try {
                boolean zM2441a = C0717ii.m2441a(jSONObject.optString("passAreaAble"), true);
                boolean zM2441a2 = C0717ii.m2441a(jSONObject.optString("truckAble"), true);
                boolean zM2441a3 = C0717ii.m2441a(jSONObject.optString("poiPageAble"), true);
                boolean zM2441a4 = C0717ii.m2441a(jSONObject.optString("rideAble"), true);
                boolean zM2441a5 = C0717ii.m2441a(jSONObject.optString("walkAble"), true);
                boolean zM2441a6 = C0717ii.m2441a(jSONObject.optString("passPointAble"), true);
                boolean zM2441a7 = C0717ii.m2441a(jSONObject.optString("keyWordLenAble"), true);
                int iOptInt = jSONObject.optInt("poiPageMaxSize", 25);
                int iOptInt2 = jSONObject.optInt("passAreaMaxCount", 100);
                int iOptInt3 = jSONObject.optInt("walkMaxLength", 100);
                int iOptInt4 = jSONObject.optInt("passPointMaxCount", 6);
                int iOptInt5 = jSONObject.optInt("poiPageMaxNum", 100);
                int iOptInt6 = jSONObject.optInt("truckMaxLength", 5000);
                int iOptInt7 = jSONObject.optInt("rideMaxLength", 1200);
                int iOptInt8 = jSONObject.optInt("passAreaMaxArea", 100000000);
                int iOptInt9 = jSONObject.optInt("passAreaPointCount", 16);
                int iOptInt10 = jSONObject.optInt("keyWordLenMaxNum", 100);
                C0673gs.m2143a().m2151a(zM2441a);
                C0673gs.m2143a().m2156c(iOptInt2);
                C0673gs.m2143a().m2168i(iOptInt8);
                C0673gs.m2143a().m2169j(iOptInt9);
                C0673gs.m2143a().m2155b(zM2441a2);
                C0673gs.m2143a().m2165g(iOptInt6);
                C0673gs.m2143a().m2158c(zM2441a3);
                C0673gs.m2143a().m2163f(iOptInt5);
                C0673gs.m2143a().m2145a(iOptInt);
                C0673gs.m2143a().m2152b(iOptInt10);
                C0673gs.m2143a().m2166g(zM2441a7);
                C0673gs.m2143a().m2160d(zM2441a4);
                C0673gs.m2143a().m2167h(iOptInt7);
                C0673gs.m2143a().m2162e(zM2441a5);
                C0673gs.m2143a().m2159d(iOptInt3);
                C0673gs.m2143a().m2164f(zM2441a6);
                C0673gs.m2143a().m2161e(iOptInt4);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public static void m2038d(JSONObject jSONObject) {
        if (jSONObject != null) {
            try {
                if (jSONObject.has("able")) {
                    C0670gp.a aVarM2030a = m2030a(jSONObject, true, (C0670gp.a) null);
                    C0670gp.m2114a().m2117a(aVarM2030a);
                    if (aVarM2030a.m2126a()) {
                        m2031a("regeo", jSONObject, aVarM2030a);
                        m2031a("geo", jSONObject, aVarM2030a);
                        m2031a("placeText", jSONObject, aVarM2030a);
                        m2031a("placeAround", jSONObject, aVarM2030a);
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2031a(String str, JSONObject jSONObject, C0670gp.a aVar) {
        if (jSONObject != null && jSONObject.has(str)) {
            C0670gp.m2114a().m2119a(str, m2030a(jSONObject.optJSONObject(str), false, aVar));
        }
    }

    /* JADX INFO: renamed from: a */
    private static C0670gp.a m2030a(JSONObject jSONObject, boolean z, C0670gp.a aVar) {
        boolean zOptBoolean;
        C0670gp.a aVar2 = null;
        if (jSONObject == null) {
            return null;
        }
        try {
            C0670gp.a aVar3 = new C0670gp.a();
            try {
                if (z) {
                    zOptBoolean = C0717ii.m2441a(jSONObject.optString("able"), aVar == null || aVar.m2126a());
                } else {
                    zOptBoolean = jSONObject.optBoolean("able", aVar == null || aVar.m2126a());
                }
                int iOptInt = jSONObject.optInt("timeoffset", aVar != null ? (int) aVar.m2127b() : 86400);
                int iOptInt2 = jSONObject.optInt("num", aVar != null ? aVar.m2128c() : 10);
                double dOptDouble = jSONObject.optDouble("limitDistance", aVar != null ? aVar.m2129d() : 0.0d);
                aVar3.m2125a(zOptBoolean);
                aVar3.m2124a(iOptInt);
                aVar3.m2123a(iOptInt2);
                aVar3.m2122a(dOptDouble);
                return aVar3;
            } catch (Throwable th) {
                th = th;
                aVar2 = aVar3;
                th.printStackTrace();
                return aVar2;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.fz$a */
    /* JADX INFO: compiled from: ManifestConfig.java */
    class a extends Handler {

        /* JADX INFO: renamed from: a */
        String f1049a;

        public a(Looper looper) {
            super(looper);
            this.f1049a = "handleMessage";
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message != null && message.what == 3) {
                try {
                    C0655ga c0655ga = (C0655ga) message.obj;
                    if (c0655ga == null) {
                        c0655ga = new C0655ga(false, false);
                    }
                    C0759jx.m2885a(C0653fz.f1044c, C0643fp.m1895a(c0655ga.m2069a()));
                    C0653fz.f1042a = C0643fp.m1895a(c0655ga.m2069a());
                } catch (Throwable th) {
                    C0644fq.m1911a(th, "ManifestConfig", this.f1049a);
                }
            }
        }
    }
}
