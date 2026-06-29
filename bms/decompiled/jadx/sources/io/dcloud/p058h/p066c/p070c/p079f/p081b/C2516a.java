package io.dcloud.p058h.p066c.p070c.p079f.p081b;

import android.app.Activity;
import android.view.ViewGroup;
import io.dcloud.api.custom.UniAdCustomAdapter;
import io.dcloud.api.custom.base.UniAdSlot;
import io.dcloud.api.custom.type.UniAdCustomBaseLoader;
import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p089d.C2530a;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.b.a */
/* JADX INFO: loaded from: classes.dex */
public class C2516a extends DCBaseAOLLoader implements InterfaceC2518a, InterfaceC2518a.a {

    /* JADX INFO: renamed from: G */
    private JSONObject f6573G;

    /* JADX INFO: renamed from: H */
    private UniAdCustomAdapter f6574H;

    /* JADX INFO: renamed from: I */
    private UniAdCustomBaseLoader f6575I;

    public C2516a(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
    }

    /* JADX INFO: renamed from: a */
    public void m6883a(UniAdCustomBaseLoader uniAdCustomBaseLoader) {
        this.f6575I = uniAdCustomBaseLoader;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a.a
    /* JADX INFO: renamed from: c */
    public void mo6888c() {
        if (getVideoAdCallback() instanceof C2530a) {
            ((C2530a) getVideoAdCallback()).onReward(new JSONObject());
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: e */
    public void mo6889e() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onVideoPlayEnd();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: g */
    public void mo6890g() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onSkip();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: h */
    public void mo6891h() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClose();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    protected void init(String str, String str2) {
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public boolean isValid() {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.f6575I;
        return uniAdCustomBaseLoader != null && uniAdCustomBaseLoader.isReady();
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: k */
    public void mo6892k() {
        loadSuccess();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void load() {
        UniAdSlot uniAdSlot = new UniAdSlot();
        uniAdSlot.setSlotId(getSlotId());
        uniAdSlot.setExtra(getSlot().getExtra());
        uniAdSlot.setUserId(getSlot().getUserId());
        uniAdSlot.setWidth(getSlot().getWidth());
        uniAdSlot.setHeight(getSlot().getHeight());
        uniAdSlot.setAdCount(getSlot().getCount());
        m6882a(getActivity(), uniAdSlot);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: n */
    public int mo6893n() {
        return isSlotSupportBidding() ? 1 : 0;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    /* JADX INFO: renamed from: r */
    public int mo6894r() {
        return super.mo6894r();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void show(Activity activity) {
        if (isValid()) {
            this.f6575I.show(activity);
        } else if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5008, AOLErrorUtil.getErrorMsg(-5008));
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void showIn(ViewGroup viewGroup) {
        if (isValid()) {
            this.f6575I.show(viewGroup);
        } else if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5008, AOLErrorUtil.getErrorMsg(-5008));
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    /* JADX INFO: renamed from: v */
    public boolean mo6895v() {
        return true;
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.f.b.a$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements UniAdCustomAdapter.InterfaceC1850a {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f6576a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ UniAdSlot f6577b;

        a(Activity activity, UniAdSlot uniAdSlot) {
            this.f6576a = activity;
            this.f6577b = uniAdSlot;
        }

        @Override // io.dcloud.api.custom.UniAdCustomAdapter.InterfaceC1850a
        /* JADX INFO: renamed from: a */
        public void mo5123a() {
            C2516a.this.f6575I.m5125a(this.f6576a, this.f6577b, C2516a.this);
            C2516a.this.f6574H.removeInitListener(this);
        }

        @Override // io.dcloud.api.custom.UniAdCustomAdapter.InterfaceC1850a
        /* JADX INFO: renamed from: a */
        public void mo5124a(int i, String str) {
            C2516a.this.loadFail(i, str);
            C2516a.this.f6574H.removeInitListener(this);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: b */
    public void mo6887b(int i, String str) {
        loadFail(i, str);
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingFail(int i, int i2, int i3) {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.f6575I;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.onBidFail(i, i3);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingSuccess(int i, int i2) {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.f6575I;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.onBidSuccess(i, i2);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void destroy() {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.f6575I;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.destroy();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: b */
    public void mo6886b() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShow();
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6882a(Activity activity, UniAdSlot uniAdSlot) {
        if (this.f6575I == null) {
            loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
            return;
        }
        UniAdCustomAdapter uniAdCustomAdapter = this.f6574H;
        if (uniAdCustomAdapter != null) {
            if (uniAdCustomAdapter.isInitSuccess()) {
                this.f6575I.m5125a(activity, uniAdSlot, this);
                return;
            }
            this.f6574H.addInitListener(new a(activity, uniAdSlot));
            try {
                this.f6574H.init(getActivity(), this.f6573G);
                return;
            } catch (Exception unused) {
                loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
                return;
            }
        }
        loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    /* JADX INFO: renamed from: a */
    public void mo6884a(IAdAdapter iAdAdapter, JSONObject jSONObject) {
        this.f6574H = (UniAdCustomAdapter) iAdAdapter;
        this.f6573G = jSONObject;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: a */
    public void mo6885a(List<? extends UniAdCustomNativeAd> list) {
        if (list != null && !list.isEmpty()) {
            ArrayList arrayList = new ArrayList();
            for (UniAdCustomNativeAd uniAdCustomNativeAd : list) {
                C2517b c2517b = new C2517b(getSlot(), getActivity());
                c2517b.m6897a(uniAdCustomNativeAd);
                if (isSlotSupportBidding()) {
                    c2517b.setBiddingECPM(uniAdCustomNativeAd.getBidPrice());
                }
                arrayList.add(c2517b);
            }
            loadSuccess(arrayList);
            return;
        }
        loadFail(-5004, AOLErrorUtil.getErrorMsg(200000));
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: a */
    public void mo6880a() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClick();
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a
    /* JADX INFO: renamed from: a */
    public void mo6881a(int i, String str) {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5100, "type:" + getType() + ";code:" + i + ";message:" + str);
        }
    }
}
