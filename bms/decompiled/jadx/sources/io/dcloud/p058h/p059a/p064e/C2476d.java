package io.dcloud.p058h.p059a.p064e;

import android.text.TextUtils;
import io.dcloud.sdk.poly.base.utils.C2665b;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.Proxy;
import java.net.URL;
import java.util.HashMap;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.h.a.e.d */
/* JADX INFO: loaded from: classes.dex */
public class C2476d {
    /* JADX INFO: renamed from: a */
    public static byte[] m6553a(String str, HashMap<String, String> map, boolean z) {
        return m6550a(str, null, map, "GET", 5000, z);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m6554a(String str, HashMap<String, String> map, boolean z, String[] strArr) {
        return m6551a(str, null, map, "GET", 5000, z, false, strArr);
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m6550a(String str, String str2, HashMap<String, String> map, String str3, int i, boolean z) {
        return m6551a(str, str2, map, str3, i, z, false, null);
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m6551a(String str, String str2, HashMap<String, String> map, String str3, int i, boolean z, boolean z2, String[] strArr) {
        if (str != null && str.length() != 0) {
            if (map == null) {
                try {
                    map = new HashMap<>();
                } catch (Exception e) {
                    if (strArr != null) {
                        strArr[0] = e.getMessage();
                    }
                }
            }
            HttpURLConnection httpURLConnectionM6546a = m6546a(new URL(str), str3, i, z, z2);
            if (!map.isEmpty()) {
                for (String str4 : map.keySet()) {
                    httpURLConnectionM6546a.setRequestProperty(str4, map.get(str4));
                }
            }
            if (!TextUtils.isEmpty(str3) && TextUtils.equals(str3.toLowerCase(Locale.ENGLISH), "post")) {
                m6547a(httpURLConnectionM6546a.getOutputStream(), str2);
            }
            int responseCode = httpURLConnectionM6546a.getResponseCode();
            if (responseCode == 200) {
                return m6548a(httpURLConnectionM6546a.getInputStream());
            }
            if (strArr != null) {
                strArr[0] = String.valueOf(responseCode);
            }
            return null;
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static InputStream m6544a(String str, int i, boolean z, String[] strArr) {
        return m6545a(str, null, "GET", i, z, false, strArr);
    }

    /* JADX INFO: renamed from: a */
    private static InputStream m6545a(String str, String str2, String str3, int i, boolean z, boolean z2, String[] strArr) {
        if (str != null && str.length() != 0) {
            try {
                HashMap map = new HashMap();
                HttpURLConnection httpURLConnectionM6546a = m6546a(new URL(str), str3, i, z, z2);
                if (!map.isEmpty()) {
                    for (String str4 : map.keySet()) {
                        httpURLConnectionM6546a.setRequestProperty(str4, (String) map.get(str4));
                    }
                }
                if (!TextUtils.isEmpty(str3) && TextUtils.equals(str3.toLowerCase(Locale.ENGLISH), "post")) {
                    m6547a(httpURLConnectionM6546a.getOutputStream(), str2);
                }
                int responseCode = httpURLConnectionM6546a.getResponseCode();
                if (responseCode == 200) {
                    return httpURLConnectionM6546a.getInputStream();
                }
                if (strArr != null) {
                    strArr[0] = String.valueOf(responseCode);
                }
                return null;
            } catch (Exception e) {
                if (strArr != null) {
                    strArr[0] = e.getMessage();
                }
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static void m6547a(OutputStream outputStream, String str) {
        if (str != null) {
            try {
                if (str.length() > 0) {
                    outputStream.write(str.getBytes("UTF-8"));
                }
            } catch (IOException unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m6548a(InputStream inputStream) {
        byte[] bArr;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            int i = 10240;
            int iMin = Math.min(10240, inputStream.available());
            if (iMin > 0) {
                i = iMin;
            }
            bArr = new byte[i];
        } catch (IOException e) {
            e.printStackTrace();
        }
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 <= 0) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, i2);
            return byteArrayOutputStream.toByteArray();
        }
        inputStream.close();
        return byteArrayOutputStream.toByteArray();
    }

    /* JADX INFO: renamed from: a */
    public static HttpURLConnection m6546a(URL url, String str, int i, boolean z, boolean z2) {
        HttpURLConnection httpURLConnection;
        try {
            if (C2665b.f7214a) {
                httpURLConnection = (HttpURLConnection) url.openConnection();
            } else {
                httpURLConnection = (HttpURLConnection) url.openConnection(Proxy.NO_PROXY);
            }
            httpURLConnection.setConnectTimeout(i);
            httpURLConnection.setReadTimeout(i);
            httpURLConnection.setRequestMethod(str);
            httpURLConnection.setDoInput(true);
            return httpURLConnection;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m6549a(String str, String str2, HashMap<String, String> map) {
        return m6550a(str, str2, map, "POST", 5000, true);
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m6552a(String str, String str2, HashMap<String, String> map, String[] strArr) {
        return m6551a(str, str2, map, "POST", 5000, true, false, strArr);
    }
}
