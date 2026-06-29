package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fi */
/* JADX INFO: compiled from: BasicLBSRestHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0636fi<T, V> extends AbstractC0635fh<T, V> {
    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected abstract V mo1841a(String str) throws AMapException;

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected abstract String mo1842c();

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        return null;
    }

    public AbstractC0636fi(Context context, T t) {
        super(context, t);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public byte[] getEntityBytes() {
        try {
            String strMo1842c = mo1842c();
            StringBuffer stringBuffer = new StringBuffer();
            if (strMo1842c != null) {
                stringBuffer.append(strMo1842c);
                stringBuffer.append("&");
            }
            stringBuffer.append("language=").append(ServiceSettings.getInstance().getLanguage());
            String string = stringBuffer.toString();
            String strM1875c = m1875c(string);
            StringBuffer stringBuffer2 = new StringBuffer();
            stringBuffer2.append(string);
            String strM2481a = C0719ik.m2481a();
            stringBuffer2.append("&ts=".concat(String.valueOf(strM2481a)));
            stringBuffer2.append("&scode=" + C0719ik.m2483a(this.f1030e, strM2481a, strM1875c));
            return stringBuffer2.toString().getBytes("utf-8");
        } catch (Throwable th) {
            C0644fq.m1911a(th, "ProtocalHandler", "getEntity");
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0635fh, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap();
        map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
        map.put("Accept-Encoding", "gzip");
        map.put(IWebview.USER_AGENT, "AMAP SDK Android Search 9.7.2");
        map.put("X-INFO", C0719ik.m2489b(this.f1030e));
        map.put("platinfo", String.format("platform=Android&sdkversion=%s&product=%s", "9.7.2", "sea"));
        map.put("logversion", "2.1");
        return map;
    }

    /* JADX INFO: renamed from: c */
    private static String m1875c(String str) {
        String[] strArrSplit = str.split("&");
        Arrays.sort(strArrSplit);
        StringBuffer stringBuffer = new StringBuffer();
        for (String str2 : strArrSplit) {
            stringBuffer.append(m1876d(str2));
            stringBuffer.append("&");
        }
        String string = stringBuffer.toString();
        return string.length() > 1 ? (String) string.subSequence(0, string.length() - 1) : str;
    }

    /* JADX INFO: renamed from: b */
    protected static String m1874b(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLEncoder.encode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            C0644fq.m1911a(e, "ProtocalHandler", "strEncoderUnsupportedEncodingException");
            return "";
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "ProtocalHandler", "strEncoderException");
            return "";
        }
    }

    /* JADX INFO: renamed from: d */
    private static String m1876d(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            C0644fq.m1911a(e, "ProtocalHandler", "strReEncoder");
            return "";
        } catch (Exception e2) {
            C0644fq.m1911a(e2, "ProtocalHandler", "strReEncoderException");
            return "";
        }
    }
}
