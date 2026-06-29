package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.android.agoo.message.MessageService;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: ShareUrlSearchHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class au extends e<String, String> {
    private String g;

    @Override // com.amap.api.col.s.e
    protected final String a_() {
        return null;
    }

    @Override // com.amap.api.col.s.e
    protected final /* synthetic */ String a(String str) throws AMapException {
        return b(str);
    }

    public au(Context context, String str) {
        super(context, str);
        this.g = str;
    }

    @Override // com.amap.api.col.s.e, com.amap.api.col.s.dz
    public final Map<String, String> f() {
        byte[] bArrA;
        StringBuilder sb = new StringBuilder();
        sb.append("channel=open_api&flag=1");
        sb.append("&address=" + URLEncoder.encode(this.g));
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("open_api1");
        stringBuffer.append(this.g);
        stringBuffer.append("@8UbJH6N2szojnTHONAWzB6K7N1kaj7Y0iUMarxac");
        String strA = ce.a(stringBuffer.toString());
        sb.append("&sign=");
        sb.append(strA.toUpperCase(Locale.US));
        sb.append("&output=json");
        try {
            bArrA = be.a(sb.toString().getBytes("utf-8"), "Yaynpa84IKOfasFx".getBytes("utf-8"));
        } catch (UnsupportedEncodingException e) {
            n.a(e, "ShareUrlSearchHandler", "getParams");
            bArrA = null;
        }
        HashMap map = new HashMap();
        map.put("ent", "2");
        map.put("in", cb.b(bArrA));
        map.put("keyt", "openapi");
        return map;
    }

    private static String b(String str) throws AMapException {
        try {
            JSONObject jSONObject = new JSONObject(str);
            String strA = v.a(jSONObject, "code");
            String strA2 = v.a(jSONObject, "message");
            if ("1".equals(strA)) {
                return v.a(jSONObject, "transfer_url");
            }
            if (MessageService.MSG_DB_READY_REPORT.equals(strA)) {
                throw new AMapException(AMapException.AMAP_SERVICE_UNKNOWN_ERROR, 0, strA2);
            }
            if ("2".equals(strA)) {
                throw new AMapException(AMapException.AMAP_SHARE_FAILURE, 0, strA2);
            }
            if ("3".equals(strA)) {
                throw new AMapException(AMapException.AMAP_SERVICE_INVALID_PARAMS, 0, strA2);
            }
            if (MessageService.MSG_ACCS_READY_REPORT.equals(strA)) {
                throw new AMapException("用户签名未通过", 0, strA2);
            }
            if ("5".equals(strA)) {
                throw new AMapException(AMapException.AMAP_SHARE_LICENSE_IS_EXPIRED, 0, strA2);
            }
            return null;
        } catch (JSONException e) {
            n.a(e, "ShareUrlSearchHandler", "paseJSON");
            return null;
        }
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.g();
    }
}
