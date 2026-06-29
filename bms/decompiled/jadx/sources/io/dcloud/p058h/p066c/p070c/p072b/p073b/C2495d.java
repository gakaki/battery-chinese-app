package io.dcloud.p058h.p066c.p070c.p072b.p073b;

import android.content.Context;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.feature.p053gg.dcloud.ADHandler;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p072b.p074c.C2497a;
import io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.base.utils.C2665b;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.d */
/* JADX INFO: loaded from: classes.dex */
public class C2495d extends C2492a {

    /* JADX INFO: renamed from: a */
    InterfaceC2508c.a[] f6519a;

    /* JADX INFO: renamed from: b */
    Context f6520b;

    /* JADX INFO: renamed from: c */
    boolean f6521c = false;

    /* JADX INFO: renamed from: d */
    JSONObject f6522d = new JSONObject();

    public C2495d() {
        if (DHFile.hasFile()) {
            C2665b.m7489a(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public static /* synthetic */ void m6773c(Context context) {
        ADHandler.pull(context, C2482a.m6616d().m6621b().getAppId());
    }

    /* JADX INFO: renamed from: b */
    public HashMap<String, Object> m6776b(Context context) {
        return C2496e.m6777a(context);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p072b.p073b.C2494c, io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c
    /* JADX INFO: renamed from: a */
    public void mo6771a(final Context context, int i, InterfaceC2508c.a... aVarArr) {
        this.f6521c = true;
        if (i != 1) {
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.b.b.d$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    C2495d.m6773c(context);
                }
            });
        } else {
            this.f6519a = aVarArr;
            this.f6520b = context;
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6775a(JSONObject jSONObject) {
        String[] strArr;
        Context context;
        JSONArray jSONArrayNames = jSONObject.names();
        C2497a c2497a = null;
        if (jSONArrayNames != null) {
            strArr = new String[jSONArrayNames.length()];
            for (int i = 0; i < jSONArrayNames.length(); i++) {
                strArr[i] = jSONArrayNames.optString(i);
            }
        } else {
            strArr = null;
        }
        if (strArr != null) {
            try {
                c2497a = new C2497a(jSONObject, strArr);
            } catch (JSONException unused) {
            }
        }
        if (c2497a != null && c2497a.has("7C61656D") && (context = this.f6520b) != null) {
            m6772a(c2497a, context);
        }
        InterfaceC2508c.a[] aVarArr = this.f6519a;
        if (aVarArr != null) {
            for (InterfaceC2508c.a aVar : aVarArr) {
                if (c2497a == null) {
                    aVar.mo6752a(-5007, "数据解析异常");
                } else {
                    aVar.mo6754a(c2497a);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6774a(int i, String str) {
        InterfaceC2508c.a[] aVarArr = this.f6519a;
        if (aVarArr != null) {
            for (InterfaceC2508c.a aVar : aVarArr) {
                aVar.mo6752a(i, str);
            }
        }
    }
}
