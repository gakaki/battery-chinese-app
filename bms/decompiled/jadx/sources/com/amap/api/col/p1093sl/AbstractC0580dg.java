package com.amap.api.col.p1093sl;

import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.Arrays;
import java.util.Hashtable;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dg */
/* JADX INFO: compiled from: BaseTileRequest.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0580dg extends AbstractC0576dc {
    @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        return null;
    }

    public AbstractC0580dg() {
        setProxy(C0727is.m2626a(C0495ac.f174a));
        setConnectionTimeout(5000);
        setSoTimeout(50000);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IWebview.USER_AGENT, C0883x.f2756c);
        hashtable.put("Accept-Encoding", "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", "10.0.700", "3dmap"));
        hashtable.put("x-INFO", C0719ik.m2482a(C0495ac.f174a));
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(C0495ac.f174a));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }

    protected String appendTsScode(String str) {
        String strM1421a = m1421a(str);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        String strM2481a = C0719ik.m2481a();
        stringBuffer.append("&ts=".concat(String.valueOf(strM2481a)));
        stringBuffer.append("&scode=" + C0719ik.m2483a(C0495ac.f174a, strM2481a, strM1421a));
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    private static String m1421a(String str) {
        String[] strArrSplit = str.split("&");
        Arrays.sort(strArrSplit);
        StringBuffer stringBuffer = new StringBuffer();
        for (String str2 : strArrSplit) {
            stringBuffer.append(m1422b(str2));
            stringBuffer.append("&");
        }
        String string = stringBuffer.toString();
        return string.length() > 1 ? (String) string.subSequence(0, string.length() - 1) : str;
    }

    /* JADX INFO: renamed from: b */
    private static String m1422b(String str) {
        if (str == null) {
            return str;
        }
        try {
            return URLDecoder.decode(str, "utf-8");
        } catch (UnsupportedEncodingException e) {
            C0759jx.m2895c(e, "AbstractProtocalHandler", "strReEncoder");
            return "";
        } catch (Exception e2) {
            C0759jx.m2895c(e2, "AbstractProtocalHandler", "strReEncoderException");
            return "";
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getIPV6URL() {
        String url = getURL();
        return (url == null || !url.contains("http://restsdk.amap.com/v4/gridmap?")) ? url : C0598dy.m1535a(url);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public boolean isSupportIPV6() {
        String url = getURL();
        return url != null && url.contains("http://restsdk.amap.com/v4/gridmap?");
    }
}
