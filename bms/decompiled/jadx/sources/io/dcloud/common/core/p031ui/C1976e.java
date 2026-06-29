package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.view.animation.Animation;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IDCloudWebviewClientListener;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IJsInterface;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.util.Birdge;
import io.dcloud.common.util.DLGeolocation;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.e */
/* JADX INFO: loaded from: classes2.dex */
class C1976e extends AdaWebview {
    protected C1976e(Context context, AbsMgr absMgr, C1973b c1973b) {
        super(context, c1973b);
        Logger.m5244d("dhwebview", "DHWebview0");
        c1973b.f4950q = this;
        c1973b.f4951r = getWebviewParent();
        if (!c1973b.obtainFrameOptions().mDisablePlus) {
            addJsInterface("_bridge", (IJsInterface) new Birdge(new C1979h(this)));
        }
        addJsInterface("_dlGeolocation", (IJsInterface) new DLGeolocation(this));
        Logger.m5244d("dhwebview", "DHWebview hashcode=" + c1973b.hashCode());
    }

    @Override // io.dcloud.common.DHInterface.IWebview
    public IApp obtainApp() {
        if (obtainFrameView() != null) {
            return obtainFrameView().obtainApp();
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IWebview
    public void show(Animation animation) {
        IFrameView iFrameViewObtainFrameView = obtainFrameView();
        ((C1973b) iFrameViewObtainFrameView).setVisible(true, true);
        iFrameViewObtainFrameView.obtainWindowMgr().processEvent(IMgr.MgrType.WindowMgr, 1, new Object[]{iFrameViewObtainFrameView, animation});
    }

    protected C1976e(Context context, AbsMgr absMgr, C1973b c1973b, IDCloudWebviewClientListener iDCloudWebviewClientListener) {
        super(context, c1973b, iDCloudWebviewClientListener);
        Logger.m5244d("dhwebview", "DHWebview0");
        c1973b.f4950q = this;
        c1973b.f4951r = getWebviewParent();
        if (!c1973b.obtainFrameOptions().mDisablePlus) {
            addJsInterface("_bridge", (IJsInterface) new Birdge(new C1979h(this)));
        }
        addJsInterface("_dlGeolocation", (IJsInterface) new DLGeolocation(this));
        Logger.m5244d("dhwebview", "DHWebview hashcode=" + c1973b.hashCode());
    }
}
