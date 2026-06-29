package io.dcloud.sdk.base.dcloud;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.p070c.p072b.p073b.C2493b;
import io.dcloud.sdk.base.dcloud.ADHandler;
import io.dcloud.sdk.base.dcloud.p095k.C2634b;
import io.dcloud.sdk.base.dcloud.p095k.InterfaceC2636d;
import io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a;
import java.io.File;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c */
/* JADX INFO: loaded from: classes.dex */
public class C2625c {

    /* JADX INFO: renamed from: a */
    ADHandler.C2619e f6978a = null;

    /* JADX INFO: renamed from: b */
    private Context f6979b;

    /* JADX INFO: renamed from: c */
    Handler f6980c;

    /* JADX INFO: renamed from: d */
    JSONObject f6981d;

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c$a */
    class a extends Handler {
        a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (message.what != 10000) {
                return;
            }
            C2625c.this.m7310c();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c$b */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            C2625c c2625c = C2625c.this;
            c2625c.f6978a = c2625c.m7298a(c2625c.f6981d);
            ADHandler.C2619e c2619e = C2625c.this.f6978a;
            if (c2619e != null) {
                String strOptString = c2619e.m7276c() != null ? C2625c.this.f6978a.m7276c().optString("ua") : "";
                C2625c c2625c2 = C2625c.this;
                c2625c2.m7306a(c2625c2.f6978a.f6947g, strOptString);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c$c */
    class c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6984a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6985b;

        c(String str, String str2) {
            this.f6984a = str;
            this.f6985b = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            HashMap map = new HashMap();
            if (!TextUtils.isEmpty(this.f6984a) && this.f6984a.equalsIgnoreCase("webview")) {
                map.put(IWebview.USER_AGENT, ADHandler.m7251a("ua-webview"));
            }
            try {
                if (C2476d.m6553a(this.f6985b, (HashMap<String, String>) map, true) != null) {
                    C2625c.this.f6980c.sendEmptyMessage(ADSim.INTISPLSH);
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c$d */
    class d implements Runnable {
        d() {
        }

        @Override // java.lang.Runnable
        public void run() {
            C2625c.this.m7299a();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.c$e */
    class e implements RunnableC2633a.a {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ InterfaceC2636d f6988a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Context f6989b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6990c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6991d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6992e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ String f6993f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ C2634b f6994g;

        e(InterfaceC2636d interfaceC2636d, Context context, String str, String str2, String str3, String str4, C2634b c2634b) {
            this.f6988a = interfaceC2636d;
            this.f6989b = context;
            this.f6990c = str;
            this.f6991d = str2;
            this.f6992e = str3;
            this.f6993f = str4;
            this.f6994g = c2634b;
        }

        @Override // io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a.a
        /* JADX INFO: renamed from: a */
        public void mo7279a(RunnableC2633a runnableC2633a) {
            C2625c.m7308b(this.f6989b, this.f6990c, this.f6991d, this.f6992e, this.f6993f, 32);
            File file = new File(runnableC2633a.m7342b());
            if (file.exists()) {
                file.delete();
            }
            this.f6994g.m7347b(runnableC2633a);
        }

        @Override // io.dcloud.sdk.base.dcloud.p095k.RunnableC2633a.a
        /* JADX INFO: renamed from: b */
        public void mo7280b(RunnableC2633a runnableC2633a) {
            this.f6988a.onCallBack(0, runnableC2633a.m7339a(), null);
            C2625c.m7308b(this.f6989b, this.f6990c, this.f6991d, this.f6992e, this.f6993f, 30);
            File file = new File(runnableC2633a.m7342b());
            if (file.exists()) {
                file.delete();
            }
            this.f6994g.m7347b(runnableC2633a);
        }
    }

    public C2625c(Context context, JSONObject jSONObject) {
        this.f6980c = null;
        this.f6981d = jSONObject;
        this.f6979b = context;
        this.f6980c = new a(context.getMainLooper());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m7310c() {
        ADHandler.m7262a("adh", "ADSim---view");
        Context context = this.f6979b;
        ADHandler.m7269c(context, this.f6978a, ADHandler.m7250a(context, "adid"));
        m7307b();
    }

    /* JADX INFO: renamed from: d */
    public void m7311d() {
        this.f6980c.postDelayed(new b(), m7296a(250, 350));
    }

    /* JADX INFO: renamed from: b */
    private void m7307b() {
        if (this.f6978a.m7277d()) {
            this.f6980c.postDelayed(new d(), m7296a(800, AMapException.CODE_AMAP_SERVICE_TABLEID_NOT_EXIST));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7306a(String str, String str2) {
        C2478f.m6557a().m6558a(new c(str2, str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m7308b(final Context context, final String str, final String str2, final String str3, final String str4, final int i) {
        C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.sdk.base.dcloud.c$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                C2493b.m6763a(context, str, str2, str3, i, str4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public ADHandler.C2619e m7298a(JSONObject jSONObject) {
        ADHandler.C2619e c2619e = new ADHandler.C2619e();
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        if (jSONObjectOptJSONObject != null) {
            c2619e.f6943c = jSONObject.optString("provider");
            c2619e.f6944d = jSONObject;
            c2619e.f6949i = jSONObject.optInt("es", 0);
            c2619e.f6950j = jSONObject.optInt("ec", 0);
            c2619e.f6947g = jSONObjectOptJSONObject.optString("src");
            c2619e.f6945e = "000";
            c2619e.f6948h = ADHandler.m7251a("appid");
        }
        return c2619e;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7299a() {
        ADHandler.m7262a("adh", "ADSim---click");
        Context context = this.f6979b;
        ADHandler.m7255a(context, this.f6978a, ADHandler.m7250a(context, "adid"));
    }

    /* JADX INFO: renamed from: a */
    public static int m7296a(int i, int i2) {
        double d2 = i;
        double dRandom = Math.random();
        double d3 = (i2 - i) + 1;
        Double.isNaN(d3);
        Double.isNaN(d2);
        return (int) (d2 + (dRandom * d3));
    }

    /* JADX INFO: renamed from: a */
    public static void m7300a(Context context, String str) {
        new C2626d(context).m7313a(str);
    }

    /* JADX INFO: renamed from: a */
    public static void m7303a(Context context, String str, String str2, String str3, String str4, String str5, InterfaceC2636d interfaceC2636d, String str6, String str7) {
        m7308b(context, str, str2, str3, str7, 29);
        C2634b c2634bM7344a = C2634b.m7344a(context.getApplicationContext());
        String absolutePath = context.getExternalFilesDir(null).getAbsolutePath();
        StringBuilder sb = new StringBuilder();
        sb.append(absolutePath);
        sb.append(absolutePath.endsWith("/") ? "" : "/");
        String str8 = sb.toString() + "/Download/ADSIM-INFO.io";
        File file = new File(str8);
        if (file.exists()) {
            file.delete();
        }
        for (RunnableC2633a runnableC2633a : c2634bM7344a.m7345a()) {
            if (runnableC2633a.m7343c().equals(str4)) {
                c2634bM7344a.m7347b(runnableC2633a);
            }
        }
        RunnableC2633a runnableC2633a2 = new RunnableC2633a();
        runnableC2633a2.m7340a(context, str4, str8);
        runnableC2633a2.m7341a(new e(interfaceC2636d, context, str, str2, str3, str7, c2634bM7344a));
        c2634bM7344a.m7346a(runnableC2633a2);
    }
}
