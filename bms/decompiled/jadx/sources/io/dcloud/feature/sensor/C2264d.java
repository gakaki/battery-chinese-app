package io.dcloud.feature.sensor;

import android.content.Context;
import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.PdrUtil;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2264d implements IEventCallback {

    /* JADX INFO: renamed from: a */
    private HashMap<IWebview, C2263c> f5937a = new HashMap<>();

    /* JADX INFO: renamed from: b */
    Context f5938b;

    public C2264d(Context context) {
        this.f5938b = context;
    }

    /* JADX INFO: renamed from: a */
    public String m6188a(IWebview iWebview, String str, String[] strArr) {
        if (str.equals("start")) {
            m6187a(iWebview, strArr[0]);
            ((AdaFrameView) iWebview.obtainFrameView()).addFrameViewListener(this);
            return "";
        }
        if (!str.equals(Constants.Value.STOP)) {
            return "";
        }
        m6186a(iWebview);
        return "";
    }

    @Override // io.dcloud.common.DHInterface.IEventCallback
    public Object onCallBack(String str, Object obj) {
        if ((!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) || !(obj instanceof IWebview)) {
            return null;
        }
        IWebview iWebview = (IWebview) obj;
        m6186a(iWebview);
        ((AdaFrameView) iWebview.obtainFrameView()).removeFrameViewListener(this);
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m6187a(IWebview iWebview, String str) {
        C2263c c2263c = this.f5937a.get(iWebview);
        if (c2263c == null) {
            c2263c = new C2263c(iWebview, str);
            this.f5937a.put(iWebview, c2263c);
        }
        c2263c.m6182a();
    }

    /* JADX INFO: renamed from: a */
    private void m6186a(IWebview iWebview) {
        C2263c c2263cRemove = this.f5937a.remove(iWebview);
        if (c2263cRemove != null) {
            c2263cRemove.m6185b();
        }
    }
}
