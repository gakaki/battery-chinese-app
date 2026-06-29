package io.dcloud.sdk.core.p098v3.p099cp;

import android.app.Activity;
import androidx.fragment.app.Fragment;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p086a.C2525a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class DCContentPage extends DCBaseAOL implements AOLLoader.ContentPageVideoListener {

    /* JADX INFO: renamed from: b */
    private C2525a f7164b;

    /* JADX INFO: renamed from: c */
    private DCContentPageVideoListener f7165c;

    public static class ContentPageItem {

        /* JADX INFO: renamed from: a */
        private String f7168a;

        /* JADX INFO: renamed from: b */
        private String f7169b;

        /* JADX INFO: renamed from: c */
        private String f7170c;

        /* JADX INFO: renamed from: d */
        private String f7171d;

        /* JADX INFO: renamed from: e */
        private String f7172e;

        public String getDuration() {
            return this.f7170c;
        }

        public String getErrorCode() {
            return this.f7171d;
        }

        public String getErrorMsg() {
            return this.f7172e;
        }

        public String getId() {
            return this.f7168a;
        }

        public String getType() {
            return this.f7169b;
        }

        public void setDuration(String str) {
            this.f7170c = str;
        }

        public void setErrorCode(String str) {
            this.f7171d = str;
        }

        public void setErrorMsg(String str) {
            this.f7172e = str;
        }

        public void setId(String str) {
            this.f7168a = str;
        }

        public void setType(String str) {
            this.f7169b = str;
        }
    }

    public DCContentPage(Activity activity) {
        super(activity);
        this.f7164b = new C2525a(activity, 14);
    }

    public Fragment getContentPage() {
        C2525a c2525a = this.f7164b;
        if (c2525a == null) {
            return null;
        }
        return c2525a.m6944s();
    }

    @Deprecated
    public void load(DCloudAOLSlot dCloudAOLSlot, final DCContentPageLoadListener dCContentPageLoadListener) {
        if (getContext() == null || dCloudAOLSlot == null) {
            if (dCContentPageLoadListener != null) {
                dCContentPageLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
                return;
            }
            return;
        }
        C2525a c2525a = this.f7164b;
        if (c2525a != null) {
            c2525a.mo6943a(dCloudAOLSlot, new InterfaceC2515c() { // from class: io.dcloud.sdk.core.v3.cp.DCContentPage.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onError(int i, String str, JSONArray jSONArray) {
                    dCContentPageLoadListener.onError(i, str, jSONArray);
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c
                public void onLoaded() {
                    dCContentPageLoadListener.onContentPageLoad();
                }
            });
        } else if (dCContentPageLoadListener != null) {
            dCContentPageLoadListener.onError(-5015, AOLErrorUtil.getErrorMsg(-5015), null);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClick() {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onClose() {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShow() {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onShowError(int i, String str) {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onSkip() {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.VAOLInteractionListener
    public void onVideoPlayEnd() {
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onComplete(ContentPageItem contentPageItem) {
        DCContentPageVideoListener dCContentPageVideoListener = this.f7165c;
        if (dCContentPageVideoListener != null) {
            dCContentPageVideoListener.onComplete(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onError(ContentPageItem contentPageItem) {
        DCContentPageVideoListener dCContentPageVideoListener = this.f7165c;
        if (dCContentPageVideoListener != null) {
            dCContentPageVideoListener.onError(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onPause(ContentPageItem contentPageItem) {
        DCContentPageVideoListener dCContentPageVideoListener = this.f7165c;
        if (dCContentPageVideoListener != null) {
            dCContentPageVideoListener.onPause(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onResume(ContentPageItem contentPageItem) {
        DCContentPageVideoListener dCContentPageVideoListener = this.f7165c;
        if (dCContentPageVideoListener != null) {
            dCContentPageVideoListener.onResume(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onStart(ContentPageItem contentPageItem) {
        DCContentPageVideoListener dCContentPageVideoListener = this.f7165c;
        if (dCContentPageVideoListener != null) {
            dCContentPageVideoListener.onStart(contentPageItem);
        }
    }

    public void show(Activity activity) {
        C2525a c2525a = this.f7164b;
        if (c2525a != null) {
            c2525a.m7004a(activity);
        }
    }

    public void setContentPageVideoListener(DCContentPageVideoListener dCContentPageVideoListener) {
        this.f7165c = dCContentPageVideoListener;
        C2525a c2525a = this.f7164b;
        if (c2525a != null) {
            c2525a.m7005a(this);
        }
    }
}
