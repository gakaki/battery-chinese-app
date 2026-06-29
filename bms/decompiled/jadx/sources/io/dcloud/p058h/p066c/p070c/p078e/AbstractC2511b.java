package io.dcloud.p058h.p066c.p070c.p078e;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p072b.p073b.C2493b;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.poly.base.utils.C2664a;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.HashMap;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.h.c.c.e.b */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2511b {

    /* JADX INFO: renamed from: a */
    private boolean f6567a = false;

    /* JADX INFO: renamed from: a */
    protected abstract Activity mo6852a();

    /* JADX INFO: renamed from: a */
    protected void m6867a(int i, final String str, String str2, String str3, JSONArray jSONArray, long j) {
        if (jSONArray == null || jSONArray.length() == 0 || i == 14) {
            return;
        }
        this.f6567a = true;
        if (mo6860c()) {
            final HashMap map = new HashMap();
            map.put("type", i != 1 ? i != 4 ? i != 7 ? i != 15 ? i != 9 ? i != 10 ? "" : "draw_flow" : "rewarded" : "interstitial" : "full_screen_video" : "template" : "splash");
            map.put("adpid", str);
            map.put("ord", str2);
            if (!TextUtils.isEmpty(str3)) {
                map.put("ext", str3);
            }
            map.put("rsp", jSONArray);
            map.put("tid", 60);
            map.put("lt", Long.valueOf(j));
            C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.h.c.c.e.b$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m6866a(str, map);
                }
            });
        }
    }

    /* JADX INFO: renamed from: b */
    protected void m6869b(Activity activity, DCBaseAOL dCBaseAOL) {
        C2668e.m7492a("on ad show");
        m6864a(activity, 40, dCBaseAOL, dCBaseAOL.m7439t(), String.valueOf(dCBaseAOL.mo6894r()), C2664a.m7480b(dCBaseAOL), C2664a.m7470a(dCBaseAOL));
    }

    /* JADX INFO: renamed from: c */
    protected abstract boolean mo6860c();

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public /* synthetic */ void m6866a(String str, HashMap map) {
        C2493b.m6762a(mo6852a(), C2482a.m6616d().m6621b().getAppId(), C2482a.m6616d().m6621b().getAdId(), 60, str, (HashMap<String, Object>) map);
    }

    /* JADX INFO: renamed from: a */
    private void m6864a(final Context context, final int i, final DCBaseAOL dCBaseAOL, final String str, final String str2, final String str3, final String str4) {
        if (i == 40) {
            C2664a.m7476a(context, dCBaseAOL.getDCloudId(), dCBaseAOL.getType());
        }
        final HashMap map = new HashMap();
        if (!TextUtils.isEmpty(dCBaseAOL.m7438s())) {
            map.put("ext", dCBaseAOL.m7438s());
        }
        C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.h.c.c.e.b$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                AbstractC2511b.m6865a(context, dCBaseAOL, i, map, str, str2, str3, str4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ void m6865a(Context context, DCBaseAOL dCBaseAOL, int i, HashMap map, String str, String str2, String str3, String str4) {
        C2493b.m6766a(context, dCBaseAOL.mo6634p(), dCBaseAOL.getSlotId(), dCBaseAOL.getTid(), C2482a.m6616d().m6621b().getAppId(), C2482a.m6616d().m6621b().getAdId(), i, dCBaseAOL.getDCloudId(), map, str, str2, str3, str4);
    }

    /* JADX INFO: renamed from: a */
    protected void m6868a(Activity activity, DCBaseAOL dCBaseAOL) {
        C2668e.m7492a("on ad click");
        m6864a(activity, 41, dCBaseAOL, null, null, C2664a.m7480b(dCBaseAOL), C2664a.m7470a(dCBaseAOL));
    }
}
