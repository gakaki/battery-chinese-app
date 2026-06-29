package io.dcloud.feature.p053gg;

import android.text.TextUtils;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.DHInterface.IWaiter;
import io.dcloud.feature.p053gg.dcloud.AolFeatureImpl;
import io.dcloud.sdk.core.p096a.C2648a;

/* JADX INFO: loaded from: classes.dex */
public class AolFeatureImplMgr implements IReflectAble, IWaiter {
    static final AolFeatureImplMgr mSingleInstance = new AolFeatureImplMgr();
    String mAdType = null;

    public static IWaiter self() {
        return mSingleInstance;
    }

    public void clearAdType() {
        this.mAdType = null;
    }

    @Override // io.dcloud.common.DHInterface.IWaiter
    public Object doForFeature(String str, Object obj) {
        if (TextUtils.isEmpty(this.mAdType)) {
            this.mAdType = AolSplashUtil.getPlashType();
        }
        Object objDoForFeature = AolFeatureImpl.doForFeature(str, obj);
        if (str.equals("onWillCloseSplash") || str.equals("onBack")) {
            clearAdType();
        } else if (str.equals("adc")) {
            return Boolean.valueOf(C2648a.m7404a());
        }
        return objDoForFeature;
    }
}
