package com.unicom.online.account.kernel;

import android.content.Context;
import android.net.Network;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.constant.AbsoluteConst;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.security.cert.X509Certificate;
import java.util.HashMap;
import java.util.Iterator;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSession;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class y {
    public static boolean a = false;
    public static boolean b = false;

    class a implements HostnameVerifier {
        a() {
        }

        @Override // javax.net.ssl.HostnameVerifier
        public final boolean verify(String str, SSLSession sSLSession) {
            if (!TextUtils.isEmpty(str) && sSLSession != null) {
                try {
                    return ah.a(str, ((X509Certificate) sSLSession.getPeerCertificates()[0]).getSubjectDN().getName());
                } catch (SSLPeerUnverifiedException unused) {
                    ag.b();
                }
            }
            return false;
        }
    }

    private static String a(InputStream inputStream) throws Throwable {
        ByteArrayOutputStream byteArrayOutputStream;
        Throwable th;
        byte[] bArr;
        try {
            byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                try {
                    bArr = new byte[1024];
                } catch (Exception unused) {
                    ag.b();
                    if (byteArrayOutputStream != null) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (Exception unused2) {
                            return null;
                        }
                    }
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    return null;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Exception unused3) {
            byteArrayOutputStream = null;
        } catch (Throwable th3) {
            byteArrayOutputStream = null;
            th = th3;
        }
        while (true) {
            int i = inputStream.read(bArr);
            if (i == -1) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, i);
            th = th2;
            if (byteArrayOutputStream != null) {
                try {
                    byteArrayOutputStream.close();
                } catch (Exception unused4) {
                }
            }
            if (inputStream != null) {
                inputStream.close();
            }
            throw th;
        }
        String str = new String(byteArrayOutputStream.toByteArray());
        try {
            byteArrayOutputStream.close();
            if (inputStream != null) {
                inputStream.close();
            }
        } catch (Exception unused5) {
        }
        return str;
    }

    private static String a(String str) {
        if (!str.contains(":")) {
            return str;
        }
        return Operators.ARRAY_START_STR + str + Operators.ARRAY_END_STR;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0296  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.String b(android.content.Context r18, java.lang.String r19, java.util.HashMap<java.lang.String, java.lang.String> r20, java.lang.Object r21) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 666
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unicom.online.account.kernel.y.b(android.content.Context, java.lang.String, java.util.HashMap, java.lang.Object):java.lang.String");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String a(Context context, String str, HashMap<String, String> map, Object obj) {
        String host;
        String str2;
        String str3;
        HttpsURLConnection httpsURLConnection;
        String message;
        URL url;
        long jCurrentTimeMillis;
        int responseCode;
        StringBuilder sb;
        String queryParameter;
        String strReplaceFirst = str;
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        try {
            host = new URL(strReplaceFirst).getHost();
        } catch (MalformedURLException unused) {
            ag.b();
            host = "";
        }
        if (host.contains(i.g()) && b && a) {
            if (!TextUtils.isEmpty(ah.a)) {
                strReplaceFirst = strReplaceFirst.replaceFirst(i.g(), a(ah.a));
            }
            b = false;
        }
        String str4 = strReplaceFirst;
        if (str4.contains("nisportal")) {
            e.a().a = 1;
        }
        ag.b("\n■★■★■★■★■★■★■★■★■★■\n requestGetHttps() requestUrl - >" + str4.substring(0, 30) + "...\n ...\n ■★■★■★■★■★■★■★■★■★■\n");
        try {
            url = new URL(str4);
            str3 = null;
        } catch (Exception e) {
            e = e;
            str2 = str4;
            str3 = null;
        }
        try {
            httpsURLConnection = (HttpsURLConnection) (obj != null ? ((Network) obj).openConnection(url) : url.openConnection());
            try {
                httpsURLConnection.setDoInput(true);
                httpsURLConnection.setDoOutput(false);
                httpsURLConnection.setUseCaches(false);
                httpsURLConnection.setInstanceFollowRedirects(false);
                httpsURLConnection.setReadTimeout(10000);
                httpsURLConnection.setConnectTimeout(10000);
                httpsURLConnection.setRequestMethod("GET");
                httpsURLConnection.setHostnameVerifier(new a());
                aa.b();
                httpsURLConnection.setInstanceFollowRedirects(true);
                HttpURLConnection.setFollowRedirects(true);
                if (map != null) {
                    for (Iterator<String> it = map.keySet().iterator(); it.hasNext(); it = it) {
                        String next = it.next();
                        httpsURLConnection.setRequestProperty(next, map.get(next));
                    }
                }
                httpsURLConnection.addRequestProperty("Connection", AbsoluteConst.EVENTS_CLOSE);
                ag.b("TAG\thttpsURLConnection.connect();\n");
                g gVar = new g();
                gVar.a = str4.substring(0, str4.indexOf(Operators.CONDITION_IF_STRING));
                gVar.b = System.currentTimeMillis();
                httpsURLConnection.connect();
                gVar.f563c = System.currentTimeMillis();
                gVar.d = 1L;
                e.a().a(gVar);
                ag.b("connect cost:" + (System.currentTimeMillis() - jCurrentTimeMillis2));
                jCurrentTimeMillis = System.currentTimeMillis();
                responseCode = httpsURLConnection.getResponseCode();
                ag.b("\n■★■★■★■★■★■★■★■★■★■\n requestGetHttps() statusCode - >" + responseCode + "\n ■★■★■★■★■★■★■★■★■★■\n");
                sb = new StringBuilder("response cost:");
                str2 = str4;
            } catch (Exception e2) {
                e = e2;
                str2 = str4;
            }
        } catch (Exception e3) {
            e = e3;
            str2 = str4;
            httpsURLConnection = str3;
            try {
                httpsURLConnection.getInputStream().close();
                httpsURLConnection.disconnect();
            } catch (Exception unused2) {
            }
            int iE = ai.e();
            ag.b("\n■★■★■★■★■★■★■★■★■★■\n iRetry = >" + iE + " \n   e-->" + e + "\n ■★■★■★■★■★■★■★■★■★■\n");
            ag.b();
            message = e.getMessage();
            if (message != null || iE >= ai.d()) {
                try {
                    ag.b("catch (Exception e) is  ".concat(String.valueOf(e)));
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("code", 410011);
                    jSONObject.put("msg", "https异常 : ".concat(String.valueOf(message)));
                    jSONObject.put("data", "requestUrl->".concat(String.valueOf(str2)));
                    return jSONObject.toString();
                } catch (Exception unused3) {
                    return str3;
                }
            }
            int iF = ai.f();
            if (message.contains("resolve host") && (host.contains(i.g()) || host.contains(i.h()))) {
                ag.b("resolve host error: retry->" + iF + " times \ne_getMessage=" + message);
                return a(context, (b && a && !TextUtils.isEmpty(ah.a)) ? str2.replaceFirst(i.g(), a(ah.a)) : str2, map, obj);
            }
            StringBuilder sb2 = message.contains("Failed to connect") ? new StringBuilder("Failed to connect error: retry->") : new StringBuilder("other  error: retry->");
            sb2.append(iF);
            sb2.append(" times \ne_getMessage=");
            sb2.append(message);
            ag.b(sb2.toString());
            return a(context, str2, map, obj);
        }
        try {
            sb.append(System.currentTimeMillis() - jCurrentTimeMillis);
            ag.b(sb.toString());
            String string = httpsURLConnection.getURL().toString();
            if (string.contains("ret_url")) {
                queryParameter = Uri.parse(new String(Base64.decode(Uri.parse(string).getQueryParameter("ret_url"), 0))).getQueryParameter("seq");
                ag.b("seq = " + queryParameter + "\nstatusCode = " + responseCode);
            } else {
                queryParameter = "seqAndroidEmpty";
            }
            if (responseCode == 200) {
                InputStream inputStream = httpsURLConnection.getInputStream();
                String str5 = new String(a(inputStream));
                httpsURLConnection.disconnect();
                inputStream.close();
                if (!TextUtils.isEmpty(str5)) {
                    JSONObject jSONObject2 = new JSONObject(str5);
                    if (TextUtils.isEmpty(jSONObject2.optString("seq"))) {
                        jSONObject2.put("seq", queryParameter);
                    }
                    return jSONObject2.toString();
                }
                JSONObject jSONObject3 = new JSONObject();
                jSONObject3.put("code", 410012);
                jSONObject3.put("msg", "outputStr isEmpty");
                jSONObject3.put("seq", queryParameter);
                jSONObject3.put("data", "requestUrl:".concat(String.valueOf(str2)));
                return jSONObject3.toString();
            }
            if (responseCode != 302) {
                JSONObject jSONObject4 = new JSONObject();
                jSONObject4.put("code", 410010);
                jSONObject4.put("msg", "https statusCode NOK ".concat(String.valueOf(responseCode)));
                jSONObject4.put("data", "requestUrl:".concat(String.valueOf(str2)));
                return jSONObject4.toString();
            }
            String str6 = new String(httpsURLConnection.getHeaderField("Location"));
            ag.b("statusCode == 302, redirectUrl is \n".concat(str6));
            ag.b("System.currentTimeMillis() is  \n" + System.currentTimeMillis());
            httpsURLConnection.getInputStream().close();
            httpsURLConnection.disconnect();
            if (!TextUtils.isEmpty(str6)) {
                return str6.startsWith("https") ? a(context, str6, map, obj) : b(context, str6, map, obj);
            }
            JSONObject jSONObject5 = new JSONObject();
            jSONObject5.put("code", 410013);
            jSONObject5.put("msg", "无跳转地址");
            jSONObject5.put("data", host);
            return jSONObject5.toString();
        } catch (Exception e4) {
            e = e4;
            httpsURLConnection.getInputStream().close();
            httpsURLConnection.disconnect();
            int iE2 = ai.e();
            ag.b("\n■★■★■★■★■★■★■★■★■★■\n iRetry = >" + iE2 + " \n   e-->" + e + "\n ■★■★■★■★■★■★■★■★■★■\n");
            ag.b();
            message = e.getMessage();
            if (message != null) {
            }
            ag.b("catch (Exception e) is  ".concat(String.valueOf(e)));
            JSONObject jSONObject6 = new JSONObject();
            jSONObject6.put("code", 410011);
            jSONObject6.put("msg", "https异常 : ".concat(String.valueOf(message)));
            jSONObject6.put("data", "requestUrl->".concat(String.valueOf(str2)));
            return jSONObject6.toString();
        }
    }
}
