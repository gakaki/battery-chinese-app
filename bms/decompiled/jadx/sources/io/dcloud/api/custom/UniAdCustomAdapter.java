package io.dcloud.api.custom;

import android.app.Activity;
import android.content.Context;
import io.dcloud.api.custom.type.UniAdCustomBaseLoader;
import io.dcloud.api.custom.type.draw.UniAdCustomDrawAdLoader;
import io.dcloud.api.custom.type.feed.UniAdCustomNativeAdLoader;
import io.dcloud.api.custom.type.full.UniAdCustomFullScreenVideoLoader;
import io.dcloud.api.custom.type.interstitial.UniAdCustomInterstitialLoader;
import io.dcloud.api.custom.type.reward.UniAdCustomRewardLoader;
import io.dcloud.api.custom.type.splash.UniAdCustomSplashLoader;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.C2516a;
import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class UniAdCustomAdapter implements IAdAdapter {

    /* JADX INFO: renamed from: a */
    private boolean f4766a = false;

    /* JADX INFO: renamed from: b */
    private final List<InterfaceC1850a> f4767b = new ArrayList();

    /* JADX INFO: renamed from: io.dcloud.api.custom.UniAdCustomAdapter$a */
    public interface InterfaceC1850a {
        /* JADX INFO: renamed from: a */
        void mo5123a();

        /* JADX INFO: renamed from: a */
        void mo5124a(int i, String str);
    }

    public final void addInitListener(InterfaceC1850a interfaceC1850a) {
        if (this.f4767b.contains(interfaceC1850a)) {
            return;
        }
        this.f4767b.add(interfaceC1850a);
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public final DCBaseAOLLoader getAd(Activity activity, DCloudAOLSlot dCloudAOLSlot) {
        UniAdCustomBaseLoader adsByType = getAdsByType(dCloudAOLSlot.getType());
        if (adsByType == null) {
            return null;
        }
        int type = dCloudAOLSlot.getType();
        if (type != 1) {
            if (type != 4) {
                if (type != 7) {
                    if (type != 15) {
                        if (type != 9) {
                            if (type != 10 || !(adsByType instanceof UniAdCustomDrawAdLoader)) {
                                return null;
                            }
                        } else if (!(adsByType instanceof UniAdCustomRewardLoader)) {
                            return null;
                        }
                    } else if (!(adsByType instanceof UniAdCustomInterstitialLoader)) {
                        return null;
                    }
                } else if (!(adsByType instanceof UniAdCustomFullScreenVideoLoader)) {
                    return null;
                }
            } else if (!(adsByType instanceof UniAdCustomNativeAdLoader)) {
                return null;
            }
        } else if (!(adsByType instanceof UniAdCustomSplashLoader)) {
            return null;
        }
        C2516a c2516a = new C2516a(dCloudAOLSlot, activity);
        c2516a.m6883a(adsByType);
        return c2516a;
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public final String getAdapterSDKVersion() {
        return String.valueOf(getAdapterVersion());
    }

    public abstract int getAdapterVersion();

    public abstract UniAdCustomBaseLoader getAdsByType(int i);

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public abstract String getSDKVersion();

    public abstract void init(Context context, JSONObject jSONObject);

    public final boolean isInitSuccess() {
        return this.f4766a;
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public final boolean isSupport() {
        return true;
    }

    public final void removeInitListener(InterfaceC1850a interfaceC1850a) {
        this.f4767b.remove(interfaceC1850a);
    }

    @Override // io.dcloud.sdk.core.adapter.IAdAdapter
    public final void updatePrivacyConfig(DCloudAOLManager.PrivacyConfig privacyConfig) {
    }

    public final void onInitFail(int i, String str) {
        this.f4766a = false;
        Iterator<InterfaceC1850a> it = this.f4767b.iterator();
        while (it.hasNext()) {
            it.next().mo5124a(i, str);
        }
    }

    public final void onInitSuccess() {
        this.f4766a = true;
        Iterator<InterfaceC1850a> it = this.f4767b.iterator();
        while (it.hasNext()) {
            it.next().mo5123a();
        }
    }
}
