package io.dcloud.sdk.base.dcloud;

import android.content.Context;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.sdk.base.dcloud.ADHandler;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.e */
/* JADX INFO: loaded from: classes.dex */
public class C2627e extends ADHandler {

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.e$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f7001a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ HashMap f7002b;

        a(String str, HashMap map) {
            this.f7001a = str;
            this.f7002b = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                C2476d.m6553a(this.f7001a, (HashMap<String, String>) this.f7002b, true);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    static void m7315a(JSONArray jSONArray, String str, ADHandler.C2619e c2619e) {
        HashMap map;
        if (jSONArray != null) {
            for (int i = 0; i < jSONArray.length(); i++) {
                String strOptString = jSONArray.optJSONObject(i).optString("url");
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
    static void m7316d(Context context, ADHandler.C2619e c2619e, String str) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7315a(jSONObjectM7278e.optJSONArray("clktracker"), "clktracker", c2619e);
        }
        ADHandler.m7266b(context, c2619e, str);
    }

    /* JADX INFO: renamed from: a */
    static void m7314a(Context context, ADHandler.C2619e c2619e, String str, String str2) {
        JSONObject jSONObjectM7278e = c2619e.m7278e();
        if (jSONObjectM7278e != null) {
            m7315a(jSONObjectM7278e.optJSONArray(str2), str2, c2619e);
        }
    }
}
