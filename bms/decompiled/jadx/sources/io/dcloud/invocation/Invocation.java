package io.dcloud.invocation;

import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.feature.internal.sdk.SDK;

/* JADX INFO: loaded from: classes2.dex */
public class Invocation implements IFeature {

    /* JADX INFO: renamed from: a */
    C2537a f6660a;

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        this.f6660a.m7068a(str);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        return (!SDK.isUniMPSDK() || SDK.isNJS) ? this.f6660a.m7067a(iWebview, str, strArr) : "";
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6660a = new C2537a(absMgr);
    }
}
