package io.dcloud.p093js.geolocation;

import android.content.Context;
import android.util.Log;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;

/* JADX INFO: renamed from: io.dcloud.js.geolocation.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2560a {

    /* JADX INFO: renamed from: a */
    AbsMgr f6825a;

    /* JADX INFO: renamed from: b */
    GeoManagerBase f6826b = null;

    /* JADX INFO: renamed from: c */
    GeoManagerBase f6827c = null;

    /* JADX INFO: renamed from: d */
    GeoManagerBase f6828d = null;

    /* JADX INFO: renamed from: e */
    boolean f6829e = false;

    public C2560a(AbsMgr absMgr) {
        this.f6825a = absMgr;
    }

    /* JADX INFO: renamed from: a */
    private GeoManagerBase m7179a(String str) {
        GeoManagerBase geoManagerBase;
        try {
            return (!str.equals("io.dcloud.js.geolocation.amap.AMapGeoManager") || (geoManagerBase = (GeoManagerBase) PlatformUtil.invokeMethod(str, "getInstance", null, new Class[]{Context.class}, new Object[]{this.f6825a.getContext()})) == null) ? (GeoManagerBase) Class.forName(str).getConstructor(Context.class).newInstance(this.f6825a.getContext()) : geoManagerBase;
        } catch (Exception unused) {
            Log.w("geoLoaction", str + " exception");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public String m7180a(IWebview iWebview, String str, String[] strArr) {
        GeoManagerBase geoManagerBaseM7178a;
        if ("clearWatch".equals(str)) {
            GeoManagerBase geoManagerBase = this.f6828d;
            if (geoManagerBase == null || !geoManagerBase.hasKey(strArr[0])) {
                GeoManagerBase geoManagerBase2 = this.f6827c;
                if (geoManagerBase2 == null || !geoManagerBase2.hasKey(strArr[0])) {
                    GeoManagerBase geoManagerBase3 = this.f6826b;
                    geoManagerBaseM7178a = (geoManagerBase3 == null || !geoManagerBase3.hasKey(strArr[0])) ? null : this.f6826b;
                } else {
                    geoManagerBaseM7178a = this.f6827c;
                }
            } else {
                geoManagerBaseM7178a = this.f6828d;
            }
        } else {
            geoManagerBaseM7178a = m7178a(iWebview, strArr[4], strArr[3], strArr[0]);
        }
        if (geoManagerBaseM7178a != null) {
            geoManagerBaseM7178a.execute(iWebview, str, strArr);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private GeoManagerBase m7178a(IWebview iWebview, String str, String str2, String str3) {
        GeoManagerBase geoManagerBaseM7179a;
        if (PdrUtil.isEmpty(str2)) {
            str2 = "wgs84";
        }
        if (PdrUtil.isEmpty(str)) {
            if (PdrUtil.isEquals(str2, "wgs84")) {
                geoManagerBaseM7179a = this.f6828d;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.system.LocalGeoManager");
                }
                this.f6828d = geoManagerBaseM7179a;
            } else if (PdrUtil.isEquals(str2, "gcj02")) {
                geoManagerBaseM7179a = this.f6827c;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.amap.AMapGeoManager");
                }
                this.f6827c = geoManagerBaseM7179a;
                if (geoManagerBaseM7179a == null) {
                    if (geoManagerBaseM7179a == null) {
                        geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.baidu.BaiduGeoManager");
                    }
                    this.f6827c = geoManagerBaseM7179a;
                }
            } else if (PdrUtil.isEquals(str2, "bd09") || PdrUtil.isEquals(str2, "bd09ll") || PdrUtil.isEquals(str2, "gcj02")) {
                geoManagerBaseM7179a = this.f6827c;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.baidu.BaiduGeoManager");
                }
                this.f6827c = geoManagerBaseM7179a;
            } else {
                geoManagerBaseM7179a = null;
            }
            if (geoManagerBaseM7179a == null) {
                Deprecated_JSUtil.execCallback(iWebview, str3, DOMException.toJSON(18, "not support " + str2), JSUtil.ERROR, true, false);
            }
        } else {
            if (PdrUtil.isEquals("baidu", str)) {
                geoManagerBaseM7179a = this.f6826b;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.baidu.BaiduGeoManager");
                }
                this.f6826b = geoManagerBaseM7179a;
            } else if (PdrUtil.isEquals("amap", str)) {
                geoManagerBaseM7179a = this.f6827c;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.amap.AMapGeoManager");
                }
                this.f6827c = geoManagerBaseM7179a;
            } else {
                geoManagerBaseM7179a = this.f6828d;
                if (geoManagerBaseM7179a == null) {
                    geoManagerBaseM7179a = m7179a("io.dcloud.js.geolocation.system.LocalGeoManager");
                }
                this.f6828d = geoManagerBaseM7179a;
            }
            if (geoManagerBaseM7179a == null) {
                Deprecated_JSUtil.execCallback(iWebview, str3, DOMException.toJSON(17, DOMException.MSG_GEOLOCATION_PROVIDER_ERROR), JSUtil.ERROR, true, false);
            }
        }
        return geoManagerBaseM7179a;
    }

    /* JADX INFO: renamed from: a */
    public void m7181a() {
        GeoManagerBase geoManagerBase = this.f6826b;
        if (geoManagerBase != null) {
            geoManagerBase.onDestroy();
        }
        GeoManagerBase geoManagerBase2 = this.f6828d;
        if (geoManagerBase2 != null) {
            geoManagerBase2.onDestroy();
        }
        GeoManagerBase geoManagerBase3 = this.f6827c;
        if (geoManagerBase3 != null) {
            geoManagerBase3.onDestroy();
        }
    }
}
