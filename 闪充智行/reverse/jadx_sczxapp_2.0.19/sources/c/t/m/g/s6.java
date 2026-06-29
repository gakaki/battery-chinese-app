package c.t.m.g;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import c.t.m.g.o4;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.net.NetWork;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s6 implements n7 {

    /* JADX INFO: compiled from: TML */
    public class a implements o4.c {
        public final /* synthetic */ String[] a;

        public a(s6 s6Var, String[] strArr) {
            this.a = strArr;
        }

        @Override // c.t.m.g.o4.c
        public void a(String str) {
            if (f8.d()) {
                f8.c("TxNewHttpClient", "NationCode, onFailed: " + str);
            }
        }

        @Override // c.t.m.g.o4.c
        public void b(String str) {
            this.a[0] = str;
            if (f8.d()) {
                f8.c("TxNewHttpClient", "NationCode, onSuccessed: " + this.a[0]);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public static class b {
        public byte[] b;
        public String a = "gbk";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f178c = "";
    }

    public s6(Context context, String str) {
    }

    public static b b(String str, byte[] bArr) {
        int responseCode;
        boolean z;
        byte[] bArr2;
        long jCurrentTimeMillis = System.currentTimeMillis();
        b bVar = null;
        try {
            URL url = new URL(str);
            HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
            httpURLConnection.setRequestProperty(NetWork.CONTENT_TYPE, "application/octet-stream");
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(10000);
            boolean z2 = true;
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setFixedLengthStreamingMode(bArr.length);
            httpURLConnection.setRequestProperty("Connection", AbsoluteConst.EVENTS_CLOSE);
            a(bArr, httpURLConnection.getOutputStream());
            responseCode = httpURLConnection.getResponseCode();
            try {
                if (f8.d()) {
                    f8.c("TxNewHttpClient", "urlStr: " + url + ", retCode : " + responseCode);
                }
                if (responseCode != 200) {
                    z2 = false;
                } else {
                    String headerField = httpURLConnection.getHeaderField(com.alipay.sdk.m.t.e.f);
                    String headerField2 = httpURLConnection.getHeaderField("x-android-sent-millis");
                    String strB = b(headerField);
                    byte[] bArrA = a(httpURLConnection.getInputStream());
                    b bVar2 = new b();
                    try {
                        bVar2.a = strB;
                        bVar2.b = bArrA;
                        bVar2.f178c = headerField2;
                        bVar = bVar2;
                    } catch (Throwable th) {
                        th = th;
                        bVar = bVar2;
                        if (f8.d()) {
                            f8.a("TxNewHttpClient", "postSyncOwn error", th);
                        }
                        z = false;
                    }
                }
                httpURLConnection.disconnect();
                z = z2;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            responseCode = 0;
        }
        b bVar3 = bVar;
        int i = responseCode;
        long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
        long length = 0;
        long length2 = bArr == null ? 0L : bArr.length;
        if (bVar3 != null && (bArr2 = bVar3.b) != null) {
            length = bArr2.length;
        }
        o4.a(str, false, jCurrentTimeMillis, i, z, jCurrentTimeMillis2, length2, length);
        return bVar3;
    }

    @Override // c.t.m.g.n7
    public Bundle a(String str, byte[] bArr) throws IOException {
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            b bVarB = b(str, bArr);
            long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
            if (bVarB == null) {
                throw new IOException("net sdk error: response is null");
            }
            if (f8.e()) {
                f8.d("NET", "0,0,null," + jCurrentTimeMillis2 + "," + y4.b());
            }
            Bundle bundle = new Bundle();
            bundle.putString("req_key", "");
            String str2 = bVarB.f178c;
            if (!TextUtils.isEmpty(str2)) {
                bundle.putLong("data_header_time", Long.parseLong(str2));
            }
            if (bVarB.b == null) {
                bundle.putByteArray("data_bytes", "{}".getBytes("UTF-8"));
                bundle.putString("data_charset", "utf-8");
                return bundle;
            }
            String str3 = bVarB.a;
            bundle.putByteArray("data_bytes", bVarB.b);
            bundle.putString("data_charset", str3);
            return bundle;
        } catch (Exception e) {
            throw new IOException(e.getMessage());
        }
    }

    @Override // c.t.m.g.n7
    public String a(String str) {
        String str2;
        try {
            String[] strArr = {null};
            if (f8.d()) {
                f8.c("TxNewHttpClient", "NationCode, url: " + str);
            }
            o4.a(str, new a(this, strArr));
            str2 = strArr[0];
        } catch (Throwable unused) {
        }
        if (str2 != null) {
            return str2;
        }
        return null;
    }

    public static String b(String str) {
        if (str == null) {
            return "GBK";
        }
        for (String str2 : str.split(com.alipay.sdk.m.y.j.b)) {
            String strTrim = str2.trim();
            int iIndexOf = strTrim.indexOf("charset=");
            if (-1 != iIndexOf) {
                return strTrim.substring(iIndexOf + 8, strTrim.length());
            }
        }
        return "GBK";
    }

    public static void a(byte[] bArr, OutputStream outputStream) throws IOException {
        outputStream.write(bArr);
        outputStream.flush();
        outputStream.close();
    }

    public static byte[] a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(256);
        byte[] bArrA = m3.a().a(512);
        while (true) {
            int i = inputStream.read(bArrA);
            if (i != -1) {
                byteArrayOutputStream.write(bArrA, 0, i);
            } else {
                inputStream.close();
                m3.a().a(bArrA);
                return byteArrayOutputStream.toByteArray();
            }
        }
    }
}
