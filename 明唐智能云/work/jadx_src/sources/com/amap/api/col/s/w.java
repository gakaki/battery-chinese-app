package com.amap.api.col.s;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.amap.api.col.s.am;
import com.amap.api.col.s.bx;
import com.amap.api.services.core.AMapException;
import com.huawei.hms.push.constant.RemoteMessageConst;
import org.json.JSONObject;

/* JADX INFO: compiled from: ManifestConfig.java */
/* JADX INFO: loaded from: classes.dex */
public final class w {
    public static ch a;
    private static w b;
    private static Context c;
    private a d;
    private HandlerThread e = new HandlerThread("manifestThread") { // from class: com.amap.api.col.s.w.1
        @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
        public final void run() {
            Thread.currentThread().setName("ManifestConfigThread");
            ch chVarA = m.a(false);
            w.c(w.c);
            bx.a(w.c, chVarA, "11K;001;184;185", new bx.a() { // from class: com.amap.api.col.s.w.1.1
                @Override // com.amap.api.col.s.bx.a
                public final void a(bx.b bVar) {
                    a aVar;
                    JSONObject jSONObjectOptJSONObject;
                    JSONObject jSONObjectOptJSONObject2;
                    Message message = new Message();
                    if (bVar != null) {
                        try {
                            if (bVar.g != null) {
                                message.obj = new x(bVar.g.b, bVar.g.a);
                            }
                        } catch (Throwable th) {
                            try {
                                n.a(th, "ManifestConfig", "run");
                                if (aVar == null) {
                                    return;
                                }
                            } finally {
                                message.what = 3;
                                if (w.this.d != null) {
                                    w.this.d.sendMessage(message);
                                }
                            }
                        }
                    }
                    if (bVar != null && bVar.f != null && (jSONObjectOptJSONObject2 = bVar.f.optJSONObject("184")) != null) {
                        w.d(jSONObjectOptJSONObject2);
                        av.a(w.c, "amap_search", "cache_control", jSONObjectOptJSONObject2.toString());
                    }
                    if (bVar != null && bVar.f != null && (jSONObjectOptJSONObject = bVar.f.optJSONObject("185")) != null) {
                        w.c(jSONObjectOptJSONObject);
                        av.a(w.c, "amap_search", "parm_control", jSONObjectOptJSONObject.toString());
                    }
                    message.what = 3;
                    if (w.this.d == null) {
                    }
                }
            });
            try {
                Thread.sleep(com.heytap.mcssdk.constant.a.q);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(Context context) {
        try {
            String str = (String) av.b(context, "amap_search", "cache_control", "");
            if (!TextUtils.isEmpty(str)) {
                d(new JSONObject(str));
            }
            String str2 = (String) av.b(context, "amap_search", "parm_control", "");
            if (TextUtils.isEmpty(str2)) {
                return;
            }
            c(new JSONObject(str2));
        } catch (Throwable th) {
            n.a(th, "ManifestConfig", "ManifestConfig-readAuthFromCache");
        }
    }

    private w(Context context) {
        c = context;
        a = m.a(false);
        try {
            b();
            this.d = new a(Looper.getMainLooper());
            this.e.start();
        } catch (Throwable th) {
            n.a(th, "ManifestConfig", "ManifestConfig");
        }
    }

    private static void b() {
        al.a();
    }

    public static w a(Context context) {
        if (b == null) {
            b = new w(context);
        }
        return b;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(JSONObject jSONObject) {
        if (jSONObject != null) {
            try {
                boolean zA = bx.a(jSONObject.optString("passAreaAble"), true);
                boolean zA2 = bx.a(jSONObject.optString("truckAble"), true);
                boolean zA3 = bx.a(jSONObject.optString("poiPageAble"), true);
                boolean zA4 = bx.a(jSONObject.optString("rideAble"), true);
                boolean zA5 = bx.a(jSONObject.optString("walkAble"), true);
                boolean zA6 = bx.a(jSONObject.optString("passPointAble"), true);
                boolean zA7 = bx.a(jSONObject.optString("keyWordLenAble"), true);
                int iOptInt = jSONObject.optInt("poiPageMaxSize", 25);
                int iOptInt2 = jSONObject.optInt("passAreaMaxCount", 100);
                int iOptInt3 = jSONObject.optInt("walkMaxLength", 100);
                int iOptInt4 = jSONObject.optInt("passPointMaxCount", 6);
                int iOptInt5 = jSONObject.optInt("poiPageMaxNum", 100);
                int iOptInt6 = jSONObject.optInt("truckMaxLength", 5000);
                int iOptInt7 = jSONObject.optInt("rideMaxLength", AMapException.CODE_AMAP_SERVICE_INVALID_PARAMS);
                int iOptInt8 = jSONObject.optInt("passAreaMaxArea", 100000000);
                int iOptInt9 = jSONObject.optInt("passAreaPointCount", 16);
                int iOptInt10 = jSONObject.optInt("keyWordLenMaxNum", 100);
                ap.a().a(zA);
                ap.a().c(iOptInt2);
                ap.a().i(iOptInt8);
                ap.a().j(iOptInt9);
                ap.a().b(zA2);
                ap.a().g(iOptInt6);
                ap.a().c(zA3);
                ap.a().f(iOptInt5);
                ap.a().a(iOptInt);
                ap.a().b(iOptInt10);
                ap.a().g(zA7);
                ap.a().d(zA4);
                ap.a().h(iOptInt7);
                ap.a().e(zA5);
                ap.a().d(iOptInt3);
                ap.a().f(zA6);
                ap.a().e(iOptInt4);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void d(JSONObject jSONObject) {
        if (jSONObject != null) {
            try {
                if (jSONObject.has("able")) {
                    am.a aVarA = a(jSONObject, true, (am.a) null);
                    am.a().a(aVarA);
                    if (aVarA.a()) {
                        a("regeo", jSONObject, aVarA);
                        a("geo", jSONObject, aVarA);
                        a("placeText", jSONObject, aVarA);
                        a("placeAround", jSONObject, aVarA);
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    private static void a(String str, JSONObject jSONObject, am.a aVar) {
        if (jSONObject != null && jSONObject.has(str)) {
            am.a().a(str, a(jSONObject.optJSONObject(str), false, aVar));
        }
    }

    private static am.a a(JSONObject jSONObject, boolean z, am.a aVar) {
        boolean zOptBoolean;
        am.a aVar2 = null;
        if (jSONObject == null) {
            return null;
        }
        try {
            am.a aVar3 = new am.a();
            try {
                if (z) {
                    zOptBoolean = bx.a(jSONObject.optString("able"), aVar == null || aVar.a());
                } else {
                    zOptBoolean = jSONObject.optBoolean("able", aVar == null || aVar.a());
                }
                int iOptInt = jSONObject.optInt("timeoffset", aVar != null ? (int) aVar.b() : RemoteMessageConst.DEFAULT_TTL);
                int iOptInt2 = jSONObject.optInt("num", aVar != null ? aVar.c() : 10);
                double dOptDouble = jSONObject.optDouble("limitDistance", aVar != null ? aVar.d() : 0.0d);
                aVar3.a(zOptBoolean);
                aVar3.a(iOptInt);
                aVar3.a(iOptInt2);
                aVar3.a(dOptDouble);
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

    /* JADX INFO: compiled from: ManifestConfig.java */
    class a extends Handler {
        String a;

        public a(Looper looper) {
            super(looper);
            this.a = "handleMessage";
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message != null && message.what == 3) {
                try {
                    x xVar = (x) message.obj;
                    if (xVar == null) {
                        xVar = new x(false, false);
                    }
                    df.a(w.c, m.a(xVar.a()));
                    w.a = m.a(xVar.a());
                } catch (Throwable th) {
                    n.a(th, "ManifestConfig", this.a);
                }
            }
        }
    }
}
