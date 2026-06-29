package io.dcloud.api.custom.type;

import android.app.Activity;
import io.dcloud.api.custom.base.UniAdSlot;
import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class UniAdCustomBaseLoader {

    /* JADX INFO: renamed from: a */
    protected InterfaceC2518a f4774a;

    public abstract void destroy();

    public int getBidType() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            return interfaceC2518a.mo6893n();
        }
        return 0;
    }

    public abstract boolean isReady();

    public abstract void load(Activity activity, UniAdSlot uniAdSlot);

    public void onBidFail(int i, int i2) {
    }

    public void onBidSuccess(int i, int i2) {
    }

    public void setBidPrice(int i) {
        Object obj = this.f4774a;
        if ((obj instanceof DCBaseAOL) && ((DCBaseAOL) obj).isSlotSupportBidding()) {
            ((DCBaseAOL) this.f4774a).setBiddingECPM(i);
        }
    }

    public abstract void show(Object obj);

    public void onAdClicked() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6880a();
        }
    }

    public void onAdClosed() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6891h();
        }
    }

    public void onAdPlayEnd() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6889e();
        }
    }

    public void onAdPlayError(int i, String str) {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6881a(i, str);
        }
    }

    public void onAdShow() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6886b();
        }
    }

    public void onAdSkip() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6890g();
        }
    }

    public void onLoadFail(int i, String str) {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6887b(i, str);
        }
    }

    public void onLoadSuccess(List<? extends UniAdCustomNativeAd> list) {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6885a(list);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m5125a(Activity activity, UniAdSlot uniAdSlot, InterfaceC2518a interfaceC2518a) {
        this.f4774a = interfaceC2518a;
        try {
            load(activity, uniAdSlot);
        } catch (Throwable unused) {
            onLoadFail(-4002, AOLErrorUtil.getErrorMsg(-4002));
        }
    }

    public void onLoadSuccess() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a != null) {
            interfaceC2518a.mo6892k();
        }
    }
}
