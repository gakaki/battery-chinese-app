package io.dcloud.feature.gg;

import android.text.TextUtils;
import com.alipay.sdk.m.b0.d;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.DHInterface.IWaiter;
import io.dcloud.feature.gg.dcloud.AolFeatureImpl;
import io.dcloud.p.s3;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class AolFeatureImplMgr implements IReflectAble, IWaiter {
    public static final /* synthetic */ int a = 0;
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
        if (!str.equals("onWillCloseSplash") && !str.equals(d.o)) {
            return str.equals("adc") ? Boolean.valueOf(s3.a()) : objDoForFeature;
        }
        clearAdType();
        return objDoForFeature;
    }
}
