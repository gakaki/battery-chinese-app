package io.dcloud.sdk.core.p098v3.rew;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p089d.C2530a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DCRewAOL extends DCBaseAOL implements AOLLoader.RewVAOLInteractionListener {

    /* JADX INFO: renamed from: b */
    private C2530a f7189b;

    /* JADX INFO: renamed from: c */
    private DCRewAOLListener f7190c;

    public DCRewAOL(Activity activity) {
        super(activity);
        this.f7189b = new C2530a(activity);
    }

    public String getType() {
        C2530a c2530a = this.f7189b;
        return c2530a == null ? "" : c2530a.getType();
    }

    public void load(DCloudAOLSlot dCloudAOLSlot, final DCRewAOLLoadListener dCRewAOLLoadListener) {
        if (getContext() == null || dCloudAOLSlot == null) {
            if (dCRewAOLLoadListener != null) {
                dCRewAOLLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
                return;
            }
            return;
        }
        C2530a c2530a = this.f7189b;
        if (c2530a != null) {
            c2530a.mo6943a(dCloudAOLSlot, new InterfaceC2515c() { // from class: io.dcloud.sdk.core.v3.rew.DCRewAOL.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onError(int i, String str, JSONArray jSONArray) {
                    DCRewAOLLoadListener dCRewAOLLoadListener2 = dCRewAOLLoadListener;
                    if (dCRewAOLLoadListener2 != null) {
                        dCRewAOLLoadListener2.onError(i, str, jSONArray);
                    }
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onLoaded() {
                    DCRewAOLLoadListener dCRewAOLLoadListener2 = dCRewAOLLoadListener;
                    if (dCRewAOLLoadListener2 != null) {
                        dCRewAOLLoadListener2.onRewardAOLLoad();
                    }
                }
            });
        } else if (dCRewAOLLoadListener != null) {
            dCRewAOLLoadListener.onError(-5015, AOLErrorUtil.getErrorMsg(-5015), null);
        }
    }

    public void destroy() {
        C2530a c2530a = this.f7189b;
        if (c2530a != null) {
            c2530a.m7007k();
        }
    }

    public boolean isValid() {
        C2530a c2530a = this.f7189b;
        if (c2530a != null) {
            return c2530a.m7008l();
        }
        return false;
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClick() {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onClick();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClose() {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onClose();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.RewVAOLInteractionListener
    public void onReward(JSONObject jSONObject) {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onReward(jSONObject);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShow() {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onShow();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShowError(int i, String str) {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onShowError(i, str);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onSkip() {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onSkip();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onVideoPlayEnd() {
        DCRewAOLListener dCRewAOLListener = this.f7190c;
        if (dCRewAOLListener != null) {
            dCRewAOLListener.onVideoPlayEnd();
        }
    }

    public void show(Activity activity) {
        C2530a c2530a = this.f7189b;
        if (c2530a != null) {
            c2530a.m7004a(activity);
        }
    }

    public void setRewardAOLListener(DCRewAOLListener dCRewAOLListener) {
        this.f7190c = dCRewAOLListener;
        C2530a c2530a = this.f7189b;
        if (c2530a != null) {
            c2530a.m7005a(this);
        }
    }
}
