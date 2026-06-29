package io.dcloud.p058h.p066c.p070c.p079f.p085d.p089d;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.d.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2530a extends C2533a implements AOLLoader.RewVAOLInteractionListener {
    public C2530a(Activity activity) {
        super(activity, 9);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public /* synthetic */ void m6965b(JSONObject jSONObject) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.RewVAOLInteractionListener) {
            ((AOLLoader.RewVAOLInteractionListener) vAOLInteractionListener).onReward(jSONObject);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.RewVAOLInteractionListener
    public void onReward(final JSONObject jSONObject) {
        if (jSONObject == null) {
            jSONObject = new JSONObject();
        }
        if (!jSONObject.has("provider")) {
            try {
                jSONObject.put("provider", C2649a.m7407b().m7412c(this.f6633t.getType()));
            } catch (Exception unused) {
            }
        }
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.d.a$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6965b(jSONObject);
            }
        });
    }
}
