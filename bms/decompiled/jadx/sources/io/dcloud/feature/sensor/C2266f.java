package io.dcloud.feature.sensor;

import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.PdrUtil;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.f */
/* JADX INFO: loaded from: classes2.dex */
public class C2266f implements IEventCallback {

    /* JADX INFO: renamed from: a */
    HashMap<IWebview, C2265e> f5944a = new HashMap<>();

    /* JADX INFO: renamed from: a */
    public String m6193a(IWebview iWebview, String str, String[] strArr) {
        C2265e c2265e;
        if (str.equals("getCurrentProximity")) {
            String str2 = strArr[0];
            C2265e c2265e2 = this.f5944a.get(iWebview);
            if (c2265e2 == null) {
                c2265e2 = new C2265e(iWebview);
                this.f5944a.put(iWebview, c2265e2);
            }
            c2265e2.f5942d = str2;
            c2265e2.m6189a();
            return null;
        }
        if (!str.equals("start")) {
            if (!str.equals(Constants.Value.STOP) || (c2265e = this.f5944a.get(iWebview)) == null) {
                return null;
            }
            c2265e.m6192b();
            return null;
        }
        String str3 = strArr[0];
        ((AdaFrameView) iWebview.obtainFrameView()).addFrameViewListener(this);
        C2265e c2265e3 = this.f5944a.get(iWebview);
        if (c2265e3 == null) {
            c2265e3 = new C2265e(iWebview);
            this.f5944a.put(iWebview, c2265e3);
        }
        c2265e3.f5943e = str3;
        c2265e3.m6189a();
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IEventCallback
    public Object onCallBack(String str, Object obj) {
        if ((!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) || !(obj instanceof IWebview)) {
            return null;
        }
        IWebview iWebview = (IWebview) obj;
        C2265e c2265eRemove = this.f5944a.remove(iWebview);
        if (c2265eRemove != null) {
            c2265eRemove.m6192b();
        }
        ((AdaFrameView) iWebview.obtainFrameView()).removeFrameViewListener(this);
        return null;
    }
}
