package io.dcloud.p058h.p066c.p070c.p079f.p081b;

import android.app.Activity;
import android.view.View;
import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.b.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2517b extends DCBaseAOL implements InterfaceC2519b, InterfaceC2519b.a {

    /* JADX INFO: renamed from: v */
    private UniAdCustomNativeAd f6579v;

    /* JADX INFO: renamed from: w */
    private int f6580w;

    public C2517b(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.f6580w = 0;
    }

    /* JADX INFO: renamed from: a */
    public void m6897a(UniAdCustomNativeAd uniAdCustomNativeAd) {
        this.f6579v = uniAdCustomNativeAd;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    /* JADX INFO: renamed from: b */
    public void mo6899b() {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onShow();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b.a
    /* JADX INFO: renamed from: d */
    public void mo6900d() {
        if (getFeedAdCallback() instanceof AOLLoader.DrawAOLInteractionListener) {
            ((AOLLoader.DrawAOLInteractionListener) getFeedAdCallback()).onError();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b.a
    /* JADX INFO: renamed from: f */
    public void mo6901f() {
        if (getFeedAdCallback() instanceof AOLLoader.DrawAOLInteractionListener) {
            ((AOLLoader.DrawAOLInteractionListener) getFeedAdCallback()).onResume();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public boolean isValid() {
        return true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b.a
    /* JADX INFO: renamed from: j */
    public void mo6902j() {
        if (getFeedAdCallback() instanceof AOLLoader.DrawAOLInteractionListener) {
            ((AOLLoader.DrawAOLInteractionListener) getFeedAdCallback()).onPause();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b.a
    /* JADX INFO: renamed from: l */
    public void mo6903l() {
        if (getFeedAdCallback() instanceof AOLLoader.DrawAOLInteractionListener) {
            ((AOLLoader.DrawAOLInteractionListener) getFeedAdCallback()).onStart();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    public void onRenderFail() {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onRenderFail();
        }
        this.f6580w = -1;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    public void onRenderSuccess() {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onRenderSuccess();
        }
        this.f6580w = 1;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    public void onShowError(int i, String str) {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onShowError();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b.a
    public void onVideoPlayEnd() {
        if (getFeedAdCallback() instanceof AOLLoader.DrawAOLInteractionListener) {
            ((AOLLoader.DrawAOLInteractionListener) getFeedAdCallback()).onEnd();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    /* JADX INFO: renamed from: v */
    public boolean mo6895v() {
        return true;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    /* JADX INFO: renamed from: a */
    public void mo6896a() {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onClicked();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingFail(int i, int i2, int i3) {
        UniAdCustomNativeAd uniAdCustomNativeAd = this.f6579v;
        if (uniAdCustomNativeAd != null) {
            uniAdCustomNativeAd.onBidFail(i, i3);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingSuccess(int i, int i2) {
        UniAdCustomNativeAd uniAdCustomNativeAd = this.f6579v;
        if (uniAdCustomNativeAd != null) {
            uniAdCustomNativeAd.onBidSuccess(i, i2);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void destroy() {
        UniAdCustomNativeAd uniAdCustomNativeAd = this.f6579v;
        if (uniAdCustomNativeAd != null) {
            uniAdCustomNativeAd.destroy();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public View getExpressAdView(Activity activity) {
        UniAdCustomNativeAd uniAdCustomNativeAd = this.f6579v;
        return uniAdCustomNativeAd != null ? uniAdCustomNativeAd.getNativeAd() : super.getExpressAdView(activity);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b
    /* JADX INFO: renamed from: a */
    public void mo6898a(String str) {
        if (getFeedAdCallback() != null) {
            getFeedAdCallback().onClosed(str);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void render() {
        try {
            UniAdCustomNativeAd uniAdCustomNativeAd = this.f6579v;
            if (uniAdCustomNativeAd == null) {
                if (getFeedAdCallback() != null) {
                    getFeedAdCallback().onRenderFail();
                }
                this.f6580w = -1;
                return;
            }
            int i = this.f6580w;
            if (i == 1) {
                if (getFeedAdCallback() != null) {
                    getFeedAdCallback().onRenderSuccess();
                }
            } else {
                if (i == -1) {
                    if (getFeedAdCallback() != null) {
                        getFeedAdCallback().onRenderFail();
                        return;
                    }
                    return;
                }
                uniAdCustomNativeAd.m5126a(this);
            }
        } catch (Throwable unused) {
            if (getFeedAdCallback() != null) {
                getFeedAdCallback().onRenderFail();
            }
            this.f6580w = -1;
        }
    }
}
