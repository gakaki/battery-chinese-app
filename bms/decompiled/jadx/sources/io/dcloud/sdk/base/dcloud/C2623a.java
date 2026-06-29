package io.dcloud.sdk.base.dcloud;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.facebook.common.util.UriUtil;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import io.dcloud.p058h.p059a.p064e.C2474b;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.sdk.base.dcloud.ADHandler;
import io.dcloud.sdk.base.dcloud.p095k.InterfaceC2635c;
import java.net.URISyntaxException;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.a */
/* JADX INFO: loaded from: classes.dex */
class C2623a extends ADHandler {

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.a$a */
    class a implements InterfaceC2635c {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ADHandler.C2619e f6960a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Context f6961b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6962c;

        a(ADHandler.C2619e c2619e, Context context, String str) {
            this.f6960a = c2619e;
            this.f6961b = context;
            this.f6962c = str;
        }

        @Override // io.dcloud.sdk.base.dcloud.p095k.InterfaceC2635c
        public Object onCallBack(int i, Object obj) {
            JSONObject jSONObjectOptJSONObject = ((JSONObject) obj).optJSONObject("data");
            String strOptString = jSONObjectOptJSONObject.optString("dstlink");
            String strOptString2 = jSONObjectOptJSONObject.optString("clickid");
            String strOptString3 = this.f6960a.m7275b().optString("tid");
            try {
                this.f6960a.m7276c().put("click_id", strOptString2);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            Context context = this.f6961b;
            ADHandler.C2619e c2619e = this.f6960a;
            C2623a.m7286b(context, c2619e, strOptString, c2619e.f6948h, strOptString3, this.f6962c, c2619e.m7276c());
            if (this.f6960a.m7277d()) {
                return null;
            }
            C2474b.m6536a(this.f6961b);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.a$b */
    class b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ADHandler.C2619e f6963a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ Context f6964b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6965c;

        b(ADHandler.C2619e c2619e, Context context, String str) {
            this.f6963a = c2619e;
            this.f6964b = context;
            this.f6965c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            String strOptString = this.f6963a.m7275b().optString("url");
            String strOptString2 = this.f6963a.m7275b().optString("tid");
            Context context = this.f6964b;
            ADHandler.C2619e c2619e = this.f6963a;
            C2623a.m7286b(context, c2619e, strOptString, c2619e.f6948h, strOptString2, this.f6965c, c2619e.m7276c());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.a$c */
    class c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ JSONArray f6966a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ ADHandler.C2619e f6967b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ Context f6968c;

        c(JSONArray jSONArray, ADHandler.C2619e c2619e, Context context) {
            this.f6966a = jSONArray;
            this.f6967b = c2619e;
            this.f6968c = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f6966a != null) {
                for (int i = 0; i < this.f6966a.length(); i++) {
                    try {
                        JSONObject jSONObjectOptJSONObject = this.f6966a.optJSONObject(i);
                        int iOptInt = jSONObjectOptJSONObject.optInt("template_type");
                        JSONObject jSONObjectM7276c = this.f6967b.m7276c();
                        boolean z = jSONObjectM7276c.has("ua") && jSONObjectM7276c.optString("ua").equalsIgnoreCase("webview");
                        jSONObjectM7276c.put("u-a", ADHandler.m7251a("ua-webview"));
                        String strM7252a = ADHandler.m7252a(jSONObjectOptJSONObject.optString("url"), jSONObjectM7276c);
                        int iOptInt2 = jSONObjectOptJSONObject.optInt("http_method");
                        String strOptString = jSONObjectOptJSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME);
                        if (iOptInt != 1) {
                            C2623a.m7288b(strM7252a, strOptString, iOptInt2, 2, false, null, "clktrackers", z);
                        } else if (this.f6967b.m7277d()) {
                            C2625c.m7300a(this.f6968c, strM7252a);
                        } else {
                            C2474b.m6541e(this.f6968c, strM7252a);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.a$d */
    class d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ boolean f6969a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f6970b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6971c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6972d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ boolean f6973e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ int f6974f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ InterfaceC2635c f6975g;

        d(boolean z, int i, String str, String str2, boolean z2, int i2, InterfaceC2635c interfaceC2635c) {
            this.f6969a = z;
            this.f6970b = i;
            this.f6971c = str;
            this.f6972d = str2;
            this.f6973e = z2;
            this.f6974f = i2;
            this.f6975g = interfaceC2635c;
        }

        @Override // java.lang.Runnable
        public void run() {
            HashMap map;
            byte[] bArrM6553a = null;
            if (this.f6969a) {
                map = new HashMap();
                map.put(IWebview.USER_AGENT, ADHandler.m7251a("ua-webview"));
            } else {
                map = null;
            }
            int i = this.f6970b;
            if (i == 0) {
                try {
                    bArrM6553a = C2476d.m6553a(this.f6971c, (HashMap<String, String>) map, true);
                } catch (Exception unused) {
                }
            } else if (i == 1) {
                bArrM6553a = C2476d.m6549a(this.f6971c, this.f6972d, (HashMap<String, String>) map);
            }
            if (!this.f6973e || bArrM6553a == null) {
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(new String(bArrM6553a));
                if (jSONObject.optInt("ret") == 0) {
                    InterfaceC2635c interfaceC2635c = this.f6975g;
                    if (interfaceC2635c != null) {
                        interfaceC2635c.onCallBack(1, jSONObject);
                        return;
                    }
                    return;
                }
                String strOptString = jSONObject.optString(NotificationCompat.CATEGORY_MESSAGE);
                C2623a.m7287b("handleTrackers_wanka Runnable Error url=" + this.f6971c + ";msg=" + strOptString);
                int i2 = this.f6974f;
                if (i2 > 0) {
                    C2623a.m7288b(this.f6971c, strOptString, this.f6970b, i2, this.f6973e, this.f6975g, null, this.f6969a);
                }
                C2476d.m6553a(this.f6971c, (HashMap<String, String>) map, true);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m7286b(Context context, ADHandler.C2619e c2619e, String str, String str2, String str3, String str4, JSONObject jSONObject) {
    }

    /* JADX INFO: renamed from: b */
    static void m7287b(String str) {
        ADHandler.m7262a("wanka", str);
    }

    /* JADX INFO: renamed from: d */
    static void m7289d(Context context, ADHandler.C2619e c2619e, String str) {
        int iOptInt = c2619e.m7275b().optInt("template", 0);
        String strOptString = c2619e.m7275b().optString("action");
        if (iOptInt == 1) {
            if (c2619e.m7277d()) {
                return;
            }
            JSONArray jSONArrayOptJSONArray = c2619e.m7278e().optJSONArray("clktrackers");
            if (AbsoluteConst.SPNAME_DOWNLOAD.equals(strOptString)) {
                m7284a(jSONArrayOptJSONArray, c2619e.m7276c(), new a(c2619e, context, str), "clktrackers");
                return;
            } else {
                if ("url".equals(strOptString)) {
                    m7282a(context, c2619e, jSONArrayOptJSONArray, c2619e.f6948h, str);
                    return;
                }
                return;
            }
        }
        JSONArray jSONArrayOptJSONArray2 = c2619e.m7278e().optJSONArray("clktrackers");
        if (jSONArrayOptJSONArray2 != null) {
            m7285a(jSONArrayOptJSONArray2, c2619e.m7276c(), "clktrackers");
        }
        if (!AbsoluteConst.SPNAME_DOWNLOAD.equals(strOptString)) {
            ADHandler.m7266b(context, c2619e, str);
            return;
        }
        String strOptString2 = c2619e.m7275b().optString(AbsURIAdapter.BUNDLE);
        if (TextUtils.isEmpty(strOptString2) || !C2474b.m6537a(context, strOptString2)) {
            C2478f.m6557a().m6558a(new b(c2619e, context, str));
            if (c2619e.m7277d()) {
                return;
            }
            C2474b.m6536a(context);
            return;
        }
        if (c2619e.m7277d()) {
            return;
        }
        try {
            Intent uri = Intent.parseUri(c2619e.m7275b().optString("dplk"), 1);
            uri.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            uri.setSelector(null);
            uri.setComponent(null);
            uri.addCategory("android.intent.category.BROWSABLE");
            if (context.getPackageManager().resolveActivity(uri, 65536) != null) {
                context.startActivity(uri);
            }
        } catch (URISyntaxException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: e */
    static void m7290e(Context context, ADHandler.C2619e c2619e, String str) {
        JSONArray jSONArrayOptJSONArray = c2619e.m7278e().optJSONArray("dplktrackers");
        if (jSONArrayOptJSONArray != null) {
            m7285a(jSONArrayOptJSONArray, c2619e.m7276c(), "dplktrackers");
        }
    }

    /* JADX INFO: renamed from: f */
    static void m7291f(Context context, ADHandler.C2619e c2619e, String str) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7285a(jSONObjectM7278e.optJSONArray("imptrackers"), c2619e.m7276c(), "imptrackers");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m7288b(String str, String str2, int i, int i2, boolean z, InterfaceC2635c interfaceC2635c, String str3, boolean z2) {
        int i3 = i2 - 1;
        m7287b("handleTrackers_wanka template = " + (z ? 1 : 0) + "; t_count=" + i3 + "; tagMsg " + str3 + ";  url=" + str);
        C2478f.m6557a().m6558a(new d(z2, i, str, str2, z, i3, interfaceC2635c));
    }

    /* JADX INFO: renamed from: a */
    private static void m7282a(Context context, ADHandler.C2619e c2619e, JSONArray jSONArray, String str, String str2) {
        C2478f.m6557a().m6558a(new c(jSONArray, c2619e, context));
    }

    /* JADX INFO: renamed from: a */
    private static void m7285a(JSONArray jSONArray, JSONObject jSONObject, String str) {
        m7284a(jSONArray, jSONObject, (InterfaceC2635c) null, str);
    }

    /* JADX INFO: renamed from: a */
    private static void m7284a(JSONArray jSONArray, JSONObject jSONObject, InterfaceC2635c interfaceC2635c, String str) {
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
            int iOptInt = jSONObjectOptJSONObject.optInt("template_type");
            boolean z = jSONObject.has("ua") && jSONObject.optString("ua").equalsIgnoreCase("webview");
            try {
                jSONObject.put("u-a", ADHandler.m7251a("ua-webview"));
            } catch (JSONException unused) {
            }
            m7288b(ADHandler.m7252a(jSONObjectOptJSONObject.optString("url"), jSONObject), jSONObjectOptJSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME), jSONObjectOptJSONObject.optInt("http_method"), 2, iOptInt == 1, interfaceC2635c, str, z);
        }
    }
}
