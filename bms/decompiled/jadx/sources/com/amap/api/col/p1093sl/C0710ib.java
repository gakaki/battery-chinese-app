package com.amap.api.col.p1093sl;

import com.amap.api.maps.AMapUtils;
import com.amap.api.maps.model.LatLng;
import com.amap.api.services.core.AMapException;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.feature.p053gg.dcloud.ADSim;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ib */
/* JADX INFO: compiled from: CoreUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0710ib {

    /* JADX INFO: renamed from: a */
    private static String[] f1404a = {"com.amap.api.trace", "com.amap.api.trace.core"};

    /* JADX INFO: renamed from: a */
    public static void m2356a(String str) throws C0706hy {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("errcode")) {
                m2355a(jSONObject.getInt("errcode"), jSONObject.getString("errmsg"));
                return;
            }
            if (jSONObject.has("status") && jSONObject.has("infocode")) {
                String string = jSONObject.getString("status");
                int i = jSONObject.getInt("infocode");
                if ("1".equals(string)) {
                    return;
                }
                String string2 = jSONObject.getString("info");
                if (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(string)) {
                    m2355a(i, string2);
                }
            }
        } catch (JSONException unused) {
            throw new C0706hy("协议解析错误 - ProtocolException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2355a(int i, String str) throws C0706hy {
        if (i != 0) {
            switch (i) {
                case ADSim.INTISPLSH /* 10000 */:
                    return;
                case GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO /* 10001 */:
                    throw new C0706hy(AMapException.AMAP_INVALID_USER_KEY);
                case GLMapStaticValue.AM_CALLBACK_NEED_NEXTFRAME /* 10002 */:
                    throw new C0706hy(AMapException.AMAP_SERVICE_NOT_AVAILBALE);
                case GLMapStaticValue.AM_CALLBACK_INDOOR_NETWORK_ERR /* 10003 */:
                    throw new C0706hy(AMapException.AMAP_DAILY_QUERY_OVER_LIMIT);
                case 10004:
                    throw new C0706hy(AMapException.AMAP_ACCESS_TOO_FREQUENT);
                case 10005:
                    throw new C0706hy(AMapException.AMAP_INVALID_USER_IP);
                case 10006:
                    throw new C0706hy(AMapException.AMAP_INVALID_USER_DOMAIN);
                case 10007:
                    throw new C0706hy("用户签名未通过");
                case 10008:
                    throw new C0706hy(AMapException.AMAP_INVALID_USER_SCODE);
                case 10009:
                    throw new C0706hy(AMapException.AMAP_USERKEY_PLAT_NOMATCH);
                case 10010:
                    throw new C0706hy(AMapException.AMAP_IP_QUERY_OVER_LIMIT);
                case 10011:
                    throw new C0706hy(AMapException.AMAP_NOT_SUPPORT_HTTPS);
                case 10012:
                    throw new C0706hy(AMapException.AMAP_INSUFFICIENT_PRIVILEGES);
                case 10013:
                    throw new C0706hy(AMapException.AMAP_USER_KEY_RECYCLED);
                default:
                    switch (i) {
                        case BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT /* 20000 */:
                            throw new C0706hy(AMapException.AMAP_SERVICE_INVALID_PARAMS);
                        case 20001:
                            throw new C0706hy(AMapException.AMAP_SERVICE_MISSING_REQUIRED_PARAMS);
                        case 20002:
                            throw new C0706hy(AMapException.AMAP_SERVICE_ILLEGAL_REQUEST);
                        case 20003:
                            throw new C0706hy(AMapException.AMAP_SERVICE_UNKNOWN_ERROR);
                        default:
                            switch (i) {
                                case HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT /* 30000 */:
                                    throw new C0706hy(AMapException.AMAP_ENGINE_RESPONSE_ERROR);
                                case 30001:
                                    throw new C0706hy(AMapException.AMAP_ENGINE_RESPONSE_DATA_ERROR);
                                case 30002:
                                    throw new C0706hy(AMapException.AMAP_ENGINE_CONNECT_TIMEOUT);
                                case 30003:
                                    throw new C0706hy(AMapException.AMAP_ENGINE_RETURN_TIMEOUT);
                                default:
                                    throw new C0706hy(str);
                            }
                    }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static int m2354a(List<LatLng> list) {
        int i = 0;
        if (list == null || list.size() == 0) {
            return 0;
        }
        int iCalculateLineDistance = 0;
        while (i < list.size() - 1) {
            LatLng latLng = list.get(i);
            i++;
            LatLng latLng2 = list.get(i);
            if (latLng == null || latLng2 == null) {
                break;
            }
            iCalculateLineDistance = (int) (iCalculateLineDistance + AMapUtils.calculateLineDistance(latLng, latLng2));
        }
        return iCalculateLineDistance;
    }
}
