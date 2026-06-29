package io.dcloud.feature.sensor;

import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;

/* JADX INFO: loaded from: classes2.dex */
public class AccelerometerFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    private C2262b f5916a;

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        this.f5916a.m6181a(str);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        return this.f5916a.m6179a(iWebview, str, strArr);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f5916a = new C2262b(absMgr.getContext());
    }
}
