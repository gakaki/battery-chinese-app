package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.text.TextUtils;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import io.dcloud.common.DHInterface.IApp;
import java.lang.ref.WeakReference;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.w */
/* JADX INFO: compiled from: AuthTerrainTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0882w {

    /* JADX INFO: renamed from: a */
    private Context f2737a;

    /* JADX INFO: renamed from: b */
    private WeakReference<IAMapDelegate> f2738b;

    /* JADX INFO: renamed from: c */
    private HandlerThread f2739c;

    /* JADX INFO: renamed from: d */
    private Handler f2740d;

    /* JADX INFO: renamed from: e */
    private a f2741e;

    /* JADX INFO: renamed from: f */
    private final Runnable f2742f = new Runnable() { // from class: com.amap.api.col.3sl.w.1
        @Override // java.lang.Runnable
        public final void run() {
            if (C0882w.this.f2741e == null) {
                C0882w c0882w = C0882w.this;
                c0882w.f2741e = new a(c0882w.f2737a, C0882w.this);
            }
            C0596dw.m1505a().m1508a(C0882w.this.f2741e);
        }
    };

    /* JADX INFO: renamed from: g */
    private final Runnable f2743g = new Runnable() { // from class: com.amap.api.col.3sl.w.2
        @Override // java.lang.Runnable
        public final void run() {
            IAMapDelegate iAMapDelegate = (IAMapDelegate) C0882w.this.f2738b.get();
            if (iAMapDelegate != null) {
                iAMapDelegate.setTerrainAuth(false);
            }
            C0578de.m1415a(C0882w.this.f2737a, "地形图鉴权失败，当前key没有地形图的使用权限，地形图，将不会呈现！");
        }
    };

    public C0882w(Context context, IAMapDelegate iAMapDelegate) {
        this.f2737a = context.getApplicationContext();
        this.f2738b = new WeakReference<>(iAMapDelegate);
        m3687b();
    }

    /* JADX INFO: renamed from: b */
    private void m3687b() {
        if (this.f2739c == null) {
            HandlerThread handlerThread = new HandlerThread("terrain_auth");
            this.f2739c = handlerThread;
            handlerThread.start();
            this.f2740d = new Handler(this.f2739c.getLooper());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m3689c() {
        Handler handler = this.f2740d;
        if (handler != null) {
            handler.postDelayed(this.f2743g, 1000L);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3692a(long j) {
        Handler handler = this.f2740d;
        if (handler != null) {
            handler.postDelayed(this.f2742f, j);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3691a() {
        Handler handler = this.f2740d;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
            this.f2740d = null;
        }
        HandlerThread handlerThread = this.f2739c;
        if (handlerThread != null) {
            handlerThread.quitSafely();
            this.f2739c = null;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.w$a */
    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class a extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: a */
        private Context f2746a;

        /* JADX INFO: renamed from: b */
        private C0882w f2747b;

        /* JADX INFO: renamed from: c */
        private b f2748c;

        public a(Context context, C0882w c0882w) {
            this.f2746a = context;
            this.f2747b = c0882w;
            this.f2748c = new b(context, "");
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            try {
                c cVarD = this.f2748c.m2343d();
                if (cVarD == null) {
                    this.f2747b.m3692a(30000L);
                } else {
                    if (cVarD.f2753d) {
                        return;
                    }
                    this.f2747b.m3689c();
                }
            } catch (C0706hy e) {
                e.printStackTrace();
                this.f2747b.m3692a(30000L);
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.w$c */
    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class c {

        /* JADX INFO: renamed from: a */
        public String f2750a;

        /* JADX INFO: renamed from: b */
        public String f2751b;

        /* JADX INFO: renamed from: c */
        public String f2752c;

        /* JADX INFO: renamed from: d */
        public boolean f2753d;

        private c() {
            this.f2753d = false;
        }

        /* synthetic */ c(byte b) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.w$b */
    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class b extends AbstractC0707hz<String, c> {

        /* JADX INFO: renamed from: f */
        private boolean f2749f;

        @Override // com.amap.api.col.p1093sl.AbstractC0707hz
        /* JADX INFO: renamed from: c */
        protected final String mo1273c() {
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final boolean isSupportIPV6() {
            return true;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0707hz
        /* JADX INFO: renamed from: a */
        protected final /* synthetic */ c mo1270a(String str) throws C0706hy {
            return m3693b(str);
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0707hz
        /* JADX INFO: renamed from: a */
        protected final /* synthetic */ c mo1271a(byte[] bArr) throws C0706hy {
            return m3694b(bArr);
        }

        public b(Context context, String str) {
            super(context, str);
            this.f2749f = true;
            this.f1390d = "/rest/feedback/terrain";
            this.isPostFlag = false;
            this.f2749f = true;
        }

        /* JADX INFO: renamed from: b */
        private static c m3694b(byte[] bArr) throws C0706hy {
            String str;
            try {
                str = new String(bArr, "utf-8");
            } catch (Exception e) {
                e.printStackTrace();
                str = null;
            }
            if (str == null || "".equals(str)) {
                return null;
            }
            return m3693b(str);
        }

        /* JADX INFO: renamed from: b */
        private static c m3693b(String str) throws C0706hy {
            try {
                JSONObject jSONObject = new JSONObject(str);
                String strOptString = jSONObject.optString("info");
                String strOptString2 = jSONObject.optString("infocode");
                String strOptString3 = jSONObject.optString("status");
                boolean z = false;
                z = false;
                c cVar = new c(z ? (byte) 1 : (byte) 0);
                cVar.f2750a = strOptString;
                cVar.f2751b = strOptString2;
                cVar.f2752c = strOptString3;
                if (!TextUtils.isEmpty(strOptString2) && TextUtils.equals(strOptString2, "10000")) {
                    z = true;
                }
                cVar.f2753d = z;
                return cVar;
            } catch (JSONException e) {
                e.printStackTrace();
                return null;
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getParams() {
            Hashtable hashtable = new Hashtable(16);
            hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
            if (this.f2749f) {
                hashtable.put("pname", "3dmap");
            }
            String strM2481a = C0719ik.m2481a();
            String strM2483a = C0719ik.m2483a(this.f1389c, strM2481a, C0729iu.m2667b(hashtable));
            hashtable.put("ts", strM2481a);
            hashtable.put("scode", strM2483a);
            return hashtable;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            return "http://restsdk.amap.com" + this.f1390d;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getIPV6URL() {
            return C0598dy.m1535a(getURL());
        }
    }
}
