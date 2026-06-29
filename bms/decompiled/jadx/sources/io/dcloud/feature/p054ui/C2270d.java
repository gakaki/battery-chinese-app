package io.dcloud.feature.p054ui;

import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.PdrUtil;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.ui.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2270d extends AbstractC2268b implements IEventCallback {

    /* JADX INFO: renamed from: u */
    ArrayList<IFrameView> f6053u;

    /* JADX INFO: renamed from: v */
    IFrameView f6054v;

    public C2270d(String str, ArrayList<IFrameView> arrayList, JSONObject jSONObject) {
        super(str);
        this.f6053u = arrayList;
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: a */
    public void mo6229a(int i, int i2, int i3, int i4, int i5, int i6) {
    }

    /* JADX INFO: renamed from: a */
    public void m6293a(IFrameView iFrameView) {
        this.f6054v = iFrameView;
    }

    /* JADX INFO: renamed from: a */
    public void m6294a(boolean z) {
        this.f6054v.setVisible(z, true);
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: d */
    public AdaFrameItem mo6238d() {
        return (AdaFrameItem) this.f6054v;
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: e */
    protected void mo6239e() {
    }

    /* JADX INFO: renamed from: i */
    public void m6295i() {
        this.f5974j.m6214c(this.f6054v);
        for (IFrameView iFrameView : this.f6053u) {
            this.f5974j.m6214c(iFrameView);
            ((AdaFrameView) iFrameView).isChildOfFrameView = true;
        }
    }

    @Override // io.dcloud.common.DHInterface.IEventCallback
    public Object onCallBack(String str, Object obj) {
        if (PdrUtil.isEquals(str, AbsoluteConst.EVENTS_PAGER_SELECTED)) {
            m6234a(str, PdrUtil.isEmpty(obj) ? null : String.valueOf(obj), false);
        }
        return null;
    }

    @Override // io.dcloud.feature.p054ui.AbstractC2268b
    /* JADX INFO: renamed from: a */
    public String mo6228a(IWebview iWebview, String str, JSONArray jSONArray) {
        try {
            if ("addEventListener".equals(str) && iWebview != null) {
                m6231a(jSONArray.getString(1), jSONArray.getString(0), this.f5973i.get(iWebview.getWebviewANID()));
            } else {
                "setSelectIndex".equals(str);
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
