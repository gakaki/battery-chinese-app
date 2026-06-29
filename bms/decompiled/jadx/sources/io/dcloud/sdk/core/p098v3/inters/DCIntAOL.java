package io.dcloud.sdk.core.p098v3.inters;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class DCIntAOL extends DCBaseAOL implements AOLLoader.VAOLInteractionListener {

    /* JADX INFO: renamed from: b */
    private final C2533a f7185b;

    /* JADX INFO: renamed from: c */
    private DCIntAOLListener f7186c;

    public DCIntAOL(Activity activity) {
        super(activity);
        this.f7185b = new C2533a(activity, 15);
    }

    public String getType() {
        C2533a c2533a = this.f7185b;
        return c2533a == null ? "" : c2533a.getType();
    }

    public void load(DCloudAOLSlot dCloudAOLSlot, final DCIntAOLLoadListener dCIntAOLLoadListener) {
        if (getContext() == null || dCloudAOLSlot == null) {
            if (dCIntAOLLoadListener != null) {
                dCIntAOLLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
                return;
            }
            return;
        }
        C2533a c2533a = this.f7185b;
        if (c2533a != null) {
            c2533a.mo6943a(dCloudAOLSlot, new InterfaceC2515c() { // from class: io.dcloud.sdk.core.v3.inters.DCIntAOL.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onError(int i, String str, JSONArray jSONArray) {
                    DCIntAOLLoadListener dCIntAOLLoadListener2 = dCIntAOLLoadListener;
                    if (dCIntAOLLoadListener2 != null) {
                        dCIntAOLLoadListener2.onError(i, str, jSONArray);
                    }
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onLoaded() {
                    DCIntAOLLoadListener dCIntAOLLoadListener2 = dCIntAOLLoadListener;
                    if (dCIntAOLLoadListener2 != null) {
                        dCIntAOLLoadListener2.onInterstitialAOLLoad();
                    }
                }
            });
        } else if (dCIntAOLLoadListener != null) {
            dCIntAOLLoadListener.onError(-5015, AOLErrorUtil.getErrorMsg(-5015), null);
        }
    }

    public boolean isValid() {
        C2533a c2533a = this.f7185b;
        if (c2533a != null) {
            return c2533a.m7008l();
        }
        return false;
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClick() {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onClick();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClose() {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onClose();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShow() {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onShow();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShowError(int i, String str) {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onShowError(i, str);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onSkip() {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onSkip();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onVideoPlayEnd() {
        DCIntAOLListener dCIntAOLListener = this.f7186c;
        if (dCIntAOLListener != null) {
            dCIntAOLListener.onVideoPlayEnd();
        }
    }

    public void show(Activity activity) {
        C2533a c2533a = this.f7185b;
        if (c2533a != null) {
            c2533a.m7004a(activity);
        }
    }

    public void setInterstitialAOLListener(DCIntAOLListener dCIntAOLListener) {
        this.f7186c = dCIntAOLListener;
        C2533a c2533a = this.f7185b;
        if (c2533a != null) {
            c2533a.m7005a(this);
        }
    }
}
