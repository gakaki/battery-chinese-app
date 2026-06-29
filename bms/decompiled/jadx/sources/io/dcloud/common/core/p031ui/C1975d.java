package io.dcloud.common.core.p031ui;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.d */
/* JADX INFO: loaded from: classes2.dex */
public class C1975d extends AdaUniWebView {
    protected C1975d(Context context, C1973b c1973b, String str, String str2, JSONObject jSONObject, boolean z) {
        super(context, c1973b.obtainApp(), c1973b, str, str2, jSONObject, z);
        c1973b.f4950q = this;
        c1973b.f4951r = getWebviewParent();
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaUniWebView, io.dcloud.common.DHInterface.IWebview
    public IApp obtainApp() {
        if (obtainFrameView() != null) {
            return obtainFrameView().obtainApp();
        }
        return null;
    }
}
