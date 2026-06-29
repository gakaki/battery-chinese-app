package io.dcloud.feature.weex_amap.adapter;

import android.text.TextUtils;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.LatLng;
import com.amap.api.services.core.LatLonPoint;
import com.taobao.weex.utils.WXResourceUtils;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class MapResourceUtils {
    public static int getColor(String strColor) {
        if (!TextUtils.isEmpty(strColor) && strColor.length() == 9 && strColor.startsWith("#")) {
            strColor = "#" + strColor.substring(7, 9) + strColor.substring(1, 7);
        }
        return WXResourceUtils.getColor(strColor);
    }

    public static ArrayList<LatLng> crateLatLngs(JSONArray s) {
        LatLng latLngCrateLatLng;
        ArrayList<LatLng> arrayList = new ArrayList<>();
        for (int i = 0; i < s.size(); i++) {
            try {
                Object obj = s.get(i);
                if (obj != null && (obj instanceof JSONObject) && (latLngCrateLatLng = crateLatLng((JSONObject) obj)) != null) {
                    arrayList.add(latLngCrateLatLng);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return arrayList;
    }

    public static LatLng crateLatLng(JSONObject item) {
        if (item == null || !item.containsKey(Constant.JSONKEY.LATITUDE) || !item.containsKey(Constant.JSONKEY.LONGITUDE)) {
            return null;
        }
        try {
            return new LatLng(item.getDouble(Constant.JSONKEY.LATITUDE).doubleValue(), item.getDouble(Constant.JSONKEY.LONGITUDE).doubleValue());
        } catch (Exception unused) {
            return null;
        }
    }

    public static JSONObject createJsLatLng(LatLng latLng) {
        JSONObject jSONObject = new JSONObject();
        if (latLng != null) {
            jSONObject.put(Constant.JSONKEY.LATITUDE, (Object) Double.valueOf(latLng.latitude));
            jSONObject.put(Constant.JSONKEY.LONGITUDE, (Object) Double.valueOf(latLng.longitude));
        }
        return jSONObject;
    }

    public static LatLonPoint createLatLonPoint(JSONObject item) {
        if (item == null || !item.containsKey(Constant.JSONKEY.LATITUDE) || !item.containsKey(Constant.JSONKEY.LONGITUDE)) {
            return null;
        }
        try {
            return new LatLonPoint(item.getDouble(Constant.JSONKEY.LATITUDE).doubleValue(), item.getDouble(Constant.JSONKEY.LONGITUDE).doubleValue());
        } catch (Exception unused) {
            return null;
        }
    }

    public static LatLng crateLatLng(Object latitude, Object longitude) {
        if (latitude == null || longitude == null) {
            return null;
        }
        try {
            return new LatLng(Double.valueOf(latitude.toString()).doubleValue(), Double.valueOf(longitude.toString()).doubleValue());
        } catch (Exception unused) {
            return null;
        }
    }

    public static boolean equalsLatLng(LatLng lat1, LatLng lat2) {
        return lat1 != null && lat2 != null && lat1.latitude == lat2.latitude && lat2.longitude == lat1.longitude;
    }

    public static int getJSONIntValue(String value) {
        try {
            try {
                try {
                    return Integer.parseInt(value);
                } catch (Exception unused) {
                    return (int) Double.parseDouble(value);
                }
            } catch (Exception unused2) {
                return (int) Float.parseFloat(value);
            }
        } catch (Exception unused3) {
            return 0;
        }
    }

    public static Object getId(String value) {
        try {
            try {
                return Integer.valueOf(Integer.parseInt(value));
            } catch (Exception unused) {
                return Integer.valueOf((int) Float.parseFloat(value));
            }
        } catch (Exception unused2) {
            return value;
        }
    }
}
