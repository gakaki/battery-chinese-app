package com.amap.api.col.p0003l;

import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.Arrays;
import java.util.Hashtable;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: compiled from: BaseTileRequest.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class df extends db {
    @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
    public Map<String, String> getParams() {
        return null;
    }

    public df() {
        setProxy(ft.a(ab.a));
        setConnectionTimeout(5000);
        setSoTimeout(50000);
    }

    @Override // com.amap.api.col.p0003l.id
    public Map<String, String> getRequestHead() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(HttpHeaders.USER_AGENT, w.c);
        hashtable.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", "9.7.0", "3dmap"));
        hashtable.put("x-INFO", fl.a(ab.a));
        hashtable.put("key", fj.f(ab.a));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }

    protected String appendTsScode(String str) {
        String strA = a(str);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        String strA2 = fl.a();
        stringBuffer.append("&ts=".concat(String.valueOf(strA2)));
        stringBuffer.append("&scode=" + fl.a(ab.a, strA2, strA));
        return stringBuffer.toString();
    }

    private static String a(String str) {
        String[] strArrSplit = str.split("&");
        Arrays.sort(strArrSplit);
        StringBuffer stringBuffer = new StringBuffer();
        for (String str2 : strArrSplit) {
            stringBuffer.append(b(str2));
            stringBuffer.append("&");
        }
        String string = stringBuffer.toString();
        return string.length() > 1 ? (String) string.subSequence(0, string.length() - 1) : str;
    }

    private static String b(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            gy.b(e, "AbstractProtocalHandler", "strReEncoder");
            return "";
        } catch (Exception e2) {
            gy.b(e2, "AbstractProtocalHandler", "strReEncoderException");
            return "";
        }
    }

    @Override // com.amap.api.col.p0003l.id
    public String getIPV6URL() {
        String url = getURL();
        return (url == null || !url.contains("http://restsdk.amap.com/v4/gridmap?")) ? url : dx.a(url);
    }

    @Override // com.amap.api.col.p0003l.id
    public boolean isSupportIPV6() {
        String url = getURL();
        return url != null && url.contains("http://restsdk.amap.com/v4/gridmap?");
    }
}
