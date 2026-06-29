package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.cloud.CloudItem;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fm */
/* JADX INFO: compiled from: CloudHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0640fm<T, V> extends AbstractC0636fi<T, V> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0792lc
    public byte[] getEntityBytes() {
        return null;
    }

    public AbstractC0640fm(Context context, T t) {
        super(context, t);
        this.f1026a = false;
    }

    /* JADX INFO: renamed from: a */
    protected static JSONArray m1879a(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        if (jSONObjectOptJSONObject != null) {
            return jSONObjectOptJSONObject.optJSONArray(WXBasicComponentType.LIST);
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    protected static int m1881b(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("data");
        if (jSONObjectOptJSONObject2 == null || (jSONObjectOptJSONObject = jSONObjectOptJSONObject2.optJSONObject("info")) == null) {
            return 0;
        }
        return jSONObjectOptJSONObject.optInt("count");
    }

    /* JADX INFO: renamed from: c */
    protected static CloudItemDetail m1882c(JSONObject jSONObject) throws JSONException {
        CloudItemDetail cloudItemDetail = new CloudItemDetail(C0652fy.m1946a(jSONObject, "id"), new LatLonPoint(jSONObject.optDouble("point_y"), jSONObject.optDouble("point_x")), C0652fy.m1946a(jSONObject, "title"), C0652fy.m1946a(jSONObject, "address"));
        cloudItemDetail.setCreatetime(C0652fy.m1946a(jSONObject, "gmt_create"));
        cloudItemDetail.setUpdatetime(C0652fy.m1946a(jSONObject, "gmt_modified"));
        if (jSONObject.has("_distance")) {
            String strOptString = jSONObject.optString("_distance");
            if (!m1883c(strOptString)) {
                cloudItemDetail.setDistance(Integer.parseInt(strOptString));
            }
        }
        return cloudItemDetail;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
        map.put("Accept-Encoding", "gzip");
        map.put(IWebview.USER_AGENT, "AMAP SDK Android Search 9.7.2");
        map.put("X-INFO", C0719ik.m2489b(this.f1030e));
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "9.7.2", "cloud"));
        map.put("logversion", "2.1");
        return map;
    }

    /* JADX INFO: renamed from: a */
    protected static void m1880a(CloudItem cloudItem, JSONObject jSONObject) {
        Iterator<String> itKeys = jSONObject.keys();
        HashMap<String, String> map = new HashMap<>();
        if (itKeys == null) {
            return;
        }
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            if (next != null) {
                map.put(next.toString(), jSONObject.optString(next.toString()));
            }
        }
        cloudItem.setCustomfield(map);
    }

    /* JADX INFO: renamed from: c */
    private static boolean m1883c(String str) {
        return str == null || str.equals("") || str.equals("[]");
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final V mo1871a(byte[] bArr) throws AMapException {
        String str;
        try {
            str = new String(bArr, "utf-8");
        } catch (Exception e) {
            C0644fq.m1911a(e, "ProtocalHandler", "loadData");
            str = null;
        }
        if (str == null || str.equals("")) {
            return null;
        }
        C0644fq.m1915c(str);
        return mo1841a(str);
    }
}
