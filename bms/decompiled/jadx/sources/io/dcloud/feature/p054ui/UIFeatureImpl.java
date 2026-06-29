package io.dcloud.feature.p054ui;

import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.BaseFeature;
import io.dcloud.common.DHInterface.IWaiter;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class UIFeatureImpl extends BaseFeature implements IWaiter {

    /* JADX INFO: renamed from: a */
    C2271e f5945a = null;

    @Override // io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        this.f5945a.m6308b(str);
    }

    @Override // io.dcloud.common.DHInterface.IWaiter
    public Object doForFeature(String str, Object obj) {
        C2269c c2269cM6200a;
        if (!"findWebview".equals(str)) {
            return null;
        }
        String[] strArr = (String[]) obj;
        String str2 = strArr[0];
        String str3 = strArr[1];
        C2267a c2267a = this.f5945a.f6057c.get(str2);
        if (c2267a == null || (c2269cM6200a = c2267a.m6200a(str3, str3, str3)) == null) {
            return null;
        }
        return c2269cM6200a.f6020z.obtainWebView();
    }

    @Override // io.dcloud.common.DHInterface.BaseFeature
    public String execute(IWebview iWebview, String str, JSONArray jSONArray) {
        return AbsoluteConst.UNI_SYNC_EXEC_METHOD.equals(str) ? this.f5945a.m6306a(iWebview, str, jSONArray) : this.f5945a.m6307b(iWebview, str, jSONArray);
    }

    @Override // io.dcloud.common.DHInterface.BaseFeature, io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f5945a = new C2271e(absMgr, str);
    }
}
