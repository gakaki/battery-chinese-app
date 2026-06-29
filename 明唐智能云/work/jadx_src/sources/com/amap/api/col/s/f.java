package com.amap.api.col.s;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: BasicLBSRestHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class f<T, V> extends e<T, V> {
    @Override // com.amap.api.col.s.e
    protected abstract V a(String str) throws AMapException;

    @Override // com.amap.api.col.s.e
    protected abstract String a_();

    @Override // com.amap.api.col.s.e, com.amap.api.col.s.dz
    public Map<String, String> f() {
        return null;
    }

    public f(Context context, T t) {
        super(context, t);
    }

    @Override // com.amap.api.col.s.dz
    public byte[] h() {
        try {
            String strA_ = a_();
            StringBuffer stringBuffer = new StringBuffer();
            if (strA_ != null) {
                stringBuffer.append(strA_);
                stringBuffer.append("&");
            }
            stringBuffer.append("language=");
            stringBuffer.append(ServiceSettings.getInstance().getLanguage());
            String string = stringBuffer.toString();
            String strC = c(string);
            StringBuffer stringBuffer2 = new StringBuffer();
            stringBuffer2.append(string);
            String strA = bz.a();
            stringBuffer2.append("&ts=".concat(String.valueOf(strA)));
            stringBuffer2.append("&scode=" + bz.a(this.e, strA, strC));
            return stringBuffer2.toString().getBytes("utf-8");
        } catch (Throwable th) {
            n.a(th, "ProtocalHandler", "getEntity");
            return null;
        }
    }

    @Override // com.amap.api.col.s.e, com.amap.api.col.s.dz
    public Map<String, String> g() {
        HashMap map = new HashMap();
        map.put("Content-Type", "application/x-www-form-urlencoded");
        map.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        map.put(HttpHeaders.USER_AGENT, "AMAP SDK Android Search 9.7.0");
        map.put("X-INFO", bz.a(this.e));
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "9.7.0", "sea"));
        map.put("logversion", "2.1");
        return map;
    }

    private static String c(String str) {
        String[] strArrSplit = str.split("&");
        Arrays.sort(strArrSplit);
        StringBuffer stringBuffer = new StringBuffer();
        for (String str2 : strArrSplit) {
            stringBuffer.append(e(str2));
            stringBuffer.append("&");
        }
        String string = stringBuffer.toString();
        return string.length() > 1 ? (String) string.subSequence(0, string.length() - 1) : str;
    }

    protected static String b(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLEncoder.encode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            n.a(e, "ProtocalHandler", "strEncoderUnsupportedEncodingException");
            return "";
        } catch (Exception e2) {
            n.a(e2, "ProtocalHandler", "strEncoderException");
            return "";
        }
    }

    private static String e(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            n.a(e, "ProtocalHandler", "strReEncoder");
            return "";
        } catch (Exception e2) {
            n.a(e2, "ProtocalHandler", "strReEncoderException");
            return "";
        }
    }
}
