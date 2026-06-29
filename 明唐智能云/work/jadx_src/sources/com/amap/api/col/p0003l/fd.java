package com.amap.api.col.p0003l;

import androidx.core.app.NotificationCompat;
import com.amap.api.maps.AMapUtils;
import com.amap.api.maps.model.LatLng;
import com.amap.api.services.core.AMapException;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.huawei.hms.common.internal.RequestManager;
import java.util.List;
import org.android.agoo.message.MessageService;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: CoreUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class fd {
    private static String[] a = {"com.amap.api.trace", "com.amap.api.trace.core"};

    public static void a(String str) throws fa {
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.has("errcode")) {
                a(jSONObject.getInt("errcode"), jSONObject.getString("errmsg"));
                return;
            }
            if (jSONObject.has(NotificationCompat.CATEGORY_STATUS) && jSONObject.has("infocode")) {
                String string = jSONObject.getString(NotificationCompat.CATEGORY_STATUS);
                int i = jSONObject.getInt("infocode");
                if ("1".equals(string)) {
                    return;
                }
                String string2 = jSONObject.getString("info");
                if (MessageService.MSG_DB_READY_REPORT.equals(string)) {
                    a(i, string2);
                }
            }
        } catch (JSONException unused) {
            throw new fa("协议解析错误 - ProtocolException");
        }
    }

    private static void a(int i, String str) throws fa {
        if (i != 0) {
            switch (i) {
                case 10000:
                    return;
                case GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO /* 10001 */:
                    throw new fa(AMapException.AMAP_INVALID_USER_KEY);
                case GLMapStaticValue.AM_CALLBACK_NEED_NEXTFRAME /* 10002 */:
                    throw new fa(AMapException.AMAP_SERVICE_NOT_AVAILBALE);
                case GLMapStaticValue.AM_CALLBACK_INDOOR_NETWORK_ERR /* 10003 */:
                    throw new fa(AMapException.AMAP_DAILY_QUERY_OVER_LIMIT);
                case 10004:
                    throw new fa(AMapException.AMAP_ACCESS_TOO_FREQUENT);
                case 10005:
                    throw new fa(AMapException.AMAP_INVALID_USER_IP);
                case 10006:
                    throw new fa(AMapException.AMAP_INVALID_USER_DOMAIN);
                case 10007:
                    throw new fa("用户签名未通过");
                case 10008:
                    throw new fa(AMapException.AMAP_INVALID_USER_SCODE);
                case 10009:
                    throw new fa(AMapException.AMAP_USERKEY_PLAT_NOMATCH);
                case 10010:
                    throw new fa(AMapException.AMAP_IP_QUERY_OVER_LIMIT);
                case RequestManager.NOTIFY_CONNECT_SUCCESS /* 10011 */:
                    throw new fa(AMapException.AMAP_NOT_SUPPORT_HTTPS);
                case RequestManager.NOTIFY_CONNECT_FAILED /* 10012 */:
                    throw new fa(AMapException.AMAP_INSUFFICIENT_PRIVILEGES);
                case RequestManager.NOTIFY_CONNECT_SUSPENDED /* 10013 */:
                    throw new fa(AMapException.AMAP_USER_KEY_RECYCLED);
                default:
                    switch (i) {
                        case 20000:
                            throw new fa(AMapException.AMAP_SERVICE_INVALID_PARAMS);
                        case 20001:
                            throw new fa(AMapException.AMAP_SERVICE_MISSING_REQUIRED_PARAMS);
                        case 20002:
                            throw new fa(AMapException.AMAP_SERVICE_ILLEGAL_REQUEST);
                        case 20003:
                            throw new fa(AMapException.AMAP_SERVICE_UNKNOWN_ERROR);
                        default:
                            switch (i) {
                                case 30000:
                                    throw new fa(AMapException.AMAP_ENGINE_RESPONSE_ERROR);
                                case 30001:
                                    throw new fa(AMapException.AMAP_ENGINE_RESPONSE_DATA_ERROR);
                                case 30002:
                                    throw new fa(AMapException.AMAP_ENGINE_CONNECT_TIMEOUT);
                                case 30003:
                                    throw new fa(AMapException.AMAP_ENGINE_RETURN_TIMEOUT);
                                default:
                                    throw new fa(str);
                            }
                    }
            }
        }
    }

    public static int a(List<LatLng> list) {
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
