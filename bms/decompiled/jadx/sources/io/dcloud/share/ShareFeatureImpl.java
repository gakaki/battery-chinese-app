package io.dcloud.share;

import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;

/* JADX INFO: loaded from: classes2.dex */
public class ShareFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    private C2669a f7220a;

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        return this.f7220a.m7503a(iWebview, str, strArr);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f7220a = new C2669a(absMgr, str);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        C2669a c2669a;
        if (str != null || (c2669a = this.f7220a) == null) {
            return;
        }
        c2669a.m7505a();
    }
}
