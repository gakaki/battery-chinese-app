package io.dcloud.common.core.p031ui;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.p033ui.C2004c;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.c */
/* JADX INFO: loaded from: classes2.dex */
class C1974c extends C1973b {

    /* JADX INFO: renamed from: C */
    TabBarWebview f4962C;

    /* JADX INFO: renamed from: D */
    C1973b f4963D;

    C1974c(Context context, C1983l c1983l, IApp iApp, C1972a c1972a, int i, JSONObject jSONObject) {
        super(context, c1983l, iApp, c1972a, i, null);
        TabBarWebview tabBarWebview = new TabBarWebview(context, iApp, c1983l, this, jSONObject);
        this.f4962C = tabBarWebview;
        this.f4950q = tabBarWebview;
        tabBarWebview.setFrameId("tab");
    }

    /* JADX INFO: renamed from: c */
    public void m5347c(C1973b c1973b) {
        if (this.f4962C.isInsertLauch()) {
            this.f4962C.append(c1973b);
            m5348d(c1973b);
        }
    }

    @Override // io.dcloud.common.core.p031ui.C1973b, io.dcloud.common.adapter.p029ui.AdaFrameView, io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void dispose() {
        super.dispose();
        this.f4963D = null;
        this.f4962C = null;
    }

    @Override // io.dcloud.common.core.p031ui.C1973b, io.dcloud.common.adapter.p029ui.AdaFrameView
    protected void initMainView(Context context, int i, Object obj) {
        setMainView(new C2004c(context));
    }

    /* JADX INFO: renamed from: v */
    public C1973b m5349v() {
        return this.f4963D;
    }

    public boolean checkPagePathIsTab(String str) {
        TabBarWebview tabBarWebview = this.f4962C;
        if (tabBarWebview != null) {
            return tabBarWebview.checkPagePathIsTab(str);
        }
        return false;
    }

    public void removeFrameView(C1973b c1973b) {
        TabBarWebview tabBarWebview = this.f4962C;
        if (tabBarWebview != null) {
            tabBarWebview.removeFrameView(c1973b);
        }
    }

    /* JADX INFO: renamed from: d */
    public void m5348d(C1973b c1973b) {
        this.f4963D = c1973b;
        TabBarWebview tabBarWebview = this.f4962C;
        if (tabBarWebview != null) {
            tabBarWebview.tabItemActive(c1973b);
        }
    }
}
