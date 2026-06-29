package io.dcloud.sdk.base.dcloud;

import android.content.Context;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.sdk.base.dcloud.ADHandler;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.b */
/* JADX INFO: loaded from: classes.dex */
class C2624b extends ADHandler {

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.b$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6976a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ HashMap f6977b;

        a(String str, HashMap map) {
            this.f6976a = str;
            this.f6977b = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                C2476d.m6553a(this.f6976a, (HashMap<String, String>) this.f6977b, true);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    static void m7292a(JSONArray jSONArray, String str, ADHandler.C2619e c2619e) {
        HashMap map;
        if (jSONArray != null) {
            for (int i = 0; i < jSONArray.length(); i++) {
                String strOptString = jSONArray.optString(i);
                ADHandler.m7262a("ADHandler_youdao", str + ";url=" + strOptString);
                JSONObject jSONObjectM7276c = c2619e.m7276c();
                if (jSONObjectM7276c != null && jSONObjectM7276c.has("ua") && jSONObjectM7276c.optString("ua").equalsIgnoreCase("webview")) {
                    map = new HashMap();
                    map.put(IWebview.USER_AGENT, ADHandler.m7251a("ua-webview"));
                } else {
                    map = null;
                }
                C2478f.m6557a().m6558a(new a(strOptString, map));
            }
        }
    }

    /* JADX INFO: renamed from: d */
    static void m7293d(Context context, ADHandler.C2619e c2619e, String str) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7292a(jSONObjectM7278e.optJSONArray("clktrackers"), "clktrackers", c2619e);
        }
        ADHandler.m7266b(context, c2619e, str);
    }

    /* JADX INFO: renamed from: e */
    static void m7294e(Context context, ADHandler.C2619e c2619e, String str) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7292a(jSONObjectM7278e.optJSONArray("dptrackers"), "dptrackers", c2619e);
        }
    }

    /* JADX INFO: renamed from: f */
    static void m7295f(Context context, ADHandler.C2619e c2619e, String str) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7292a(jSONObjectM7278e.optJSONArray("imptracker"), "imptracker", c2619e);
        }
    }
}
