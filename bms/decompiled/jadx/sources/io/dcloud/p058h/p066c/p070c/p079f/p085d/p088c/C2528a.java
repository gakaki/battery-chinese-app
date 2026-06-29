package io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c;

import android.app.Activity;
import android.view.View;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractC2511b;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.MainHandlerUtil;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.c.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2528a extends AbstractC2511b implements AOLLoader.FeedAOLInteractionListener {

    /* JADX INFO: renamed from: b */
    private final DCBaseAOL f6622b;

    /* JADX INFO: renamed from: c */
    private final Activity f6623c;

    /* JADX INFO: renamed from: d */
    protected AOLLoader.FeedAOLInteractionListener f6624d;

    public C2528a(DCBaseAOL dCBaseAOL, Activity activity) {
        this.f6622b = dCBaseAOL;
        this.f6623c = activity;
        dCBaseAOL.m7425a(this);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2511b
    /* JADX INFO: renamed from: a */
    protected Activity mo6852a() {
        return this.f6623c;
    }

    /* JADX INFO: renamed from: a */
    public void m6958a(AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener) {
        this.f6624d = feedAOLInteractionListener;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2511b
    /* JADX INFO: renamed from: c */
    protected boolean mo6860c() {
        return false;
    }

    /* JADX INFO: renamed from: e */
    public boolean m6960e() {
        DCBaseAOL dCBaseAOL = this.f6622b;
        return dCBaseAOL != null && dCBaseAOL.isValid();
    }

    public String getType() {
        return this.f6622b != null ? C2649a.m7407b().m7412c(this.f6622b.getType()) : "";
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onClicked() {
        m6868a(this.f6623c, this.f6622b);
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6952f();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onClosed(final String str) {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6951a(str);
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onRenderFail() {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6953g();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onRenderSuccess() {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6954h();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onShow() {
        m6869b(this.f6623c, this.f6622b);
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6955i();
            }
        });
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.FeedAOLInteractionListener
    public void onShowError() {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.a$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6956j();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public /* synthetic */ void m6951a(String str) {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onClosed(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public /* synthetic */ void m6952f() {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onClicked();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public /* synthetic */ void m6953g() {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onRenderFail();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: h */
    public /* synthetic */ void m6954h() {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onRenderSuccess();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: i */
    public /* synthetic */ void m6955i() {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onShow();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public /* synthetic */ void m6956j() {
        AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener = this.f6624d;
        if (feedAOLInteractionListener != null) {
            feedAOLInteractionListener.onShowError();
        }
    }

    /* JADX INFO: renamed from: d */
    public void m6959d() {
        DCBaseAOL dCBaseAOL = this.f6622b;
        if (dCBaseAOL != null) {
            dCBaseAOL.destroy();
        }
    }

    /* JADX INFO: renamed from: k */
    public void m6961k() {
        DCBaseAOL dCBaseAOL = this.f6622b;
        if (dCBaseAOL != null) {
            dCBaseAOL.render();
        }
    }

    /* JADX INFO: renamed from: a */
    public View m6957a(Activity activity) {
        DCBaseAOL dCBaseAOL = this.f6622b;
        if (dCBaseAOL != null) {
            return dCBaseAOL.getExpressAdView(activity);
        }
        return null;
    }
}
