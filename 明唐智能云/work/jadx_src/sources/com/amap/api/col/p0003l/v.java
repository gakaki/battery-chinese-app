package com.amap.api.col.p0003l;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import java.lang.ref.WeakReference;
import java.util.Hashtable;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AuthTerrainTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class v {
    private Context a;
    private WeakReference<IAMapDelegate> b;
    private HandlerThread c;
    private Handler d;
    private a e;
    private final Runnable f = new Runnable() { // from class: com.amap.api.col.3l.v.1
        @Override // java.lang.Runnable
        public final void run() {
            if (v.this.e == null) {
                v vVar = v.this;
                vVar.e = new a(vVar.a, v.this);
            }
            dv.a().a(v.this.e);
        }
    };
    private final Runnable g = new Runnable() { // from class: com.amap.api.col.3l.v.2
        @Override // java.lang.Runnable
        public final void run() {
            IAMapDelegate iAMapDelegate = (IAMapDelegate) v.this.b.get();
            if (iAMapDelegate != null) {
                iAMapDelegate.setTerrainAuth(false);
            }
            dd.a(v.this.a, "地形图鉴权失败，当前key没有地形图的使用权限，地形图，将不会呈现！");
        }
    };

    public v(Context context, IAMapDelegate iAMapDelegate) {
        this.a = context.getApplicationContext();
        this.b = new WeakReference<>(iAMapDelegate);
        b();
    }

    private void b() {
        if (this.c == null) {
            HandlerThread handlerThread = new HandlerThread("terrain_auth");
            this.c = handlerThread;
            handlerThread.start();
            this.d = new Handler(this.c.getLooper());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        Handler handler = this.d;
        if (handler != null) {
            handler.postDelayed(this.g, 1000L);
        }
    }

    public final void a(long j) {
        Handler handler = this.d;
        if (handler != null) {
            handler.postDelayed(this.f, j);
        }
    }

    public final void a() {
        Handler handler = this.d;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
            this.d = null;
        }
        HandlerThread handlerThread = this.c;
        if (handlerThread != null) {
            handlerThread.quitSafely();
            this.c = null;
        }
    }

    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class a extends je {
        private Context a;
        private v b;
        private b c;

        public a(Context context, v vVar) {
            this.a = context;
            this.b = vVar;
            this.c = new b(context, "");
        }

        @Override // com.amap.api.col.p0003l.je
        public final void runTask() {
            try {
                c cVarD = this.c.d();
                if (cVarD == null) {
                    this.b.a(30000L);
                } else {
                    if (cVarD.d) {
                        return;
                    }
                    this.b.c();
                }
            } catch (fa e) {
                e.printStackTrace();
                this.b.a(30000L);
            }
        }
    }

    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class c {
        public String a;
        public String b;
        public String c;
        public boolean d;

        private c() {
            this.d = false;
        }

        /* synthetic */ c(byte b) {
            this();
        }
    }

    /* JADX INFO: compiled from: AuthTerrainTask.java */
    private static class b extends fb<String, c> {
        private boolean f;

        @Override // com.amap.api.col.p0003l.fb
        protected final String c() {
            return null;
        }

        @Override // com.amap.api.col.p0003l.id
        public final boolean isSupportIPV6() {
            return true;
        }

        @Override // com.amap.api.col.p0003l.fb
        protected final /* synthetic */ c a(String str) throws fa {
            return b(str);
        }

        @Override // com.amap.api.col.p0003l.fb
        protected final /* synthetic */ c a(byte[] bArr) throws fa {
            return b(bArr);
        }

        public b(Context context, String str) {
            super(context, str);
            this.f = true;
            this.d = "/rest/feedback/terrain";
            this.isPostFlag = false;
            this.f = true;
        }

        private static c b(byte[] bArr) throws fa {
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
            return b(str);
        }

        private static c b(String str) throws fa {
            try {
                JSONObject jSONObject = new JSONObject(str);
                String strOptString = jSONObject.optString("info");
                String strOptString2 = jSONObject.optString("infocode");
                String strOptString3 = jSONObject.optString(NotificationCompat.CATEGORY_STATUS);
                boolean z = false;
                z = false;
                c cVar = new c(z ? (byte) 1 : (byte) 0);
                cVar.a = strOptString;
                cVar.b = strOptString2;
                cVar.c = strOptString3;
                if (!TextUtils.isEmpty(strOptString2) && TextUtils.equals(strOptString2, "10000")) {
                    z = true;
                }
                cVar.d = z;
                return cVar;
            } catch (JSONException e) {
                e.printStackTrace();
                return null;
            }
        }

        @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
        public final Map<String, String> getParams() {
            Hashtable hashtable = new Hashtable(16);
            hashtable.put("key", fj.f(this.c));
            if (this.f) {
                hashtable.put("pname", "3dmap");
            }
            String strA = fl.a();
            String strA2 = fl.a(this.c, strA, fv.b(hashtable));
            hashtable.put("ts", strA);
            hashtable.put("scode", strA2);
            return hashtable;
        }

        @Override // com.amap.api.col.p0003l.id
        public final String getURL() {
            return "http://restsdk.amap.com" + this.d;
        }

        @Override // com.amap.api.col.p0003l.id
        public final String getIPV6URL() {
            return dx.a(getURL());
        }
    }
}
