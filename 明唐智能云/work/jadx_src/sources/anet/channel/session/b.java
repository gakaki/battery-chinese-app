package anet.channel.session;

import android.os.Build;
import android.util.Pair;
import anet.channel.RequestCb;
import anet.channel.appmonitor.AppMonitor;
import anet.channel.bytes.ByteArray;
import anet.channel.bytes.a;
import anet.channel.request.Request;
import anet.channel.statist.ExceptionStatistic;
import anet.channel.status.NetworkStatusHelper;
import anet.channel.util.ALog;
import anet.channel.util.ErrorConstant;
import anet.channel.util.HttpConstant;
import anet.channel.util.StringUtils;
import com.taobao.accs.common.Constants;
import java.io.ByteArrayOutputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HttpsURLConnection;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: compiled from: Taobao */
    public static class a {
        public int a;
        public byte[] b;
        public Map<String, List<String>> c;
        public int d;
        public boolean e;
    }

    private b() {
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x02b0 A[Catch: all -> 0x02a2, TryCatch #0 {all -> 0x02a2, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:98:0x02aa, B:100:0x02b0, B:102:0x02b7, B:104:0x02bf, B:106:0x02d3, B:105:0x02ce, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237, B:131:0x0350, B:133:0x037b, B:142:0x03b8, B:144:0x03e3, B:114:0x02f4, B:122:0x0329, B:152:0x041d, B:160:0x0445, B:168:0x046b, B:176:0x0491), top: B:193:0x0033, inners: #1, #4, #14, #18, #22, #24 }] */
    /* JADX WARN: Removed duplicated region for block: B:101:0x02b5  */
    /* JADX WARN: Removed duplicated region for block: B:104:0x02bf A[Catch: all -> 0x02a2, TryCatch #0 {all -> 0x02a2, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:98:0x02aa, B:100:0x02b0, B:102:0x02b7, B:104:0x02bf, B:106:0x02d3, B:105:0x02ce, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237, B:131:0x0350, B:133:0x037b, B:142:0x03b8, B:144:0x03e3, B:114:0x02f4, B:122:0x0329, B:152:0x041d, B:160:0x0445, B:168:0x046b, B:176:0x0491), top: B:193:0x0033, inners: #1, #4, #14, #18, #22, #24 }] */
    /* JADX WARN: Removed duplicated region for block: B:105:0x02ce A[Catch: all -> 0x02a2, TryCatch #0 {all -> 0x02a2, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:98:0x02aa, B:100:0x02b0, B:102:0x02b7, B:104:0x02bf, B:106:0x02d3, B:105:0x02ce, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237, B:131:0x0350, B:133:0x037b, B:142:0x03b8, B:144:0x03e3, B:114:0x02f4, B:122:0x0329, B:152:0x041d, B:160:0x0445, B:168:0x046b, B:176:0x0491), top: B:193:0x0033, inners: #1, #4, #14, #18, #22, #24 }] */
    /* JADX WARN: Removed duplicated region for block: B:133:0x037b A[Catch: all -> 0x02a2, TRY_LEAVE, TryCatch #0 {all -> 0x02a2, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:98:0x02aa, B:100:0x02b0, B:102:0x02b7, B:104:0x02bf, B:106:0x02d3, B:105:0x02ce, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237, B:131:0x0350, B:133:0x037b, B:142:0x03b8, B:144:0x03e3, B:114:0x02f4, B:122:0x0329, B:152:0x041d, B:160:0x0445, B:168:0x046b, B:176:0x0491), top: B:193:0x0033, inners: #1, #4, #14, #18, #22, #24 }] */
    /* JADX WARN: Removed duplicated region for block: B:144:0x03e3 A[Catch: all -> 0x02a2, TRY_LEAVE, TryCatch #0 {all -> 0x02a2, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:98:0x02aa, B:100:0x02b0, B:102:0x02b7, B:104:0x02bf, B:106:0x02d3, B:105:0x02ce, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237, B:131:0x0350, B:133:0x037b, B:142:0x03b8, B:144:0x03e3, B:114:0x02f4, B:122:0x0329, B:152:0x041d, B:160:0x0445, B:168:0x046b, B:176:0x0491), top: B:193:0x0033, inners: #1, #4, #14, #18, #22, #24 }] */
    /* JADX WARN: Removed duplicated region for block: B:203:0x03a1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:205:0x02e1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0409 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:213:0x027a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x022e  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0230 A[Catch: Exception -> 0x028a, SSLException -> 0x028c, SSLHandshakeException -> 0x028f, all -> 0x02a2, IOException -> 0x02f0, CancellationException -> 0x0325, ConnectException -> 0x0419, ConnectTimeoutException -> 0x0441, SocketTimeoutException -> 0x0467, UnknownHostException -> 0x048d, TryCatch #1 {UnknownHostException -> 0x048d, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237), top: B:193:0x0033, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x0258 A[Catch: Exception -> 0x028a, SSLException -> 0x028c, SSLHandshakeException -> 0x028f, all -> 0x02a2, IOException -> 0x02f0, CancellationException -> 0x0325, ConnectException -> 0x0419, ConnectTimeoutException -> 0x0441, SocketTimeoutException -> 0x0467, UnknownHostException -> 0x048d, TRY_ENTER, TryCatch #1 {UnknownHostException -> 0x048d, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237), top: B:193:0x0033, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0271 A[Catch: Exception -> 0x028a, SSLException -> 0x028c, SSLHandshakeException -> 0x028f, all -> 0x02a2, IOException -> 0x02f0, CancellationException -> 0x0325, ConnectException -> 0x0419, ConnectTimeoutException -> 0x0441, SocketTimeoutException -> 0x0467, UnknownHostException -> 0x048d, TRY_LEAVE, TryCatch #1 {UnknownHostException -> 0x048d, blocks: (B:12:0x0033, B:14:0x003d, B:22:0x00a3, B:24:0x00a8, B:26:0x00b3, B:28:0x00b9, B:30:0x011d, B:32:0x0127, B:34:0x012d, B:36:0x0136, B:44:0x019c, B:46:0x01b3, B:48:0x01d5, B:50:0x01db, B:52:0x01e1, B:54:0x01e7, B:57:0x01ee, B:59:0x020d, B:61:0x021b, B:62:0x0222, B:66:0x023f, B:69:0x0258, B:71:0x0271, B:64:0x0230, B:65:0x0237), top: B:193:0x0033, outer: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static anet.channel.session.b.a a(anet.channel.request.Request r21, anet.channel.RequestCb r22) {
        /*
            Method dump skipped, instruction units count: 1250
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: anet.channel.session.b.a(anet.channel.request.Request, anet.channel.RequestCb):anet.channel.session.b$a");
    }

    private static void a(Request request, a aVar, RequestCb requestCb, int i, Throwable th) {
        String errMsg = ErrorConstant.getErrMsg(i);
        ALog.e("awcn.HttpConnector", "onException", request.getSeq(), "errorCode", Integer.valueOf(i), "errMsg", errMsg, "url", request.getUrlString(), Constants.KEY_HOST, request.getHost());
        if (aVar != null) {
            aVar.a = i;
        }
        if (!request.a.isDone.get()) {
            request.a.statusCode = i;
            request.a.msg = errMsg;
            request.a.rspEnd = System.currentTimeMillis();
            if (i != -204) {
                AppMonitor.getInstance().commitStat(new ExceptionStatistic(i, errMsg, request.a, th));
            }
        }
        if (requestCb != null) {
            requestCb.onFinish(i, errMsg, request.a);
        }
    }

    private static HttpURLConnection a(Request request) throws IOException {
        HttpURLConnection httpURLConnection;
        Pair<String, Integer> wifiProxy = NetworkStatusHelper.getWifiProxy();
        Proxy proxy = wifiProxy != null ? new Proxy(Proxy.Type.HTTP, new InetSocketAddress((String) wifiProxy.first, ((Integer) wifiProxy.second).intValue())) : null;
        anet.channel.util.g gVarA = anet.channel.util.g.a();
        if (NetworkStatusHelper.getStatus().isMobile() && gVarA != null) {
            proxy = gVarA.b();
        }
        URL url = request.getUrl();
        if (proxy != null) {
            httpURLConnection = (HttpURLConnection) url.openConnection(proxy);
        } else {
            httpURLConnection = (HttpURLConnection) url.openConnection();
        }
        httpURLConnection.setConnectTimeout(request.getConnectTimeout());
        httpURLConnection.setReadTimeout(request.getReadTimeout());
        httpURLConnection.setRequestMethod(request.getMethod());
        if (request.containsBody()) {
            httpURLConnection.setDoOutput(true);
        }
        Map<String, String> headers = request.getHeaders();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            httpURLConnection.addRequestProperty(entry.getKey(), entry.getValue());
        }
        String host = headers.get("Host");
        if (host == null) {
            host = request.getHost();
        }
        String strConcatString = request.getHttpUrl().containsNonDefaultPort() ? StringUtils.concatString(host, ":", String.valueOf(request.getHttpUrl().getPort())) : host;
        httpURLConnection.setRequestProperty("Host", strConcatString);
        if (NetworkStatusHelper.getApn().equals("cmwap")) {
            httpURLConnection.setRequestProperty(HttpConstant.X_ONLINE_HOST, strConcatString);
        }
        if (!headers.containsKey(HttpConstant.ACCEPT_ENCODING)) {
            httpURLConnection.setRequestProperty(HttpConstant.ACCEPT_ENCODING, "gzip");
        }
        if (gVarA != null) {
            httpURLConnection.setRequestProperty("Authorization", gVarA.c());
        }
        if (url.getProtocol().equalsIgnoreCase(HttpConstant.HTTPS)) {
            a(httpURLConnection, request, host);
        }
        httpURLConnection.setInstanceFollowRedirects(false);
        return httpURLConnection;
    }

    private static void a(HttpURLConnection httpURLConnection, Request request, String str) {
        if (Integer.parseInt(Build.VERSION.SDK) < 8) {
            ALog.e("awcn.HttpConnector", "supportHttps", "[supportHttps]Froyo 以下版本不支持https", new Object[0]);
            return;
        }
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) httpURLConnection;
        if (request.getSslSocketFactory() != null) {
            httpsURLConnection.setSSLSocketFactory(request.getSslSocketFactory());
        } else if (anet.channel.util.b.a != null) {
            httpsURLConnection.setSSLSocketFactory(anet.channel.util.b.a);
            if (ALog.isPrintLog(2)) {
                ALog.i("awcn.HttpConnector", "HttpSslUtil", request.getSeq(), "SslSocketFactory", anet.channel.util.b.a);
            }
        }
        if (request.getHostnameVerifier() != null) {
            httpsURLConnection.setHostnameVerifier(request.getHostnameVerifier());
            return;
        }
        if (anet.channel.util.b.b != null) {
            httpsURLConnection.setHostnameVerifier(anet.channel.util.b.b);
            if (ALog.isPrintLog(2)) {
                ALog.i("awcn.HttpConnector", "HttpSslUtil", request.getSeq(), "HostnameVerifier", anet.channel.util.b.b);
                return;
            }
            return;
        }
        httpsURLConnection.setHostnameVerifier(new c(str));
    }

    private static int a(HttpURLConnection httpURLConnection, Request request) {
        int i = 0;
        if (request.containsBody()) {
            OutputStream outputStream = null;
            try {
                try {
                    outputStream = httpURLConnection.getOutputStream();
                    int iPostBody = request.postBody(outputStream);
                    if (outputStream != null) {
                        try {
                            outputStream.flush();
                            outputStream.close();
                        } catch (IOException e) {
                            ALog.e("awcn.HttpConnector", "postData", request.getSeq(), e, new Object[0]);
                        }
                    }
                    i = iPostBody;
                } catch (Exception e2) {
                    ALog.e("awcn.HttpConnector", "postData error", request.getSeq(), e2, new Object[0]);
                    if (outputStream != null) {
                        try {
                            outputStream.flush();
                            outputStream.close();
                        } catch (IOException e3) {
                            ALog.e("awcn.HttpConnector", "postData", request.getSeq(), e3, new Object[0]);
                        }
                    }
                }
                long j = i;
                request.a.reqBodyInflateSize = j;
                request.a.reqBodyDeflateSize = j;
                request.a.sendDataSize = j;
            } catch (Throwable th) {
                if (outputStream != null) {
                    try {
                        outputStream.flush();
                        outputStream.close();
                    } catch (IOException e4) {
                        ALog.e("awcn.HttpConnector", "postData", request.getSeq(), e4, new Object[0]);
                    }
                }
                throw th;
            }
        }
        return i;
    }

    private static void a(HttpURLConnection httpURLConnection, Request request, a aVar, RequestCb requestCb) throws Throwable {
        InputStream errorStream;
        ByteArrayOutputStream byteArrayOutputStream;
        httpURLConnection.getURL().toString();
        anet.channel.util.a aVar2 = null;
        try {
            errorStream = httpURLConnection.getInputStream();
        } catch (IOException e) {
            if (e instanceof FileNotFoundException) {
                ALog.w("awcn.HttpConnector", "File not found", request.getSeq(), "url", request.getUrlString());
            }
            try {
                errorStream = httpURLConnection.getErrorStream();
            } catch (Exception e2) {
                ALog.e("awcn.HttpConnector", "get error stream failed.", request.getSeq(), e2, new Object[0]);
                errorStream = null;
            }
        }
        if (errorStream == null) {
            a(request, aVar, requestCb, ErrorConstant.ERROR_IO_EXCEPTION, null);
            return;
        }
        if (requestCb == null) {
            byteArrayOutputStream = new ByteArrayOutputStream(aVar.d <= 0 ? 1024 : aVar.e ? aVar.d * 2 : aVar.d);
        } else {
            byteArrayOutputStream = null;
        }
        try {
            anet.channel.util.a aVar3 = new anet.channel.util.a(errorStream);
            try {
                InputStream gZIPInputStream = aVar.e ? new GZIPInputStream(aVar3) : aVar3;
                ByteArray byteArrayA = null;
                while (!Thread.currentThread().isInterrupted()) {
                    if (byteArrayA == null) {
                        byteArrayA = a.C0004a.a.a(2048);
                    }
                    int from = byteArrayA.readFrom(gZIPInputStream);
                    if (from != -1) {
                        if (byteArrayOutputStream != null) {
                            byteArrayA.writeTo(byteArrayOutputStream);
                        } else {
                            requestCb.onDataReceive(byteArrayA, false);
                            byteArrayA = null;
                        }
                        long j = from;
                        request.a.recDataSize += j;
                        request.a.rspBodyInflateSize += j;
                    } else {
                        if (byteArrayOutputStream != null) {
                            byteArrayA.recycle();
                        } else {
                            requestCb.onDataReceive(byteArrayA, true);
                        }
                        if (byteArrayOutputStream != null) {
                            aVar.b = byteArrayOutputStream.toByteArray();
                        }
                        request.a.recDataTime = System.currentTimeMillis() - request.a.rspStart;
                        request.a.rspBodyDeflateSize = aVar3.a();
                        try {
                            gZIPInputStream.close();
                            return;
                        } catch (IOException unused) {
                            return;
                        }
                    }
                }
                throw new CancellationException("task cancelled");
            } catch (Throwable th) {
                th = th;
                aVar2 = aVar3;
                request.a.recDataTime = System.currentTimeMillis() - request.a.rspStart;
                request.a.rspBodyDeflateSize = aVar2.a();
                if (errorStream != null) {
                    try {
                        errorStream.close();
                    } catch (IOException unused2) {
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
