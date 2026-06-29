package io.dcloud.sdk.core.p098v3.p102fs;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class DCFSAOL extends DCBaseAOL implements AOLLoader.VAOLInteractionListener {

    /* JADX INFO: renamed from: b */
    private final C2533a f7181b;

    /* JADX INFO: renamed from: c */
    private DCFSAOLListener f7182c;

    public DCFSAOL(Activity activity) {
        super(activity);
        this.f7181b = new C2533a(activity, 7);
    }

    public String getType() {
        C2533a c2533a = this.f7181b;
        return c2533a == null ? "" : c2533a.getType();
    }

    public void load(DCloudAOLSlot dCloudAOLSlot, final DCFSAOLLoadListener dCFSAOLLoadListener) {
        if (getContext() == null || dCloudAOLSlot == null) {
            if (dCFSAOLLoadListener != null) {
                dCFSAOLLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
                return;
            }
            return;
        }
        C2533a c2533a = this.f7181b;
        if (c2533a != null) {
            c2533a.mo6943a(dCloudAOLSlot, new InterfaceC2515c() { // from class: io.dcloud.sdk.core.v3.fs.DCFSAOL.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onError(int i, String str, JSONArray jSONArray) {
                    DCFSAOLLoadListener dCFSAOLLoadListener2 = dCFSAOLLoadListener;
                    if (dCFSAOLLoadListener2 != null) {
                        dCFSAOLLoadListener2.onError(i, str, jSONArray);
                    }
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onLoaded() {
                    DCFSAOLLoadListener dCFSAOLLoadListener2 = dCFSAOLLoadListener;
                    if (dCFSAOLLoadListener2 != null) {
                        dCFSAOLLoadListener2.onFullScreenAOLLoad();
                    }
                }
            });
        } else if (dCFSAOLLoadListener != null) {
            dCFSAOLLoadListener.onError(-5015, AOLErrorUtil.getErrorMsg(-5015), null);
        }
    }

    public boolean isValid() {
        C2533a c2533a = this.f7181b;
        if (c2533a != null) {
            return c2533a.m7008l();
        }
        return false;
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClick() {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onClick();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClose() {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onClose();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShow() {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onShow();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShowError(int i, String str) {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onShowError(i, str);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onSkip() {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onSkip();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onVideoPlayEnd() {
        DCFSAOLListener dCFSAOLListener = this.f7182c;
        if (dCFSAOLListener != null) {
            dCFSAOLListener.onVideoPlayEnd();
        }
    }

    public void show(Activity activity) {
        C2533a c2533a = this.f7181b;
        if (c2533a != null) {
            c2533a.m7004a(activity);
        }
    }

    public void setFullScreenAOLListener(DCFSAOLListener dCFSAOLListener) {
        this.f7182c = dCFSAOLListener;
        C2533a c2533a = this.f7181b;
        if (c2533a != null) {
            c2533a.m7005a(this);
        }
    }
}
