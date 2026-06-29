package io.dcloud.api.custom.type.feed;

import android.view.View;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b;

/* JADX INFO: loaded from: classes2.dex */
public abstract class UniAdCustomNativeAd {

    /* JADX INFO: renamed from: a */
    protected InterfaceC2519b f4775a;

    /* JADX INFO: renamed from: b */
    private int f4776b = 0;

    public abstract void destroy();

    public final int getBidPrice() {
        return this.f4776b;
    }

    public abstract View getNativeAd();

    public void onBidFail(int i, int i2) {
    }

    public void onBidSuccess(int i, int i2) {
    }

    public abstract void render();

    public final void setBidPrice(int i) {
        this.f4776b = i;
    }

    /* JADX INFO: renamed from: a */
    public void m5126a(InterfaceC2519b interfaceC2519b) {
        this.f4775a = interfaceC2519b;
        render();
    }

    public final void onAdClicked() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.mo6896a();
        }
    }

    public final void onAdClosed(String str) {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.mo6898a(str);
        }
    }

    public final void onAdShow() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.mo6899b();
        }
    }

    public void onRenderFail(int i, String str) {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.onRenderFail();
        }
    }

    public void onRenderSuccess() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.onRenderSuccess();
        }
    }

    public final void onShowError(int i, String str) {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b != null) {
            interfaceC2519b.onShowError(i, str);
        }
    }
}
