package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.util.ExifInterface;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gx */
/* JADX INFO: compiled from: ShareUrlSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0678gx extends AbstractC0635fh<String, String> {

    /* JADX INFO: renamed from: g */
    private String f1174g;

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ String mo1841a(String str) throws AMapException {
        return m2178b(str);
    }

    public C0678gx(Context context, String str) {
        super(context, str);
        this.f1174g = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        byte[] bArrM2241a;
        StringBuilder sb = new StringBuilder("channel=open_api&flag=1");
        sb.append("&address=" + URLEncoder.encode(this.f1174g));
        StringBuffer stringBuffer = new StringBuffer("open_api1");
        stringBuffer.append(this.f1174g).append("@8UbJH6N2szojnTHONAWzB6K7N1kaj7Y0iUMarxac");
        String strM2591b = C0724ip.m2591b(stringBuffer.toString());
        sb.append("&sign=");
        sb.append(strM2591b.toUpperCase(Locale.US));
        sb.append("&output=json");
        try {
            bArrM2241a = C0689hh.m2241a(sb.toString().getBytes("utf-8"), "Yaynpa84IKOfasFx".getBytes("utf-8"));
        } catch (UnsupportedEncodingException e) {
            C0644fq.m1911a(e, "ShareUrlSearchHandler", "getParams");
            bArrM2241a = null;
        }
        HashMap map = new HashMap();
        map.put("ent", ExifInterface.GPS_MEASUREMENT_2D);
        map.put("in", C0721im.m2568b(bArrM2241a));
        map.put("keyt", "openapi");
        return map;
    }

    /* JADX INFO: renamed from: b */
    private static String m2178b(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            String strM1946a = C0652fy.m1946a(jSONObject, "code");
            String strM1946a2 = C0652fy.m1946a(jSONObject, "message");
            if ("1".equals(strM1946a)) {
                return C0652fy.m1946a(jSONObject, "transfer_url");
            }
            if (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(strM1946a)) {
                throw new AMapException(AMapException.AMAP_SERVICE_UNKNOWN_ERROR, 0, strM1946a2);
            }
            if (ExifInterface.GPS_MEASUREMENT_2D.equals(strM1946a)) {
                throw new AMapException(AMapException.AMAP_SHARE_FAILURE, 0, strM1946a2);
            }
            if (ExifInterface.GPS_MEASUREMENT_3D.equals(strM1946a)) {
                throw new AMapException(AMapException.AMAP_SERVICE_INVALID_PARAMS, 0, strM1946a2);
            }
            if ("4".equals(strM1946a)) {
                throw new AMapException("用户签名未通过", 0, strM1946a2);
            }
            if ("5".equals(strM1946a)) {
                throw new AMapException(AMapException.AMAP_SHARE_LICENSE_IS_EXPIRED, 0, strM1946a2);
            }
            return null;
        } catch (JSONException e) {
            C0644fq.m1911a(e, "ShareUrlSearchHandler", "paseJSON");
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1902g();
    }
}
