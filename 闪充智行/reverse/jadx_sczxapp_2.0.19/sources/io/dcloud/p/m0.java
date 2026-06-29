package io.dcloud.p;

import android.app.Activity;
import android.view.ViewGroup;
import io.dcloud.api.custom.UniAdCustomAdapter;
import io.dcloud.api.custom.base.UniAdPrivacyConfig;
import io.dcloud.api.custom.base.UniAdSlot;
import io.dcloud.api.custom.type.UniAdCustomBaseLoader;
import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p.v1;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.AdUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class m0 extends DCBaseAOLLoader implements v1, v1.a {
    private JSONObject I;
    private UniAdCustomAdapter J;
    private UniAdCustomBaseLoader K;

    public m0(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingFail(int i, int i2, int i3) {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.K;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.onBidFail(i, i3);
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void biddingSuccess(int i, int i2) {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.K;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.onBidSuccess(i, i2);
        }
    }

    @Override // io.dcloud.p.v1
    public void d() {
        loadSuccess();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void destroy() {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.K;
        if (uniAdCustomBaseLoader != null) {
            uniAdCustomBaseLoader.destroy();
        }
    }

    @Override // io.dcloud.p.v1
    public int f() {
        return isSlotSupportBidding() ? 1 : 0;
    }

    @Override // io.dcloud.p.v1.a
    public void g() {
        if (getVideoAdCallback() instanceof y3) {
            ((y3) getVideoAdCallback()).onReward(new JSONObject());
        }
    }

    @Override // io.dcloud.p.v1
    public void h() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onVideoPlayEnd();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    protected void init(String str, String str2) {
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public boolean isValid() {
        UniAdCustomBaseLoader uniAdCustomBaseLoader = this.K;
        return uniAdCustomBaseLoader != null && uniAdCustomBaseLoader.isReady();
    }

    @Override // io.dcloud.p.v1
    public void j() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClose();
        }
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
        a(getActivity(), uniAdSlot);
    }

    @Override // io.dcloud.p.v1
    public void onAdClicked() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onClick();
        }
    }

    @Override // io.dcloud.p.v1
    public void onAdShow() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShow();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public int p() {
        return super.p();
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void show(Activity activity) {
        if (isValid()) {
            this.K.show(activity);
        } else if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5008, AOLErrorUtil.getErrorMsg(-5008));
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void showIn(ViewGroup viewGroup) {
        if (isValid()) {
            this.K.show(viewGroup);
        } else if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5008, AOLErrorUtil.getErrorMsg(-5008));
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public boolean t() {
        return true;
    }

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class a implements UniAdCustomAdapter.a {
        final /* synthetic */ Activity a;
        final /* synthetic */ UniAdSlot b;

        a(Activity activity, UniAdSlot uniAdSlot) {
            this.a = activity;
            this.b = uniAdSlot;
        }

        @Override // io.dcloud.api.custom.UniAdCustomAdapter.a
        public void a() {
            m0.this.K.a(this.a, this.b, m0.this);
            m0.this.J.removeInitListener(this);
        }

        @Override // io.dcloud.api.custom.UniAdCustomAdapter.a
        public void a(int i, String str) {
            m0.this.loadFail(i, str);
            m0.this.J.removeInitListener(this);
        }
    }

    public void a(UniAdCustomBaseLoader uniAdCustomBaseLoader) {
        this.K = uniAdCustomBaseLoader;
    }

    @Override // io.dcloud.p.v1
    public void b(int i, String str) {
        loadFail(i, str);
    }

    public void a(Activity activity, UniAdSlot uniAdSlot) {
        if (this.K != null) {
            UniAdCustomAdapter uniAdCustomAdapter = this.J;
            if (uniAdCustomAdapter != null) {
                if (uniAdCustomAdapter.isInitSuccess()) {
                    this.K.a(activity, uniAdSlot, this);
                    return;
                }
                this.J.addInitListener(new a(activity, uniAdSlot));
                try {
                    this.J.setPrivacyConfig(new UniAdPrivacyConfig(AdUtil.getCustomPrivacyConfig()));
                    this.J.init(getActivity(), this.I);
                    return;
                } catch (Exception unused) {
                    loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
                    return;
                }
            }
            loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
            return;
        }
        loadFail(-4001, AOLErrorUtil.getErrorMsg(-4001));
    }

    @Override // io.dcloud.p.v1
    public void b() {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onSkip();
        }
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOLLoader
    public void a(IAdAdapter iAdAdapter, JSONObject jSONObject) {
        this.J = (UniAdCustomAdapter) iAdAdapter;
        this.I = jSONObject;
    }

    @Override // io.dcloud.p.v1
    public void a(List list) {
        if (list != null && !list.isEmpty()) {
            ArrayList arrayList = new ArrayList();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                UniAdCustomNativeAd uniAdCustomNativeAd = (UniAdCustomNativeAd) it.next();
                n0 n0Var = new n0(getSlot(), getActivity());
                n0Var.a(uniAdCustomNativeAd);
                if (isSlotSupportBidding()) {
                    n0Var.setBiddingECPM(uniAdCustomNativeAd.getBidPrice());
                }
                arrayList.add(n0Var);
            }
            loadSuccess(arrayList);
            return;
        }
        loadFail(-5004, AOLErrorUtil.getErrorMsg(200000));
    }

    @Override // io.dcloud.p.v1
    public void a(int i, String str) {
        if (getVideoAdCallback() != null) {
            getVideoAdCallback().onShowError(-5100, "type:" + getType() + ";code:" + i + ";message:" + str);
        }
    }
}
