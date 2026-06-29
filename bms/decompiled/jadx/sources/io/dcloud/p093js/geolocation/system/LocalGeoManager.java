package io.dcloud.p093js.geolocation.system;

import android.content.Context;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.p093js.geolocation.GeoManagerBase;

/* JADX INFO: loaded from: classes2.dex */
public class LocalGeoManager extends GeoManagerBase {
    public static final String TAG = "LocalGeoManager";

    /* JADX INFO: renamed from: a */
    private C2564a f6830a;

    /* JADX INFO: renamed from: io.dcloud.js.geolocation.system.LocalGeoManager$a */
    class C2563a implements IEventCallback {
        C2563a() {
        }

        @Override // io.dcloud.common.DHInterface.IEventCallback
        public Object onCallBack(String str, Object obj) {
            if ((!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) || !(obj instanceof IWebview)) {
                return null;
            }
            if (LocalGeoManager.this.f6830a != null) {
                LocalGeoManager.this.f6830a.m7193c(C2564a.f6837f);
            }
            ((AdaFrameView) ((IWebview) obj).obtainFrameView()).removeFrameViewListener(this);
            return null;
        }
    }

    public LocalGeoManager(Context context) {
        super(context);
    }

    @Override // io.dcloud.p093js.geolocation.GeoManagerBase
    public String execute(IWebview iWebview, String str, String[] strArr) {
        try {
            if (str.equals("getCurrentPosition")) {
                boolean z = Boolean.parseBoolean(strArr[1]);
                int i = Integer.parseInt(strArr[2]);
                String str2 = strArr.length > 7 ? strArr[6] : "null";
                int i2 = !"null".equals(str2) ? Integer.parseInt(str2) : HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
                if (PdrUtil.isEquals(strArr[3], "wgs84") || PdrUtil.isEmpty(strArr[3])) {
                    getCurrentLocation(iWebview, strArr[0], z, i, i2);
                } else {
                    Deprecated_JSUtil.execCallback(iWebview, strArr[0], StringUtil.format(DOMException.JSON_ERROR_INFO, 17, "only support wgs84"), JSUtil.ERROR, true, false);
                }
            } else if (str.equals("watchPosition")) {
                boolean z2 = Boolean.parseBoolean(strArr[2]);
                iWebview.obtainFrameView().addFrameViewListener(new C2563a());
                boolean z3 = PdrUtil.isEquals(strArr[3], "wgs84") || PdrUtil.isEmpty(strArr[3]);
                String str3 = strArr.length > 7 ? strArr[6] : "null";
                int i3 = !"null".equals(str3) ? Integer.parseInt(str3) : Integer.MAX_VALUE;
                String str4 = strArr.length > 8 ? strArr[7] : "5000";
                int i4 = !str4.equals("null") ? Integer.parseInt(str4) : 5000;
                int i5 = 1000;
                if (i4 >= 1000) {
                    i5 = i4;
                }
                if (z3) {
                    start(iWebview, strArr[0], strArr[1], z2, i3, i5);
                } else {
                    Deprecated_JSUtil.execCallback(iWebview, strArr[0], StringUtil.format(DOMException.JSON_ERROR_INFO, 17, "only support wgs84"), JSUtil.ERROR, true, false);
                }
            } else if (str.equals("clearWatch")) {
                stop(strArr[0]);
            }
        } catch (Exception unused) {
        }
        return "";
    }

    public void getCurrentLocation(IWebview iWebview, String str, boolean z, int i, int i2) {
        m7183b().m7191a(iWebview, i, str, i2);
    }

    public void start(IWebview iWebview, String str, String str2, boolean z, int i, int i2) {
        if (m7183b().m7192b(iWebview, i2, str, i)) {
            this.keySet.add(str2);
        }
    }

    public void stop(String str) {
        if (this.f6830a == null || !this.keySet.contains(str)) {
            return;
        }
        this.keySet.remove(str);
        this.f6830a.m7193c(C2564a.f6837f);
    }

    /* JADX INFO: renamed from: b */
    C2564a m7183b() {
        if (this.f6830a == null) {
            this.f6830a = new C2564a(this.mContext, "");
        }
        return this.f6830a;
    }

    @Override // io.dcloud.p093js.geolocation.GeoManagerBase
    public void onDestroy() {
        C2564a c2564a = this.f6830a;
        if (c2564a != null) {
            c2564a.m7188a();
        }
        this.f6830a = null;
    }
}
