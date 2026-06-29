package io.dcloud.sdk.core.p098v3.p101fd;

import android.app.Activity;
import android.view.View;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2528a;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.util.MainHandlerUtil;

/* JADX INFO: loaded from: classes2.dex */
public class DCFeedAOL implements AOLLoader.FeedAOLInteractionListener {

    /* JADX INFO: renamed from: a */
    private C2528a f7176a;

    /* JADX INFO: renamed from: b */
    protected DCFeedAOLListener f7177b;

    public DCFeedAOL(C2528a c2528a) {
        this.f7176a = c2528a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public /* synthetic */ void m7461a() {
        this.f7176a.m6961k();
    }

    public View getFeedAOLView(Activity activity) {
        C2528a c2528a = this.f7176a;
        if (c2528a != null) {
            return c2528a.m6957a(activity);
        }
        return null;
    }

    public String getType() {
        C2528a c2528a = this.f7176a;
        return c2528a != null ? c2528a.getType() : "";
    }

    public boolean isValid() {
        C2528a c2528a = this.f7176a;
        return c2528a != null && c2528a.m6960e();
    }

    public void setFeedAOLListener(DCFeedAOLListener dCFeedAOLListener) {
        this.f7177b = dCFeedAOLListener;
    }

    public void destroy() {
        C2528a c2528a = this.f7176a;
        if (c2528a != null) {
            c2528a.m6959d();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onClicked() {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onClick();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onClosed(String str) {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onClosed(str);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onRenderFail() {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onRenderFail();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onRenderSuccess() {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onRenderSuccess();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onShow() {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onShow();
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onShowError() {
        DCFeedAOLListener dCFeedAOLListener = this.f7177b;
        if (dCFeedAOLListener != null) {
            dCFeedAOLListener.onShowError();
        }
    }

    public void render() {
        C2528a c2528a = this.f7176a;
        if (c2528a != null) {
            c2528a.m6958a(this);
            MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.sdk.core.v3.fd.DCFeedAOL$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m7461a();
                }
            });
        }
    }
}
