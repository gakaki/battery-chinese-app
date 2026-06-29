package com.amap.api.col.p1093sl;

import android.net.Uri;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.col.p1093sl.C0784kv;
import com.amap.api.col.p1093sl.C0786kx;
import com.amap.api.maps.AMapException;
import com.amap.apis.utils.core.api.AMapUtilCoreApi;
import com.amap.apis.utils.core.api.NetProxy;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.constant.AbsoluteConst;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.io.PushbackInputStream;
import java.lang.ref.SoftReference;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.MalformedURLException;
import java.net.Proxy;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.net.UnknownHostException;
import java.text.DecimalFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.Vector;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLKeyException;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLProtocolException;
import javax.net.ssl.SSLSession;
import org.apache.http.conn.ConnectTimeoutException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kz */
/* JADX INFO: compiled from: HttpUrlUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0788kz {

    /* JADX INFO: renamed from: k */
    private static SoftReference<SSLContext> f2056k;

    /* JADX INFO: renamed from: t */
    private static SoftReference<C0790la> f2057t;

    /* JADX INFO: renamed from: a */
    private boolean f2058a;

    /* JADX INFO: renamed from: b */
    private SSLContext f2059b;

    /* JADX INFO: renamed from: c */
    private Proxy f2060c;

    /* JADX INFO: renamed from: g */
    private String f2064g;

    /* JADX INFO: renamed from: h */
    private C0784kv.a f2065h;

    /* JADX INFO: renamed from: i */
    private d f2066i;

    /* JADX INFO: renamed from: l */
    private boolean f2068l;

    /* JADX INFO: renamed from: m */
    private String f2069m;

    /* JADX INFO: renamed from: n */
    private String f2070n;

    /* JADX INFO: renamed from: d */
    private volatile boolean f2061d = false;

    /* JADX INFO: renamed from: e */
    private long f2062e = -1;

    /* JADX INFO: renamed from: f */
    private long f2063f = 0;

    /* JADX INFO: renamed from: j */
    private String f2067j = "";

    /* JADX INFO: renamed from: o */
    private boolean f2071o = false;

    /* JADX INFO: renamed from: p */
    private boolean f2072p = false;

    /* JADX INFO: renamed from: q */
    private String f2073q = "";

    /* JADX INFO: renamed from: r */
    private String f2074r = "";

    /* JADX INFO: renamed from: s */
    private String f2075s = "";

    /* JADX INFO: renamed from: u */
    private f f2076u = new f();

    /* JADX INFO: renamed from: b */
    public static void m3107b() {
    }

    /* JADX INFO: renamed from: a */
    final void m3114a() {
        this.f2061d = true;
    }

    /* JADX INFO: renamed from: a */
    final void m3115a(long j) {
        this.f2063f = j;
    }

    /* JADX INFO: renamed from: b */
    final void m3118b(long j) {
        this.f2062e = j;
    }

    /* JADX INFO: renamed from: d */
    private void m3112d(AbstractC0792lc abstractC0792lc) throws C0715ig {
        this.f2066i = new d((byte) 0);
        this.f2072p = abstractC0792lc.isIPV6Request();
        this.f2060c = abstractC0792lc.getProxy();
        this.f2065h = abstractC0792lc.getUrlConnectionImpl();
        this.f2068l = abstractC0792lc.isBinary();
        this.f2067j = abstractC0792lc.parseSdkNameFromRequest();
        this.f2058a = C0722in.m2574a().m2583b(abstractC0792lc.isHttps());
        String strM3172b = abstractC0792lc.getDegradeType().m3174b() ? abstractC0792lc.m3172b() : abstractC0792lc.m3171a();
        this.f2069m = strM3172b;
        String strM3098a = m3098a(strM3172b);
        this.f2069m = strM3098a;
        String strM3076a = C0787ky.m3076a(strM3098a, this.f2067j);
        this.f2069m = strM3076a;
        "restrictionURLTest: ".concat(String.valueOf(strM3076a));
        if (!C0795lf.m3179a().m3183a(strM3076a)) {
            this.f2070n = abstractC0792lc.getIPDNSName();
            if ("loc".equals(this.f2067j)) {
                String strM3171a = abstractC0792lc.m3171a();
                String strM3172b2 = abstractC0792lc.m3172b();
                if (!TextUtils.isEmpty(strM3171a)) {
                    try {
                        this.f2074r = new URL(strM3171a).getHost();
                    } catch (Exception unused) {
                    }
                }
                if (TextUtils.isEmpty(strM3172b2)) {
                    return;
                }
                try {
                    if (TextUtils.isEmpty(this.f2070n)) {
                        this.f2073q = new URL(strM3172b2).getHost();
                        return;
                    } else {
                        this.f2073q = this.f2070n;
                        return;
                    }
                } catch (Exception unused2) {
                    return;
                }
            }
            return;
        }
        "restriction hit: ".concat(String.valueOf(strM3076a));
        throw new C0715ig("限制访问的接口");
    }

    /* JADX INFO: renamed from: a */
    private static String m3098a(String str) {
        URL url;
        int i;
        NetProxy netProxy = AMapUtilCoreApi.getNetProxy();
        if (netProxy == null) {
            return str;
        }
        URL url2 = null;
        try {
            url = new URL(str);
        } catch (Exception e2) {
            e2.printStackTrace();
            url = null;
        }
        if (url == null) {
            return str;
        }
        String strOnHostProxy = netProxy.onHostProxy(url.getHost(), url.getPath());
        if (TextUtils.isEmpty(strOnHostProxy)) {
            return str;
        }
        String[] strArrSplit = strOnHostProxy.split(":");
        int port = 0;
        if (strArrSplit.length == 2) {
            try {
                i = Integer.parseInt(strArrSplit[1]);
            } catch (Exception e3) {
                e3.printStackTrace();
                i = 0;
            }
            port = i;
            strOnHostProxy = strArrSplit[0];
        }
        try {
            String protocol = url.getProtocol();
            if (port == 0) {
                port = url.getPort();
            }
            url2 = new URL(protocol, strOnHostProxy, port, url.getFile().toString());
        } catch (Exception e4) {
            e4.printStackTrace();
        }
        return url2 == null ? str : url2.toString();
    }

    C0788kz() {
        C0717ii.m2458e();
        try {
            this.f2064g = UUID.randomUUID().toString().replaceAll(Operators.SUB, "").toLowerCase();
        } catch (Throwable th) {
            C0756ju.m2870a(th, "ht", "ic");
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m3100a(String str, Map<String, String> map) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        if (C0784kv.f2034e != null) {
            if (map != null) {
                map.putAll(C0784kv.f2034e);
            } else {
                map = C0784kv.f2034e;
            }
        }
        if (map == null || map.size() <= 0) {
            return str;
        }
        int iIndexOf = str.indexOf(Operators.CONDITION_IF_STRING);
        if (iIndexOf >= 0) {
            HashMap map2 = new HashMap();
            String strSubstring = str.substring(iIndexOf);
            for (Map.Entry<String, String> entry : map.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                if (value == null) {
                    value = "";
                }
                if (!strSubstring.matches(".*[\\?\\&]" + URLEncoder.encode(key) + "=.*")) {
                    map2.put(key, value);
                }
            }
            map = map2;
        }
        if (map.size() == 0) {
            return str;
        }
        String strM3102a = m3102a(map);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        if (iIndexOf >= 0) {
            if (!str.endsWith(Operators.CONDITION_IF_STRING) && !str.endsWith("&")) {
                stringBuffer.append("&");
            }
        } else {
            stringBuffer.append(Operators.CONDITION_IF_STRING);
        }
        if (strM3102a != null) {
            stringBuffer.append(strM3102a);
        }
        return stringBuffer.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x0076  */
    /* JADX WARN: Removed duplicated region for block: B:506:0x051e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:510:0x042c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:512:0x0437 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:514:0x0554 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:516:0x055f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:518:0x046a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:520:0x0475 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:524:0x0383 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:528:0x038e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:530:0x0595 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:532:0x05a0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:534:0x04a8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:536:0x04b3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:538:0x03bb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:540:0x03c6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:542:0x05d3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:544:0x04dd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:546:0x05de A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:551:0x04e8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:553:0x03f0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:555:0x03fb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:561:0x0513 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:567:0x0543 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:571:0x0502 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:573:0x041b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:575:0x0459 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:577:0x03aa A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:579:0x0372 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:581:0x04cc A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:583:0x0584 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:585:0x05c2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:587:0x03df A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:589:0x0497 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    final void m3116a(AbstractC0792lc abstractC0792lc, C0786kx.a aVar) {
        DataOutputStream dataOutputStream;
        Throwable th;
        InputStream inputStream;
        HttpURLConnection httpURLConnection;
        Throwable th2;
        ConnectTimeoutException connectTimeoutException;
        SSLException sSLException;
        Throwable th3;
        SocketException socketException;
        Throwable th4;
        SocketTimeoutException socketTimeoutException;
        Throwable th5;
        ConnectException connectException;
        C0715ig c0715ig;
        Throwable th6;
        AbstractC0792lc abstractC0792lc2;
        boolean z;
        DataOutputStream dataOutputStream2;
        int i;
        try {
            if (aVar == null) {
                return;
            }
            try {
                m3112d(abstractC0792lc);
                this.f2069m = m3100a(this.f2069m, abstractC0792lc.getParams());
                byte[] entityBytes = abstractC0792lc.getEntityBytes();
                if (entityBytes != null) {
                    try {
                        if (entityBytes.length > 0) {
                            abstractC0792lc2 = abstractC0792lc;
                            z = true;
                        } else {
                            abstractC0792lc2 = abstractC0792lc;
                            z = false;
                        }
                        httpURLConnection = m3095a(abstractC0792lc2, z, false).f2087a;
                        try {
                            httpURLConnection.setRequestProperty("RANGE", "bytes=" + this.f2063f + Operators.SUB);
                            this.f2076u.f2108b = SystemClock.elapsedRealtime();
                            httpURLConnection.connect();
                            this.f2076u.m3128a();
                            if (z) {
                                try {
                                    this.f2076u.f2108b = SystemClock.elapsedRealtime();
                                    OutputStream outputStream = httpURLConnection.getOutputStream();
                                    dataOutputStream = new DataOutputStream(outputStream);
                                    try {
                                        dataOutputStream.write(entityBytes);
                                        dataOutputStream.close();
                                        outputStream.close();
                                        this.f2076u.m3133b();
                                    } catch (C0715ig e2) {
                                        c0715ig = e2;
                                        inputStream = null;
                                        this.f2076u.m3129a(c0715ig.m2401g());
                                        aVar.onException(c0715ig);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (SocketTimeoutException e3) {
                                        socketTimeoutException = e3;
                                        inputStream = null;
                                        this.f2076u.m3134b(m3094a(socketTimeoutException));
                                        this.f2076u.m3129a(2);
                                        aVar.onException(socketTimeoutException);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (InterruptedIOException e4) {
                                        th4 = e4;
                                        inputStream = null;
                                        this.f2076u.m3134b(7101);
                                        this.f2076u.m3129a(7);
                                        aVar.onException(th4);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (ConnectException e5) {
                                        connectException = e5;
                                        inputStream = null;
                                        this.f2076u.m3134b(m3094a(connectException));
                                        this.f2076u.m3129a(6);
                                        aVar.onException(connectException);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (MalformedURLException e6) {
                                        th5 = e6;
                                        inputStream = null;
                                        this.f2076u.m3129a(8);
                                        aVar.onException(th5);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (SocketException e7) {
                                        socketException = e7;
                                        inputStream = null;
                                        this.f2076u.m3134b(m3094a(socketException));
                                        this.f2076u.m3129a(6);
                                        aVar.onException(socketException);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (UnknownHostException e8) {
                                        th3 = e8;
                                        inputStream = null;
                                        this.f2076u.m3129a(5);
                                        aVar.onException(th3);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (SSLException e9) {
                                        sSLException = e9;
                                        inputStream = null;
                                        sSLException.printStackTrace();
                                        this.f2076u.m3134b(m3094a(sSLException));
                                        this.f2076u.m3129a(4);
                                        aVar.onException(sSLException);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (ConnectTimeoutException e10) {
                                        connectTimeoutException = e10;
                                        inputStream = null;
                                        connectTimeoutException.printStackTrace();
                                        this.f2076u.m3134b(m3094a(connectTimeoutException));
                                        this.f2076u.m3129a(2);
                                        aVar.onException(connectTimeoutException);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (IOException e11) {
                                        th2 = e11;
                                        inputStream = null;
                                        this.f2076u.m3129a(7);
                                        aVar.onException(th2);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    } catch (Throwable th7) {
                                        th = th7;
                                        inputStream = null;
                                        this.f2076u.m3129a(9);
                                        aVar.onException(th);
                                        if (inputStream != null) {
                                        }
                                        if (httpURLConnection != null) {
                                        }
                                        if (dataOutputStream != null) {
                                        }
                                        this.f2076u.m3136d();
                                    }
                                } catch (C0715ig e12) {
                                    c0715ig = e12;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3129a(c0715ig.m2401g());
                                    aVar.onException(c0715ig);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (MalformedURLException e13) {
                                    th5 = e13;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3129a(8);
                                    aVar.onException(th5);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (SocketException e14) {
                                    socketException = e14;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3134b(m3094a(socketException));
                                    this.f2076u.m3129a(6);
                                    aVar.onException(socketException);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (SocketTimeoutException e15) {
                                    socketTimeoutException = e15;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3134b(m3094a(socketTimeoutException));
                                    this.f2076u.m3129a(2);
                                    aVar.onException(socketTimeoutException);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (InterruptedIOException e16) {
                                    th4 = e16;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3134b(7101);
                                    this.f2076u.m3129a(7);
                                    aVar.onException(th4);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (ConnectException e17) {
                                    connectException = e17;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3134b(m3094a(connectException));
                                    this.f2076u.m3129a(6);
                                    aVar.onException(connectException);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (UnknownHostException e18) {
                                    th3 = e18;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3129a(5);
                                    aVar.onException(th3);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (SSLException e19) {
                                    sSLException = e19;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    sSLException.printStackTrace();
                                    this.f2076u.m3134b(m3094a(sSLException));
                                    this.f2076u.m3129a(4);
                                    aVar.onException(sSLException);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (ConnectTimeoutException e20) {
                                    connectTimeoutException = e20;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    connectTimeoutException.printStackTrace();
                                    this.f2076u.m3134b(m3094a(connectTimeoutException));
                                    this.f2076u.m3129a(2);
                                    aVar.onException(connectTimeoutException);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (IOException e21) {
                                    th2 = e21;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3129a(7);
                                    aVar.onException(th2);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                } catch (Throwable th8) {
                                    th = th8;
                                    dataOutputStream = null;
                                    inputStream = null;
                                    this.f2076u.m3129a(9);
                                    aVar.onException(th);
                                    if (inputStream != null) {
                                    }
                                    if (httpURLConnection != null) {
                                    }
                                    if (dataOutputStream != null) {
                                    }
                                    this.f2076u.m3136d();
                                }
                            } else {
                                dataOutputStream = null;
                            }
                            try {
                                String strM3101a = m3101a(httpURLConnection);
                                int responseCode = httpURLConnection.getResponseCode();
                                if ((responseCode != 200) && (responseCode != 206)) {
                                    this.f2076u.m3134b(responseCode);
                                    this.f2076u.m3129a(10);
                                    aVar.onException(new C0715ig("网络异常原因：" + httpURLConnection.getResponseMessage() + " 网络异常状态码：" + responseCode, strM3101a, this.f2064g));
                                    if (httpURLConnection != null) {
                                        try {
                                            httpURLConnection.disconnect();
                                        } catch (Throwable th9) {
                                            C0756ju.m2870a(th9, "ht", "mdr");
                                        }
                                    }
                                    if (dataOutputStream != null) {
                                        try {
                                            dataOutputStream.close();
                                        } catch (Throwable th10) {
                                            th6 = th10;
                                            C0756ju.m2870a(th6, "ht", "mdr");
                                        }
                                    }
                                } else {
                                    this.f2076u.f2108b = SystemClock.elapsedRealtime();
                                    InputStream inputStream2 = httpURLConnection.getInputStream();
                                    try {
                                        byte[] bArr = new byte[1024];
                                        int i2 = 0;
                                        while (!Thread.interrupted() && !this.f2061d && (i = inputStream2.read(bArr, 0, 1024)) > 0) {
                                            long j = this.f2062e;
                                            if (j != -1) {
                                                dataOutputStream2 = dataOutputStream;
                                                try {
                                                    if (this.f2063f >= j) {
                                                        break;
                                                    }
                                                } catch (C0715ig e22) {
                                                    e = e22;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    c0715ig = e;
                                                    this.f2076u.m3129a(c0715ig.m2401g());
                                                    aVar.onException(c0715ig);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e23) {
                                                            C0756ju.m2870a(e23, "ht", "mdr");
                                                        } catch (Throwable th11) {
                                                            C0756ju.m2870a(th11, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th12) {
                                                            C0756ju.m2870a(th12, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th13) {
                                                            th6 = th13;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (InterruptedIOException e24) {
                                                    e = e24;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    th4 = e;
                                                    this.f2076u.m3134b(7101);
                                                    this.f2076u.m3129a(7);
                                                    aVar.onException(th4);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e25) {
                                                            C0756ju.m2870a(e25, "ht", "mdr");
                                                        } catch (Throwable th14) {
                                                            C0756ju.m2870a(th14, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th15) {
                                                            C0756ju.m2870a(th15, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th16) {
                                                            th6 = th16;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (ConnectException e26) {
                                                    e = e26;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    connectException = e;
                                                    this.f2076u.m3134b(m3094a(connectException));
                                                    this.f2076u.m3129a(6);
                                                    aVar.onException(connectException);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e27) {
                                                            C0756ju.m2870a(e27, "ht", "mdr");
                                                        } catch (Throwable th17) {
                                                            C0756ju.m2870a(th17, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th18) {
                                                            C0756ju.m2870a(th18, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th19) {
                                                            th6 = th19;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (MalformedURLException e28) {
                                                    e = e28;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    th5 = e;
                                                    this.f2076u.m3129a(8);
                                                    aVar.onException(th5);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e29) {
                                                            C0756ju.m2870a(e29, "ht", "mdr");
                                                        } catch (Throwable th20) {
                                                            C0756ju.m2870a(th20, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th21) {
                                                            C0756ju.m2870a(th21, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th22) {
                                                            th6 = th22;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (SocketException e30) {
                                                    e = e30;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    socketException = e;
                                                    this.f2076u.m3134b(m3094a(socketException));
                                                    this.f2076u.m3129a(6);
                                                    aVar.onException(socketException);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e31) {
                                                            C0756ju.m2870a(e31, "ht", "mdr");
                                                        } catch (Throwable th23) {
                                                            C0756ju.m2870a(th23, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th24) {
                                                            C0756ju.m2870a(th24, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th25) {
                                                            th6 = th25;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (SocketTimeoutException e32) {
                                                    e = e32;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    socketTimeoutException = e;
                                                    this.f2076u.m3134b(m3094a(socketTimeoutException));
                                                    this.f2076u.m3129a(2);
                                                    aVar.onException(socketTimeoutException);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e33) {
                                                            C0756ju.m2870a(e33, "ht", "mdr");
                                                        } catch (Throwable th26) {
                                                            C0756ju.m2870a(th26, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th27) {
                                                            C0756ju.m2870a(th27, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th28) {
                                                            th6 = th28;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (UnknownHostException e34) {
                                                    e = e34;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    th3 = e;
                                                    this.f2076u.m3129a(5);
                                                    aVar.onException(th3);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e35) {
                                                            C0756ju.m2870a(e35, "ht", "mdr");
                                                        } catch (Throwable th29) {
                                                            C0756ju.m2870a(th29, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th30) {
                                                            C0756ju.m2870a(th30, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th31) {
                                                            th6 = th31;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (SSLException e36) {
                                                    e = e36;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    sSLException = e;
                                                    sSLException.printStackTrace();
                                                    this.f2076u.m3134b(m3094a(sSLException));
                                                    this.f2076u.m3129a(4);
                                                    aVar.onException(sSLException);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e37) {
                                                            C0756ju.m2870a(e37, "ht", "mdr");
                                                        } catch (Throwable th32) {
                                                            C0756ju.m2870a(th32, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th33) {
                                                            C0756ju.m2870a(th33, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th34) {
                                                            th6 = th34;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (ConnectTimeoutException e38) {
                                                    e = e38;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    connectTimeoutException = e;
                                                    connectTimeoutException.printStackTrace();
                                                    this.f2076u.m3134b(m3094a(connectTimeoutException));
                                                    this.f2076u.m3129a(2);
                                                    aVar.onException(connectTimeoutException);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e39) {
                                                            C0756ju.m2870a(e39, "ht", "mdr");
                                                        } catch (Throwable th35) {
                                                            C0756ju.m2870a(th35, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th36) {
                                                            C0756ju.m2870a(th36, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th37) {
                                                            th6 = th37;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (IOException e40) {
                                                    e = e40;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    th2 = e;
                                                    this.f2076u.m3129a(7);
                                                    aVar.onException(th2);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e41) {
                                                            C0756ju.m2870a(e41, "ht", "mdr");
                                                        } catch (Throwable th38) {
                                                            C0756ju.m2870a(th38, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th39) {
                                                            C0756ju.m2870a(th39, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th40) {
                                                            th6 = th40;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                } catch (Throwable th41) {
                                                    th = th41;
                                                    inputStream = inputStream2;
                                                    dataOutputStream = dataOutputStream2;
                                                    th = th;
                                                    this.f2076u.m3129a(9);
                                                    aVar.onException(th);
                                                    if (inputStream != null) {
                                                        try {
                                                            inputStream.close();
                                                        } catch (IOException e42) {
                                                            C0756ju.m2870a(e42, "ht", "mdr");
                                                        } catch (Throwable th42) {
                                                            C0756ju.m2870a(th42, "ht", "mdr");
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        try {
                                                            httpURLConnection.disconnect();
                                                        } catch (Throwable th43) {
                                                            C0756ju.m2870a(th43, "ht", "mdr");
                                                        }
                                                    }
                                                    if (dataOutputStream != null) {
                                                        try {
                                                            dataOutputStream.close();
                                                        } catch (Throwable th44) {
                                                            th6 = th44;
                                                            C0756ju.m2870a(th6, "ht", "mdr");
                                                        }
                                                    }
                                                    this.f2076u.m3136d();
                                                }
                                            } else {
                                                dataOutputStream2 = dataOutputStream;
                                            }
                                            if (i == 1024) {
                                                aVar.onDownload(bArr, this.f2063f);
                                            } else {
                                                byte[] bArr2 = new byte[i];
                                                System.arraycopy(bArr, 0, bArr2, 0, i);
                                                aVar.onDownload(bArr2, this.f2063f);
                                            }
                                            this.f2063f += (long) i;
                                            i2 += i;
                                            dataOutputStream = dataOutputStream2;
                                        }
                                        dataOutputStream2 = dataOutputStream;
                                        this.f2076u.m3130a(i2);
                                        this.f2076u.m3135c();
                                        if (this.f2061d) {
                                            aVar.onStop();
                                        } else {
                                            aVar.onFinish();
                                        }
                                        this.f2076u.m3132a((C0793ld) null);
                                        if (inputStream2 != null) {
                                            try {
                                                inputStream2.close();
                                            } catch (IOException e43) {
                                                C0756ju.m2870a(e43, "ht", "mdr");
                                            } catch (Throwable th45) {
                                                C0756ju.m2870a(th45, "ht", "mdr");
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            try {
                                                httpURLConnection.disconnect();
                                            } catch (Throwable th46) {
                                                C0756ju.m2870a(th46, "ht", "mdr");
                                            }
                                        }
                                        if (dataOutputStream2 != null) {
                                            try {
                                                dataOutputStream2.close();
                                            } catch (Throwable th47) {
                                                th6 = th47;
                                                C0756ju.m2870a(th6, "ht", "mdr");
                                            }
                                        }
                                    } catch (C0715ig e44) {
                                        e = e44;
                                        inputStream = inputStream2;
                                    } catch (InterruptedIOException e45) {
                                        e = e45;
                                        inputStream = inputStream2;
                                    } catch (ConnectException e46) {
                                        e = e46;
                                        inputStream = inputStream2;
                                    } catch (MalformedURLException e47) {
                                        e = e47;
                                        inputStream = inputStream2;
                                    } catch (SocketException e48) {
                                        e = e48;
                                        inputStream = inputStream2;
                                    } catch (SocketTimeoutException e49) {
                                        e = e49;
                                        inputStream = inputStream2;
                                    } catch (UnknownHostException e50) {
                                        e = e50;
                                        inputStream = inputStream2;
                                    } catch (SSLException e51) {
                                        e = e51;
                                        inputStream = inputStream2;
                                    } catch (ConnectTimeoutException e52) {
                                        e = e52;
                                        inputStream = inputStream2;
                                    } catch (IOException e53) {
                                        e = e53;
                                        inputStream = inputStream2;
                                    } catch (Throwable th48) {
                                        th = th48;
                                        inputStream = inputStream2;
                                    }
                                }
                            } catch (C0715ig e54) {
                                c0715ig = e54;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (SocketTimeoutException e55) {
                                socketTimeoutException = e55;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (InterruptedIOException e56) {
                                th4 = e56;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (ConnectException e57) {
                                connectException = e57;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (MalformedURLException e58) {
                                th5 = e58;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (SocketException e59) {
                                socketException = e59;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (UnknownHostException e60) {
                                th3 = e60;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (SSLException e61) {
                                sSLException = e61;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (ConnectTimeoutException e62) {
                                connectTimeoutException = e62;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (IOException e63) {
                                th2 = e63;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            } catch (Throwable th49) {
                                th = th49;
                                inputStream = null;
                                dataOutputStream = dataOutputStream;
                            }
                        } catch (C0715ig e64) {
                            dataOutputStream = null;
                            c0715ig = e64;
                            inputStream = null;
                        } catch (ConnectException e65) {
                            dataOutputStream = null;
                            connectException = e65;
                            inputStream = null;
                        } catch (MalformedURLException e66) {
                            dataOutputStream = null;
                            th5 = e66;
                            inputStream = null;
                        } catch (SocketException e67) {
                            dataOutputStream = null;
                            socketException = e67;
                            inputStream = null;
                        } catch (SocketTimeoutException e68) {
                            dataOutputStream = null;
                            socketTimeoutException = e68;
                            inputStream = null;
                        } catch (UnknownHostException e69) {
                            dataOutputStream = null;
                            th3 = e69;
                            inputStream = null;
                        } catch (SSLException e70) {
                            dataOutputStream = null;
                            sSLException = e70;
                            inputStream = null;
                        } catch (ConnectTimeoutException e71) {
                            dataOutputStream = null;
                            connectTimeoutException = e71;
                            inputStream = null;
                        } catch (InterruptedIOException e72) {
                            dataOutputStream = null;
                            th4 = e72;
                            inputStream = null;
                        } catch (IOException e73) {
                            dataOutputStream = null;
                            th2 = e73;
                            inputStream = null;
                        } catch (Throwable th50) {
                            dataOutputStream = null;
                            th = th50;
                            inputStream = null;
                        }
                    } catch (C0715ig e74) {
                        c0715ig = e74;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3129a(c0715ig.m2401g());
                        aVar.onException(c0715ig);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (InterruptedIOException e75) {
                        th4 = e75;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3134b(7101);
                        this.f2076u.m3129a(7);
                        aVar.onException(th4);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (ConnectException e76) {
                        connectException = e76;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3134b(m3094a(connectException));
                        this.f2076u.m3129a(6);
                        aVar.onException(connectException);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (MalformedURLException e77) {
                        th5 = e77;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3129a(8);
                        aVar.onException(th5);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (SocketException e78) {
                        socketException = e78;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3134b(m3094a(socketException));
                        this.f2076u.m3129a(6);
                        aVar.onException(socketException);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (SocketTimeoutException e79) {
                        socketTimeoutException = e79;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3134b(m3094a(socketTimeoutException));
                        this.f2076u.m3129a(2);
                        aVar.onException(socketTimeoutException);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (UnknownHostException e80) {
                        th3 = e80;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3129a(5);
                        aVar.onException(th3);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (SSLException e81) {
                        sSLException = e81;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        sSLException.printStackTrace();
                        this.f2076u.m3134b(m3094a(sSLException));
                        this.f2076u.m3129a(4);
                        aVar.onException(sSLException);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (ConnectTimeoutException e82) {
                        connectTimeoutException = e82;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        connectTimeoutException.printStackTrace();
                        this.f2076u.m3134b(m3094a(connectTimeoutException));
                        this.f2076u.m3129a(2);
                        aVar.onException(connectTimeoutException);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (IOException e83) {
                        th2 = e83;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3129a(7);
                        aVar.onException(th2);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    } catch (Throwable th51) {
                        th = th51;
                        dataOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                        this.f2076u.m3129a(9);
                        aVar.onException(th);
                        if (inputStream != null) {
                        }
                        if (httpURLConnection != null) {
                        }
                        if (dataOutputStream != null) {
                        }
                        this.f2076u.m3136d();
                    }
                }
            } catch (C0715ig e84) {
                dataOutputStream = null;
                c0715ig = e84;
                inputStream = null;
                httpURLConnection = null;
            } catch (ConnectException e85) {
                dataOutputStream = null;
                connectException = e85;
                inputStream = null;
                httpURLConnection = null;
            } catch (MalformedURLException e86) {
                dataOutputStream = null;
                th5 = e86;
                inputStream = null;
                httpURLConnection = null;
            } catch (SocketTimeoutException e87) {
                dataOutputStream = null;
                socketTimeoutException = e87;
                inputStream = null;
                httpURLConnection = null;
            } catch (InterruptedIOException e88) {
                dataOutputStream = null;
                th4 = e88;
                inputStream = null;
                httpURLConnection = null;
            } catch (SocketException e89) {
                dataOutputStream = null;
                socketException = e89;
                inputStream = null;
                httpURLConnection = null;
            } catch (UnknownHostException e90) {
                dataOutputStream = null;
                th3 = e90;
                inputStream = null;
                httpURLConnection = null;
            } catch (SSLException e91) {
                dataOutputStream = null;
                sSLException = e91;
                inputStream = null;
                httpURLConnection = null;
            } catch (ConnectTimeoutException e92) {
                dataOutputStream = null;
                connectTimeoutException = e92;
                inputStream = null;
                httpURLConnection = null;
            } catch (IOException e93) {
                dataOutputStream = null;
                th2 = e93;
                inputStream = null;
                httpURLConnection = null;
            } catch (Throwable th52) {
                dataOutputStream = null;
                th = th52;
                inputStream = null;
                httpURLConnection = null;
            }
            this.f2076u.m3136d();
        } catch (Throwable th53) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (IOException e94) {
                    C0756ju.m2870a(e94, "ht", "mdr");
                } catch (Throwable th54) {
                    C0756ju.m2870a(th54, "ht", "mdr");
                }
            }
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th55) {
                    C0756ju.m2870a(th55, "ht", "mdr");
                }
            }
            if (dataOutputStream != null) {
                try {
                    dataOutputStream.close();
                } catch (Throwable th56) {
                    C0756ju.m2870a(th56, "ht", "mdr");
                }
            }
            this.f2076u.m3136d();
            throw th53;
        }
    }

    /* JADX INFO: renamed from: a */
    final Map<String, String> m3113a(AbstractC0792lc abstractC0792lc) throws C0715ig {
        int i;
        HttpURLConnection httpURLConnection;
        String headerFieldKey;
        HttpURLConnection httpURLConnection2 = null;
        try {
            try {
                m3112d(abstractC0792lc);
                this.f2069m = m3100a(this.f2069m, abstractC0792lc.getParams());
                httpURLConnection = m3095a(abstractC0792lc, false, false).f2087a;
            } catch (Throwable th) {
                if (0 != 0) {
                    try {
                        httpURLConnection2.disconnect();
                    } catch (Throwable th2) {
                        C0756ju.m2870a(th2, "hth", "mgr");
                    }
                }
                this.f2076u.m3136d();
                throw th;
            }
        } catch (C0715ig e2) {
            e = e2;
        } catch (ConnectException e3) {
            e = e3;
        } catch (SocketException e4) {
            e = e4;
        } catch (SocketTimeoutException e5) {
            e = e5;
        } catch (InterruptedIOException unused) {
        } catch (MalformedURLException unused2) {
        } catch (UnknownHostException unused3) {
        } catch (SSLException e6) {
            e = e6;
        } catch (ConnectTimeoutException e7) {
            e = e7;
        } catch (IOException unused4) {
        } catch (Throwable th3) {
            th = th3;
        }
        try {
            this.f2076u.f2108b = SystemClock.elapsedRealtime();
            httpURLConnection.connect();
            this.f2076u.m3128a();
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode >= 400) {
                this.f2076u.m3134b(responseCode);
                this.f2076u.m3129a(10);
                C0715ig c0715ig = new C0715ig("http读取header失败");
                c0715ig.m2393a(responseCode);
                throw c0715ig;
            }
            HashMap map = new HashMap();
            for (i = 0; i < 50 && (headerFieldKey = httpURLConnection.getHeaderFieldKey(i)) != null; i++) {
                map.put(headerFieldKey.toLowerCase(), httpURLConnection.getHeaderField(headerFieldKey));
            }
            this.f2076u.m3132a((C0793ld) null);
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th4) {
                    C0756ju.m2870a(th4, "hth", "mgr");
                }
            }
            this.f2076u.m3136d();
            return map;
        } catch (C0715ig e8) {
            e = e8;
            this.f2076u.m3129a(e.m2401g());
            throw e;
        } catch (ConnectTimeoutException e9) {
            e = e9;
            e.printStackTrace();
            this.f2076u.m3134b(m3094a(e));
            this.f2076u.m3129a(2);
            throw new C0715ig("IO 操作异常 - IOException");
        } catch (InterruptedIOException unused5) {
            this.f2076u.m3134b(7101);
            this.f2076u.m3129a(7);
            throw new C0715ig(AMapException.ERROR_UNKNOWN);
        } catch (ConnectException e10) {
            e = e10;
            this.f2076u.m3134b(m3094a(e));
            this.f2076u.m3129a(6);
            throw new C0715ig(AMapException.ERROR_CONNECTION);
        } catch (MalformedURLException unused6) {
            this.f2076u.m3129a(8);
            throw new C0715ig("url异常 - MalformedURLException");
        } catch (SocketException e11) {
            e = e11;
            this.f2076u.m3134b(m3094a(e));
            this.f2076u.m3129a(6);
            throw new C0715ig(AMapException.ERROR_SOCKET);
        } catch (SocketTimeoutException e12) {
            e = e12;
            this.f2076u.m3134b(m3094a(e));
            this.f2076u.m3129a(2);
            throw new C0715ig("socket 连接超时 - SocketTimeoutException");
        } catch (UnknownHostException unused7) {
            this.f2076u.m3129a(9);
            throw new C0715ig("未知主机 - UnKnowHostException");
        } catch (SSLException e13) {
            e = e13;
            e.printStackTrace();
            this.f2076u.m3134b(m3094a(e));
            this.f2076u.m3129a(4);
            throw new C0715ig("IO 操作异常 - IOException");
        } catch (IOException unused8) {
            this.f2076u.m3129a(7);
            throw new C0715ig("IO 操作异常 - IOException");
        } catch (Throwable th5) {
            th = th5;
            this.f2076u.m3129a(9);
            th.printStackTrace();
            throw new C0715ig(AMapException.ERROR_UNKNOWN);
        }
    }

    /* JADX INFO: renamed from: b */
    final C0793ld m3117b(AbstractC0792lc abstractC0792lc) throws C0715ig {
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                try {
                    try {
                        try {
                            try {
                                try {
                                    m3112d(abstractC0792lc);
                                    String strM3100a = m3100a(this.f2069m, abstractC0792lc.getParams());
                                    this.f2069m = strM3100a;
                                    C0793ld c0793ldM3090b = C0787ky.m3090b(strM3100a, this.f2067j);
                                    if (c0793ldM3090b == null) {
                                        b bVarM3095a = m3095a(abstractC0792lc, false, true);
                                        httpURLConnection = bVarM3095a.f2087a;
                                        this.f2076u.f2108b = SystemClock.elapsedRealtime();
                                        httpURLConnection.connect();
                                        this.f2076u.m3128a();
                                        C0793ld c0793ldM3096a = m3096a(bVarM3095a, abstractC0792lc.isIgnoreGZip());
                                        this.f2076u.m3132a(c0793ldM3096a);
                                        if (httpURLConnection != null) {
                                            try {
                                                httpURLConnection.disconnect();
                                            } catch (Throwable th) {
                                                C0756ju.m2870a(th, "ht", "mgr");
                                            }
                                        }
                                        this.f2076u.m3136d();
                                        return c0793ldM3096a;
                                    }
                                    this.f2076u.m3136d();
                                    return c0793ldM3090b;
                                } catch (ConnectException e2) {
                                    this.f2076u.m3134b(m3094a(e2));
                                    this.f2076u.m3129a(6);
                                    throw new C0715ig(AMapException.ERROR_CONNECTION);
                                }
                            } catch (C0715ig e3) {
                                if (!e3.m2403i() && e3.m2401g() != 10) {
                                    this.f2076u.m3129a(e3.m2400f());
                                }
                                throw e3;
                            } catch (Throwable th2) {
                                th2.printStackTrace();
                                this.f2076u.m3129a(9);
                                throw new C0715ig(AMapException.ERROR_UNKNOWN);
                            }
                        } catch (MalformedURLException unused) {
                            this.f2076u.m3129a(8);
                            throw new C0715ig("url异常 - MalformedURLException");
                        } catch (SSLException e4) {
                            e4.printStackTrace();
                            this.f2076u.m3134b(m3094a(e4));
                            this.f2076u.m3129a(4);
                            throw new C0715ig("IO 操作异常 - IOException");
                        }
                    } catch (SocketTimeoutException e5) {
                        this.f2076u.m3134b(m3094a(e5));
                        this.f2076u.m3129a(2);
                        throw new C0715ig("socket 连接超时 - SocketTimeoutException");
                    } catch (UnknownHostException unused2) {
                        this.f2076u.m3129a(9);
                        throw new C0715ig("未知主机 - UnKnowHostException");
                    }
                } catch (ConnectTimeoutException e6) {
                    e6.printStackTrace();
                    this.f2076u.m3134b(m3094a(e6));
                    this.f2076u.m3129a(2);
                    throw new C0715ig("IO 操作异常 - IOException");
                } catch (IOException unused3) {
                    this.f2076u.m3129a(7);
                    throw new C0715ig("IO 操作异常 - IOException");
                }
            } catch (InterruptedIOException unused4) {
                this.f2076u.m3134b(7101);
                this.f2076u.m3129a(7);
                throw new C0715ig(AMapException.ERROR_UNKNOWN);
            } catch (SocketException e7) {
                this.f2076u.m3134b(m3094a(e7));
                this.f2076u.m3129a(6);
                throw new C0715ig(AMapException.ERROR_SOCKET);
            }
        } catch (Throwable th3) {
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th4) {
                    C0756ju.m2870a(th4, "ht", "mgr");
                }
            }
            this.f2076u.m3136d();
            throw th3;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX INFO: renamed from: c */
    final C0793ld m3119c(AbstractC0792lc abstractC0792lc) throws C0715ig {
        OutputStream outputStream;
        DataOutputStream dataOutputStream = 0;
        dataOutputStream = 0;
        try {
            try {
                m3112d(abstractC0792lc);
                C0793ld c0793ldM3090b = C0787ky.m3090b(this.f2069m, this.f2067j);
                if (c0793ldM3090b == null) {
                    b bVarM3095a = m3095a(abstractC0792lc, true, true);
                    HttpURLConnection httpURLConnection = bVarM3095a.f2087a;
                    try {
                        this.f2076u.f2108b = SystemClock.elapsedRealtime();
                        httpURLConnection.connect();
                        this.f2076u.m3128a();
                        byte[] entityBytes = abstractC0792lc.getEntityBytes();
                        if (entityBytes == null || entityBytes.length == 0) {
                            Map<String, String> params = abstractC0792lc.getParams();
                            if (C0784kv.f2034e != null) {
                                if (params != null) {
                                    params.putAll(C0784kv.f2034e);
                                } else {
                                    params = C0784kv.f2034e;
                                }
                            }
                            String strM3102a = m3102a(params);
                            if (!TextUtils.isEmpty(strM3102a)) {
                                entityBytes = C0729iu.m2664a(strM3102a);
                            }
                        }
                        if (entityBytes != null && entityBytes.length > 0) {
                            try {
                                this.f2076u.f2108b = SystemClock.elapsedRealtime();
                                outputStream = httpURLConnection.getOutputStream();
                                try {
                                    DataOutputStream dataOutputStream2 = new DataOutputStream(outputStream);
                                    try {
                                        dataOutputStream2.write(entityBytes);
                                        dataOutputStream2.close();
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.f2076u.m3133b();
                                    } catch (Throwable th) {
                                        th = th;
                                        dataOutputStream = dataOutputStream2;
                                        if (dataOutputStream != 0) {
                                            dataOutputStream.close();
                                        }
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.f2076u.m3133b();
                                        throw th;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                outputStream = null;
                            }
                        }
                        C0793ld c0793ldM3096a = m3096a(bVarM3095a, abstractC0792lc.isIgnoreGZip());
                        this.f2076u.m3132a(c0793ldM3096a);
                        if (httpURLConnection != null) {
                            try {
                                httpURLConnection.disconnect();
                            } catch (Throwable th4) {
                                C0756ju.m2870a(th4, "ht", "mPt");
                            }
                        }
                        this.f2076u.m3136d();
                        return c0793ldM3096a;
                    } catch (C0715ig e2) {
                        e = e2;
                    } catch (ConnectTimeoutException e3) {
                        e = e3;
                        e.printStackTrace();
                        this.f2076u.m3134b(m3094a(e));
                        this.f2076u.m3129a(2);
                        throw new C0715ig("IO 操作异常 - IOException");
                    } catch (InterruptedIOException unused) {
                        this.f2076u.m3134b(7101);
                        this.f2076u.m3129a(7);
                        throw new C0715ig(AMapException.ERROR_UNKNOWN);
                    } catch (ConnectException e4) {
                        e = e4;
                        e.printStackTrace();
                        this.f2076u.m3134b(m3094a(e));
                        this.f2076u.m3129a(6);
                        throw new C0715ig(AMapException.ERROR_CONNECTION);
                    } catch (MalformedURLException e5) {
                        e = e5;
                        e.printStackTrace();
                        this.f2076u.m3129a(8);
                        throw new C0715ig("url异常 - MalformedURLException");
                    } catch (SocketException e6) {
                        e = e6;
                        e.printStackTrace();
                        this.f2076u.m3134b(m3094a(e));
                        this.f2076u.m3129a(6);
                        throw new C0715ig(AMapException.ERROR_SOCKET);
                    } catch (SocketTimeoutException e7) {
                        e = e7;
                        e.printStackTrace();
                        this.f2076u.m3134b(m3094a(e));
                        this.f2076u.m3129a(2);
                        throw new C0715ig("socket 连接超时 - SocketTimeoutException");
                    } catch (UnknownHostException e8) {
                        e = e8;
                        e.printStackTrace();
                        this.f2076u.m3129a(5);
                        throw new C0715ig("未知主机 - UnKnowHostException");
                    } catch (SSLException e9) {
                        e = e9;
                        e.printStackTrace();
                        this.f2076u.m3134b(m3094a(e));
                        this.f2076u.m3129a(4);
                        throw new C0715ig("IO 操作异常 - IOException");
                    } catch (IOException e10) {
                        e = e10;
                        e.printStackTrace();
                        this.f2076u.m3129a(7);
                        throw new C0715ig("IO 操作异常 - IOException");
                    } catch (Throwable th5) {
                        th = th5;
                        C0756ju.m2870a(th, "ht", "mPt");
                        this.f2076u.m3129a(9);
                        throw new C0715ig(AMapException.ERROR_UNKNOWN);
                    }
                } else {
                    this.f2076u.m3136d();
                    return c0793ldM3090b;
                }
            } catch (Throwable th6) {
                if (0 != 0) {
                    try {
                        dataOutputStream.disconnect();
                    } catch (Throwable th7) {
                        C0756ju.m2870a(th7, "ht", "mPt");
                    }
                }
                this.f2076u.m3136d();
                throw th6;
            }
        } catch (C0715ig e11) {
            e = e11;
        } catch (MalformedURLException e12) {
            e = e12;
        } catch (SocketTimeoutException e13) {
            e = e13;
        } catch (InterruptedIOException unused2) {
        } catch (ConnectException e14) {
            e = e14;
        } catch (SocketException e15) {
            e = e15;
        } catch (UnknownHostException e16) {
            e = e16;
        } catch (SSLException e17) {
            e = e17;
        } catch (ConnectTimeoutException e18) {
            e = e18;
        } catch (IOException e19) {
            e = e19;
        } catch (Throwable th8) {
            th = th8;
        }
        if (!e.m2403i() && e.m2401g() != 10) {
            this.f2076u.m3129a(e.m2401g());
        }
        C0756ju.m2870a(e, "ht", "mPt");
        throw e;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$b */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class b {

        /* JADX INFO: renamed from: a */
        public HttpURLConnection f2087a;

        /* JADX INFO: renamed from: b */
        public int f2088b = this.f2088b;

        /* JADX INFO: renamed from: b */
        public int f2088b = this.f2088b;

        public b(HttpURLConnection httpURLConnection) {
            this.f2087a = httpURLConnection;
        }
    }

    /* JADX INFO: renamed from: c */
    private C0790la m3110c() {
        try {
            SoftReference<C0790la> softReference = f2057t;
            if (softReference == null || softReference.get() == null) {
                f2057t = new SoftReference<>(new C0790la(C0717ii.f1478c, this.f2059b));
            }
            C0790la c0790la = f2056k != null ? f2057t.get() : null;
            return c0790la == null ? new C0790la(C0717ii.f1478c, this.f2059b) : c0790la;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "ht", "gsf");
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:125:0x0256  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x025c  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0280  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x028f  */
    /* JADX WARN: Removed duplicated region for block: B:139:0x01ea A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0062  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0143 A[Catch: all -> 0x01b1, TryCatch #0 {all -> 0x01b1, blocks: (B:42:0x00ce, B:45:0x00e6, B:47:0x00e9, B:49:0x00ed, B:51:0x00f3, B:55:0x00fc, B:58:0x0108, B:60:0x010b, B:62:0x0111, B:72:0x013d, B:74:0x0143, B:76:0x014d, B:78:0x015e, B:80:0x0186, B:82:0x01a7, B:83:0x01aa, B:63:0x0127, B:65:0x012b, B:67:0x012e, B:69:0x0134, B:70:0x0139), top: B:135:0x00ce }] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0186 A[Catch: all -> 0x01b1, TryCatch #0 {all -> 0x01b1, blocks: (B:42:0x00ce, B:45:0x00e6, B:47:0x00e9, B:49:0x00ed, B:51:0x00f3, B:55:0x00fc, B:58:0x0108, B:60:0x010b, B:62:0x0111, B:72:0x013d, B:74:0x0143, B:76:0x014d, B:78:0x015e, B:80:0x0186, B:82:0x01a7, B:83:0x01aa, B:63:0x0127, B:65:0x012b, B:67:0x012e, B:69:0x0134, B:70:0x0139), top: B:135:0x00ce }] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x01b6  */
    /* JADX WARN: Removed duplicated region for block: B:91:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x01d9  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private b m3095a(AbstractC0792lc abstractC0792lc, boolean z, boolean z2) throws IOException, C0715ig {
        String str;
        boolean z3;
        URL url;
        URLConnection uRLConnectionM3065a;
        C0790la c0790laM3110c;
        SoftReference<SSLContext> softReference;
        HttpURLConnection httpURLConnection;
        String str2;
        InetAddress[] allByName;
        String hostAddress;
        f fVar = this.f2076u;
        AbstractC0792lc.b degradeType = abstractC0792lc.getDegradeType();
        fVar.f2109c.f2089a = C0788kz.this.f2064g;
        fVar.f2109c.f2090b = degradeType;
        fVar.f2107a = SystemClock.elapsedRealtime();
        Map<String, String> requestHead = abstractC0792lc.getRequestHead();
        if (requestHead == null) {
            requestHead = new HashMap<>();
        }
        e eVarM3124a = this.f2066i.m3124a(this.f2070n);
        int i = C0784kv.f2030a;
        String string = this.f2069m;
        Uri uri = Uri.parse(string);
        String host = uri.getHost();
        if (i == 1) {
            str = C0784kv.f2031b;
        } else {
            if (i == 2) {
                str = C0784kv.f2032c != null ? C0784kv.f2032c.get(host) : "";
                z3 = false;
                if (!TextUtils.isEmpty(str)) {
                    abstractC0792lc.setHostToIP(false);
                    string = uri.buildUpon().encodedAuthority(str).build().toString();
                    if (z3 && requestHead != null) {
                        requestHead.put("targetHost", host);
                        this.f2075s = host;
                    }
                    if (z3 && this.f2058a) {
                        eVarM3124a.m3126a(str);
                    }
                }
                this.f2069m = string;
                url = new URL(this.f2069m);
                this.f2076u.m3131a(abstractC0792lc, url);
                if (m3111c(url.getHost()) && abstractC0792lc.isHostToIP()) {
                    AbstractC0792lc.b degradeType2 = abstractC0792lc.getDegradeType();
                    str2 = this.f2076u.f2109c.f2093e;
                    if (m3109b(str2) && ((degradeType2.m3174b() && C0717ii.f1482g) || (degradeType2.m3175c() && C0717ii.m2466h(str2)))) {
                        try {
                            this.f2076u.f2108b = SystemClock.elapsedRealtime();
                            allByName = InetAddress.getAllByName(this.f2076u.f2109c.f2093e);
                            if (allByName != null || allByName.length <= 0 || allByName[0] == null) {
                                hostAddress = "";
                            } else {
                                boolean z4 = C0717ii.m2439a() && C0717ii.m2454c();
                                "---canUseIpv6---".concat(String.valueOf(z4));
                                if (z4) {
                                    for (int i2 = 0; i2 < allByName.length; i2++) {
                                        if (allByName[i2] instanceof Inet6Address) {
                                            hostAddress = Operators.ARRAY_START_STR + allByName[i2].getHostAddress() + Operators.ARRAY_END_STR;
                                            break;
                                        }
                                    }
                                    hostAddress = "";
                                    if (TextUtils.isEmpty(hostAddress)) {
                                        InetAddress inetAddress = allByName[0];
                                        hostAddress = inetAddress.getHostAddress();
                                        if (inetAddress instanceof Inet6Address) {
                                            hostAddress = Operators.ARRAY_START_STR + hostAddress + Operators.ARRAY_END_STR;
                                        }
                                    }
                                } else {
                                    for (InetAddress inetAddress2 : allByName) {
                                        if (inetAddress2 instanceof Inet4Address) {
                                            hostAddress = inetAddress2.getHostAddress();
                                            break;
                                        }
                                    }
                                    hostAddress = "";
                                    if (TextUtils.isEmpty(hostAddress)) {
                                    }
                                }
                            }
                            f fVar2 = this.f2076u;
                            "---onDNSEnd---ip=".concat(String.valueOf(hostAddress));
                            fVar2.f2109c.f2091c = hostAddress.replace(Operators.ARRAY_START_STR, "").replace(Operators.ARRAY_END_STR, "");
                            fVar2.f2109c.f2095g = SystemClock.elapsedRealtime() - fVar2.f2108b;
                            if (!TextUtils.isEmpty(hostAddress)) {
                                Uri uri2 = Uri.parse(this.f2069m);
                                String host2 = uri2.getHost();
                                Uri uriBuild = uri2.buildUpon().encodedAuthority(hostAddress).build();
                                this.f2070n = host2;
                                requestHead.put("host", host2);
                                if (this.f2058a) {
                                    eVarM3124a.m3127b(host2);
                                }
                                this.f2069m = uriBuild.toString();
                            }
                        } catch (Throwable unused) {
                        }
                    }
                }
                if (this.f2058a) {
                    this.f2069m = C0722in.m2575a(this.f2069m);
                }
                Objects.toString(abstractC0792lc.getDegradeType());
                URL url2 = new URL(this.f2069m);
                C0784kv.a aVar = this.f2065h;
                uRLConnectionM3065a = aVar == null ? aVar.m3065a() : null;
                if (uRLConnectionM3065a == null) {
                    Proxy proxy = this.f2060c;
                    if (proxy != null) {
                        uRLConnectionM3065a = url2.openConnection(proxy);
                    } else {
                        uRLConnectionM3065a = url2.openConnection();
                    }
                }
                if (this.f2058a) {
                    httpURLConnection = (HttpURLConnection) uRLConnectionM3065a;
                } else {
                    try {
                        SoftReference<SSLContext> softReference2 = f2056k;
                        if (softReference2 == null || softReference2.get() == null) {
                            f2056k = new SoftReference<>(SSLContext.getInstance("TLS"));
                        }
                        softReference = f2056k;
                    } catch (Throwable unused2) {
                    }
                    SSLContext sSLContext = softReference != null ? softReference.get() : null;
                    if (sSLContext == null) {
                        try {
                            sSLContext = SSLContext.getInstance("TLS");
                        } catch (Throwable th) {
                            C0756ju.m2870a(th, "ht", "ne");
                        }
                    }
                    sSLContext.init(null, null, null);
                    this.f2059b = sSLContext;
                    HttpsURLConnection httpsURLConnection = (HttpsURLConnection) uRLConnectionM3065a;
                    if (!C0717ii.f.f1530a || (c0790laM3110c = m3110c()) == null) {
                        httpsURLConnection.setSSLSocketFactory(this.f2059b.getSocketFactory());
                    } else {
                        httpsURLConnection.setSSLSocketFactory(c0790laM3110c);
                        c0790laM3110c.m3161a();
                    }
                    httpsURLConnection.setHostnameVerifier(eVarM3124a);
                    httpURLConnection = httpsURLConnection;
                }
                if (Build.VERSION.SDK != null) {
                    httpURLConnection.setRequestProperty("Connection", AbsoluteConst.EVENTS_CLOSE);
                }
                int real_max_timeout = (int) (((long) abstractC0792lc.getReal_max_timeout()) - (this.f2076u.f2109c.f2095g / 1000));
                m3103a(requestHead, httpURLConnection, z2);
                httpURLConnection.setConnectTimeout(real_max_timeout);
                httpURLConnection.setReadTimeout(real_max_timeout);
                if (!z) {
                    httpURLConnection.setRequestMethod("POST");
                    httpURLConnection.setUseCaches(false);
                    httpURLConnection.setDoInput(true);
                    httpURLConnection.setDoOutput(true);
                } else {
                    httpURLConnection.setRequestMethod("GET");
                    httpURLConnection.setDoInput(true);
                }
                return new b(httpURLConnection);
            }
            str = "";
        }
        z3 = true;
        if (!TextUtils.isEmpty(str)) {
        }
        this.f2069m = string;
        url = new URL(this.f2069m);
        this.f2076u.m3131a(abstractC0792lc, url);
        if (m3111c(url.getHost())) {
            AbstractC0792lc.b degradeType22 = abstractC0792lc.getDegradeType();
            str2 = this.f2076u.f2109c.f2093e;
            if (m3109b(str2)) {
                this.f2076u.f2108b = SystemClock.elapsedRealtime();
                allByName = InetAddress.getAllByName(this.f2076u.f2109c.f2093e);
                if (allByName != null) {
                    hostAddress = "";
                    f fVar22 = this.f2076u;
                    "---onDNSEnd---ip=".concat(String.valueOf(hostAddress));
                    fVar22.f2109c.f2091c = hostAddress.replace(Operators.ARRAY_START_STR, "").replace(Operators.ARRAY_END_STR, "");
                    fVar22.f2109c.f2095g = SystemClock.elapsedRealtime() - fVar22.f2108b;
                    if (!TextUtils.isEmpty(hostAddress)) {
                    }
                }
            }
        }
        if (this.f2058a) {
        }
        Objects.toString(abstractC0792lc.getDegradeType());
        URL url22 = new URL(this.f2069m);
        C0784kv.a aVar2 = this.f2065h;
        if (aVar2 == null) {
        }
        if (uRLConnectionM3065a == null) {
        }
        if (this.f2058a) {
        }
        if (Build.VERSION.SDK != null) {
        }
        int real_max_timeout2 = (int) (((long) abstractC0792lc.getReal_max_timeout()) - (this.f2076u.f2109c.f2095g / 1000));
        m3103a(requestHead, httpURLConnection, z2);
        httpURLConnection.setConnectTimeout(real_max_timeout2);
        httpURLConnection.setReadTimeout(real_max_timeout2);
        if (!z) {
        }
        return new b(httpURLConnection);
    }

    /* JADX INFO: renamed from: a */
    private static String m3101a(HttpURLConnection httpURLConnection) {
        List<String> list;
        if (httpURLConnection == null) {
            return "";
        }
        try {
            Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
            if (headerFields != null && (list = headerFields.get("gsid")) != null && list.size() > 0) {
                return list.get(0);
            }
        } catch (Throwable unused) {
        }
        return "";
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:106:0x017b A[Catch: all -> 0x01c8, IOException -> 0x01ce, SocketTimeoutException -> 0x01fc, ConnectTimeoutException -> 0x0201, TRY_ENTER, TryCatch #20 {SocketTimeoutException -> 0x01fc, ConnectTimeoutException -> 0x0201, IOException -> 0x01ce, all -> 0x01c8, blocks: (B:3:0x0009, B:5:0x001d, B:7:0x0027, B:9:0x002d, B:10:0x0034, B:45:0x00a9, B:106:0x017b, B:107:0x01c7), top: B:167:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0221 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:160:0x022c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:168:0x020b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:171:0x0216 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:185:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00a4 A[PHI: r4
      0x00a4: PHI (r4v10 java.lang.String) = (r4v0 java.lang.String), (r4v26 java.lang.String), (r4v26 java.lang.String) binds: [B:4:0x001b, B:41:0x00a3, B:12:0x0044] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00a9 A[Catch: all -> 0x01c8, IOException -> 0x01ce, SocketTimeoutException -> 0x01fc, ConnectTimeoutException -> 0x0201, TRY_ENTER, TRY_LEAVE, TryCatch #20 {SocketTimeoutException -> 0x01fc, ConnectTimeoutException -> 0x0201, IOException -> 0x01ce, all -> 0x01c8, blocks: (B:3:0x0009, B:5:0x001d, B:7:0x0027, B:9:0x002d, B:10:0x0034, B:45:0x00a9, B:106:0x017b, B:107:0x01c7), top: B:167:0x0009 }] */
    /* JADX WARN: Type inference failed for: r6v0 */
    /* JADX WARN: Type inference failed for: r6v20 */
    /* JADX WARN: Type inference failed for: r6v21 */
    /* JADX WARN: Type inference failed for: r6v3, types: [java.io.InputStream] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private C0793ld m3096a(b bVar, boolean z) throws Throwable {
        Throwable th;
        ?? r6;
        InputStream inputStream;
        PushbackInputStream pushbackInputStream;
        Object obj;
        boolean zM3105a;
        InputStream inputStream2;
        InputStream inputStream3;
        char c2;
        String str = "";
        ByteArrayOutputStream byteArrayOutputStream = null;
        gZIPInputStream = null;
        gZIPInputStream = null;
        gZIPInputStream = null;
        InputStream gZIPInputStream = null;
        byteArrayOutputStream = null;
        byteArrayOutputStream = null;
        try {
            try {
                C0787ky.m3077a();
                HttpURLConnection httpURLConnection = bVar.f2087a;
                Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
                int responseCode = httpURLConnection.getResponseCode();
                if (headerFields == null) {
                    zM3105a = false;
                    if (responseCode == 200) {
                        C0715ig c0715ig = new C0715ig("网络异常原因：" + httpURLConnection.getResponseMessage() + " 网络异常状态码：" + responseCode + "  " + str + Operators.SPACE_STR + this.f2064g, str, this.f2064g);
                        c0715ig.m2394a(httpURLConnection.getResponseMessage());
                        c0715ig.m2395a(headerFields);
                        this.f2076u.m3134b(responseCode);
                        this.f2076u.m3129a(10);
                        c0715ig.m2402h();
                        throw c0715ig;
                    }
                    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                    try {
                        this.f2076u.f2108b = SystemClock.elapsedRealtime();
                        inputStream = httpURLConnection.getInputStream();
                        try {
                            pushbackInputStream = new PushbackInputStream(inputStream, 2);
                            try {
                                byte[] bArr = new byte[2];
                                pushbackInputStream.read(bArr);
                                pushbackInputStream.unread(bArr);
                                gZIPInputStream = (bArr[0] == 31 && bArr[1] == -117 && !z) ? new GZIPInputStream(pushbackInputStream) : pushbackInputStream;
                                byte[] bArr2 = new byte[1024];
                                while (true) {
                                    int i = gZIPInputStream.read(bArr2);
                                    if (i == -1) {
                                        break;
                                    }
                                    byteArrayOutputStream2.write(bArr2, 0, i);
                                }
                                this.f2076u.m3135c();
                                C0759jx.m2894c();
                                C0793ld c0793ld = new C0793ld();
                                c0793ld.f2185a = byteArrayOutputStream2.toByteArray();
                                c0793ld.f2186b = headerFields;
                                c0793ld.f2187c = this.f2064g;
                                c0793ld.f2188d = str;
                                c0793ld.f2189e = zM3105a;
                                C0787ky.m3084a(httpURLConnection.getURL(), c0793ld);
                                this.f2076u.m3130a(c0793ld.f2185a.length);
                                try {
                                    byteArrayOutputStream2.close();
                                } catch (Throwable th2) {
                                    C0756ju.m2870a(th2, "ht", "par");
                                }
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                    } catch (Throwable th3) {
                                        C0756ju.m2870a(th3, "ht", "par");
                                    }
                                }
                                try {
                                    pushbackInputStream.close();
                                } catch (Throwable th4) {
                                    C0756ju.m2870a(th4, "ht", "par");
                                }
                                try {
                                    gZIPInputStream.close();
                                } catch (Throwable th5) {
                                    C0756ju.m2870a(th5, "ht", "par");
                                }
                                return c0793ld;
                            } catch (SocketTimeoutException e2) {
                                e = e2;
                                throw e;
                            } catch (ConnectTimeoutException e3) {
                                e = e3;
                                throw e;
                            } catch (IOException e4) {
                                e = e4;
                                inputStream3 = gZIPInputStream;
                                byteArrayOutputStream = byteArrayOutputStream2;
                                obj = inputStream3;
                                try {
                                    if (e instanceof InterruptedIOException) {
                                        C0715ig c0715ig2 = new C0715ig("IO 操作异常 - IOException", str, this.f2064g);
                                        if (!TextUtils.isEmpty(e.getMessage()) && e.getMessage().equals("thread interrupted")) {
                                            c0715ig2.m2404j();
                                            throw c0715ig2;
                                        }
                                        throw c0715ig2;
                                    }
                                    throw e;
                                } catch (Throwable th6) {
                                    th = th6;
                                    th = th;
                                    r6 = obj;
                                    if (byteArrayOutputStream != null) {
                                    }
                                    if (inputStream != null) {
                                    }
                                    if (pushbackInputStream != null) {
                                    }
                                    if (r6 != 0) {
                                    }
                                }
                            } catch (Throwable th7) {
                                th = th7;
                                inputStream2 = gZIPInputStream;
                                byteArrayOutputStream = byteArrayOutputStream2;
                                r6 = inputStream2;
                                if (byteArrayOutputStream != null) {
                                }
                                if (inputStream != null) {
                                }
                                if (pushbackInputStream != null) {
                                }
                                if (r6 != 0) {
                                }
                            }
                        } catch (SocketTimeoutException e5) {
                            e = e5;
                        } catch (ConnectTimeoutException e6) {
                            e = e6;
                        } catch (IOException e7) {
                            e = e7;
                            inputStream3 = null;
                            pushbackInputStream = null;
                        } catch (Throwable th8) {
                            th = th8;
                            inputStream2 = null;
                            pushbackInputStream = null;
                        }
                    } catch (SocketTimeoutException e8) {
                        e = e8;
                    } catch (ConnectTimeoutException e9) {
                        e = e9;
                    } catch (IOException e10) {
                        e = e10;
                        inputStream3 = null;
                        inputStream = null;
                        pushbackInputStream = null;
                    } catch (Throwable th9) {
                        th = th9;
                        inputStream2 = null;
                        inputStream = null;
                        pushbackInputStream = null;
                    }
                } else {
                    List<String> list = headerFields.get("gsid");
                    if (list != null && list.size() > 0) {
                        str = list.get(0);
                    }
                    this.f2076u.f2109c.f2099k = m3106b(headerFields);
                    try {
                        if (!TextUtils.isEmpty(this.f2067j)) {
                            if (this.f2071o) {
                                if (headerFields.containsKey("sc")) {
                                    zM3105a = m3105a(headerFields, false);
                                    c2 = 1;
                                } else {
                                    C0717ii.m2460e(this.f2067j);
                                    zM3105a = false;
                                    c2 = 0;
                                }
                            } else {
                                zM3105a = m3105a(headerFields, true);
                                c2 = 2;
                            }
                            try {
                                if (zM3105a) {
                                    if (this.f2067j.equals("loc")) {
                                        String host = this.f2075s;
                                        if (TextUtils.isEmpty(host)) {
                                            host = httpURLConnection.getURL().getHost();
                                        }
                                        C0717ii.m2435a(this.f2067j, c2 == 2, host, host, this.f2070n);
                                    } else {
                                        C0717ii.m2449b(this.f2067j, c2 == 2);
                                    }
                                } else if (c2 == 1) {
                                    C0787ky.m3085a(false, this.f2067j);
                                }
                            } catch (Throwable unused) {
                            }
                        }
                    } catch (Throwable unused2) {
                    }
                    if (responseCode == 200) {
                    }
                }
            } catch (Throwable th10) {
                th = th10;
                obj = "";
                th = th;
                r6 = obj;
                if (byteArrayOutputStream != null) {
                }
                if (inputStream != null) {
                }
                if (pushbackInputStream != null) {
                }
                if (r6 != 0) {
                }
            }
        } catch (SocketTimeoutException e11) {
            throw e11;
        } catch (ConnectTimeoutException e12) {
            throw e12;
        } catch (IOException e13) {
            e = e13;
            obj = null;
            inputStream = null;
            pushbackInputStream = null;
        } catch (Throwable th11) {
            th = th11;
            r6 = 0;
            inputStream = null;
            pushbackInputStream = null;
        }
        if (byteArrayOutputStream != null) {
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th12) {
                C0756ju.m2870a(th12, "ht", "par");
            }
        }
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (Throwable th13) {
                C0756ju.m2870a(th13, "ht", "par");
            }
        }
        if (pushbackInputStream != null) {
            try {
                pushbackInputStream.close();
            } catch (Throwable th14) {
                C0756ju.m2870a(th14, "ht", "par");
            }
        }
        if (r6 != 0) {
            throw th;
        }
        try {
            r6.close();
            throw th;
        } catch (Throwable th15) {
            C0756ju.m2870a(th15, "ht", "par");
            throw th;
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m3106b(Map<String, List<String>> map) {
        try {
            List<String> list = map.get("sc");
            if (list == null || list.size() <= 0) {
                return "";
            }
            String str = list.get(0);
            if (TextUtils.isEmpty(str)) {
                return "";
            }
            if (str.contains("#")) {
                String[] strArrSplit = str.split("#");
                if (strArrSplit.length <= 1) {
                    return "";
                }
                str = strArrSplit[0];
            }
            return str;
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m3105a(Map<String, List<String>> map, boolean z) {
        List<String> list;
        try {
            List<String> list2 = map.get("sc");
            if (list2 == null || list2.size() <= 0) {
                return false;
            }
            String str = list2.get(0);
            if (TextUtils.isEmpty(str)) {
                return false;
            }
            if (str.contains("#")) {
                String[] strArrSplit = str.split("#");
                if (strArrSplit.length <= 1 || !"1".equals(strArrSplit[1])) {
                    return false;
                }
            }
            if (!z) {
                return true;
            }
            if (!map.containsKey("lct") || (list = map.get("lct")) == null || list.size() <= 0) {
                return false;
            }
            return C0717ii.m2440a(this.f2067j, C0717ii.m2418a(list));
        } catch (Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3103a(Map<String, String> map, HttpURLConnection httpURLConnection, boolean z) {
        c cVarM2463g;
        if (map != null) {
            try {
                for (String str : map.keySet()) {
                    httpURLConnection.addRequestProperty(str, map.get(str));
                }
            } catch (Throwable th) {
                C0756ju.m2870a(th, "ht", "adh");
                return;
            }
        }
        if (C0784kv.f2033d != null) {
            for (String str2 : C0784kv.f2033d.keySet()) {
                httpURLConnection.addRequestProperty(str2, C0784kv.f2033d.get(str2));
            }
        }
        String strM2568b = "";
        if (z && !this.f2069m.contains("/v3/iasdkauth") && !TextUtils.isEmpty(this.f2067j) && C0717ii.m2457d(this.f2067j)) {
            this.f2071o = true;
            C0717ii.g gVarM2461f = C0717ii.m2461f(this.f2067j);
            httpURLConnection.addRequestProperty("lct", String.valueOf(gVarM2461f.f1536a));
            httpURLConnection.addRequestProperty("lct-info", gVarM2461f.f1537b);
            httpURLConnection.addRequestProperty("aks", C0717ii.m2451c(C0717ii.m2423a(this.f2067j)));
            httpURLConnection.addRequestProperty("lct-args", m3099a(C0717ii.m2444b(this.f2067j) != null ? C0717ii.m2444b(this.f2067j).m2635b() : "", this.f2067j));
        }
        httpURLConnection.addRequestProperty("csid", this.f2064g);
        if (m3109b(this.f2076u.f2109c.f2093e)) {
            f fVar = this.f2076u;
            if (!TextUtils.isEmpty(fVar.f2109c.f2091c)) {
                strM2568b = C0721im.m2568b(C0780kr.m2996a(fVar.f2109c.f2091c.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                String str3 = fVar.f2109c.f2091c;
            }
            if (!TextUtils.isEmpty(strM2568b)) {
                httpURLConnection.addRequestProperty("sip", strM2568b);
            }
            if (C0717ii.f1485j && (cVarM2463g = C0717ii.m2463g()) != null) {
                httpURLConnection.addRequestProperty("nls", cVarM2463g.m3123b());
                this.f2076u.f2111e = cVarM2463g;
            }
            a aVarM2462f = C0717ii.m2462f();
            if (aVarM2462f != null) {
                httpURLConnection.addRequestProperty("nlf", aVarM2462f.m3121b());
                this.f2076u.f2110d = aVarM2462f;
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$e */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    private static class e implements HostnameVerifier {

        /* JADX INFO: renamed from: a */
        private String f2105a;

        /* JADX INFO: renamed from: b */
        private String f2106b;

        /* JADX INFO: renamed from: a */
        public final String m3125a() {
            return this.f2106b;
        }

        /* JADX INFO: renamed from: b */
        public final void m3127b(String str) {
            this.f2106b = str;
        }

        private e() {
        }

        /* synthetic */ e(byte b) {
            this();
        }

        /* JADX INFO: renamed from: a */
        public final void m3126a(String str) {
            String[] strArrSplit;
            if (TextUtils.isEmpty(this.f2105a) || !str.contains(":") || (strArrSplit = str.split(":")) == null || strArrSplit.length <= 0) {
                this.f2105a = str;
            } else {
                this.f2105a = strArrSplit[0];
            }
        }

        @Override // javax.net.ssl.HostnameVerifier
        public final boolean verify(String str, SSLSession sSLSession) {
            HostnameVerifier defaultHostnameVerifier = HttpsURLConnection.getDefaultHostnameVerifier();
            if (!TextUtils.isEmpty(this.f2105a)) {
                return this.f2105a.equals(str);
            }
            if (!TextUtils.isEmpty(this.f2106b)) {
                return defaultHostnameVerifier.verify(this.f2106b, sSLSession);
            }
            return defaultHostnameVerifier.verify(str, sSLSession);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$d */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    private static class d {

        /* JADX INFO: renamed from: a */
        private Vector<e> f2103a;

        /* JADX INFO: renamed from: b */
        private volatile e f2104b;

        private d() {
            this.f2103a = new Vector<>();
            this.f2104b = new e((byte) 0);
        }

        /* synthetic */ d(byte b) {
            this();
        }

        /* JADX INFO: renamed from: a */
        public final e m3124a(String str) {
            if (TextUtils.isEmpty(str)) {
                return this.f2104b;
            }
            byte b = 0;
            for (int i = 0; i < this.f2103a.size(); i++) {
                e eVar = this.f2103a.get(i);
                if (eVar != null && eVar.m3125a().equals(str)) {
                    return eVar;
                }
            }
            e eVar2 = new e(b);
            eVar2.m3127b(str);
            this.f2103a.add(eVar2);
            return eVar2;
        }
    }

    /* JADX INFO: renamed from: a */
    static String m3102a(Map<String, String> map) {
        if (map == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            if (value == null) {
                value = "";
            }
            if (sb.length() > 0) {
                sb.append("&");
            }
            sb.append(URLEncoder.encode(key));
            sb.append("=");
            sb.append(URLEncoder.encode(value));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public boolean m3109b(String str) {
        if (this.f2068l) {
            return true;
        }
        return (!TextUtils.isEmpty(this.f2070n) && (this.f2070n.contains("rest") || this.f2070n.contains("apilocate"))) || m3111c(str);
    }

    /* JADX INFO: renamed from: c */
    private static boolean m3111c(String str) {
        return str.contains("rest") || str.contains("apilocate");
    }

    /* JADX INFO: renamed from: a */
    private static int m3094a(Exception exc) {
        if (exc instanceof SSLHandshakeException) {
            return 4101;
        }
        if (exc instanceof SSLKeyException) {
            return 4102;
        }
        if (exc instanceof SSLProtocolException) {
            return 4103;
        }
        if (exc instanceof SSLPeerUnverifiedException) {
            return 4104;
        }
        if (exc instanceof ConnectException) {
            return 6101;
        }
        if (exc instanceof SocketException) {
            return 6102;
        }
        return exc instanceof ConnectTimeoutException ? com.amap.api.services.core.AMapException.CODE_AMAP_NEARBY_KEY_NOT_BIND : exc instanceof SocketTimeoutException ? 2102 : 0;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$f */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    class f {

        /* JADX INFO: renamed from: a */
        long f2107a = 0;

        /* JADX INFO: renamed from: b */
        long f2108b = 0;

        /* JADX INFO: renamed from: c */
        c f2109c = new c();

        /* JADX INFO: renamed from: d */
        a f2110d;

        /* JADX INFO: renamed from: e */
        c f2111e;

        /* JADX INFO: renamed from: f */
        String f2112f;

        /* JADX INFO: renamed from: g */
        URL f2113g;

        f() {
        }

        /* JADX INFO: renamed from: a */
        public final void m3131a(AbstractC0792lc abstractC0792lc, URL url) {
            this.f2113g = url;
            this.f2109c.f2092d = url.getPath();
            this.f2109c.f2093e = url.getHost();
            if (!TextUtils.isEmpty(C0788kz.this.f2070n) && abstractC0792lc.getDegradeType().m3174b()) {
                c cVar = this.f2109c;
                cVar.f2091c = cVar.f2093e.replace(Operators.ARRAY_START_STR, "").replace(Operators.ARRAY_END_STR, "");
                this.f2109c.f2093e = C0788kz.this.f2070n;
            }
            if (abstractC0792lc.getDegradeType().m3174b()) {
                abstractC0792lc.setNon_degrade_final_Host(this.f2109c.f2093e);
            }
            if (abstractC0792lc.getDegradeType().m3176d()) {
                this.f2112f = abstractC0792lc.getNon_degrade_final_Host();
            }
        }

        /* JADX INFO: renamed from: a */
        public final void m3128a() {
            this.f2109c.f2096h = SystemClock.elapsedRealtime() - this.f2108b;
        }

        /* JADX INFO: renamed from: b */
        public final void m3133b() {
            this.f2109c.f2097i = SystemClock.elapsedRealtime() - this.f2108b;
        }

        /* JADX INFO: renamed from: c */
        public final void m3135c() {
            this.f2109c.f2098j = SystemClock.elapsedRealtime() - this.f2108b;
        }

        /* JADX INFO: renamed from: a */
        public final void m3132a(C0793ld c0793ld) {
            c cVarClone;
            try {
                this.f2109c.f2094f = SystemClock.elapsedRealtime() - this.f2107a;
                if (c0793ld != null) {
                    c0793ld.f2190f = this.f2109c.f2090b.m3175c();
                }
                if (this.f2109c.f2090b.m3174b() && this.f2109c.f2094f > 10000) {
                    C0717ii.m2438a(false, this.f2109c.f2093e);
                }
                if (this.f2109c.f2090b.m3176d()) {
                    C0717ii.m2438a(false, this.f2112f);
                }
                boolean zM3109b = C0788kz.this.m3109b(this.f2109c.f2093e);
                if (zM3109b) {
                    C0717ii.m2453c(this.f2109c);
                    C0717ii.m2437a(true, this.f2110d);
                    if (this.f2109c.f2094f > C0717ii.f1480e && (cVarClone = this.f2109c.clone()) != null) {
                        cVarClone.f2101m = 1;
                        C0717ii.m2448b(cVarClone);
                        cVarClone.toString();
                        C0788kz.m3107b();
                    }
                }
                C0717ii.m2436a(this.f2113g.toString(), this.f2109c.f2090b.m3175c(), false, zM3109b);
                this.f2109c.toString();
                C0788kz.m3107b();
            } catch (Throwable unused) {
            }
        }

        /* JADX INFO: renamed from: a */
        public final void m3129a(int i) {
            "----errorcode-----".concat(String.valueOf(i));
            C0788kz.m3107b();
            try {
                this.f2109c.f2094f = SystemClock.elapsedRealtime() - this.f2107a;
                this.f2109c.f2101m = i;
                if (this.f2109c.f2090b.m3177e()) {
                    C0717ii.m2438a(false, this.f2109c.f2093e);
                }
                boolean zM3109b = C0788kz.this.m3109b(this.f2109c.f2093e);
                if (zM3109b) {
                    if (C0788kz.this.f2072p && !TextUtils.isEmpty(C0788kz.this.f2070n) && this.f2109c.f2090b.m3174b()) {
                        C0717ii.m2455d();
                    }
                    if (this.f2109c.f2090b.m3175c()) {
                        C0717ii.m2438a(this.f2109c.f2090b.m3175c(), this.f2109c.f2093e);
                    }
                    C0717ii.m2453c(this.f2111e);
                    C0717ii.m2437a(false, this.f2110d);
                    C0717ii.m2448b(this.f2109c);
                }
                C0717ii.m2436a(this.f2113g.toString(), this.f2109c.f2090b.m3175c(), true, zM3109b);
                this.f2109c.toString();
                C0788kz.m3107b();
            } catch (Throwable unused) {
            }
        }

        /* JADX INFO: renamed from: b */
        public final void m3134b(int i) {
            this.f2109c.f2102n = i;
        }

        /* JADX INFO: renamed from: a */
        public final void m3130a(long j) {
            this.f2109c.f2100l = new DecimalFormat("0.00").format(j / 1024.0f);
        }

        /* JADX INFO: renamed from: d */
        public final void m3136d() {
            c cVarClone = this.f2109c.clone();
            if (this.f2109c.f2094f > C0717ii.f1480e) {
                cVarClone.f2101m = 1;
            }
            C0717ii.m2432a(cVarClone);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$c */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class c implements Cloneable {

        /* JADX INFO: renamed from: a */
        public String f2089a = "";

        /* JADX INFO: renamed from: b */
        public AbstractC0792lc.b f2090b = AbstractC0792lc.b.FIRST_NONDEGRADE;

        /* JADX INFO: renamed from: c */
        public String f2091c = "";

        /* JADX INFO: renamed from: d */
        public String f2092d = "";

        /* JADX INFO: renamed from: e */
        public String f2093e = "";

        /* JADX INFO: renamed from: f */
        public long f2094f = 0;

        /* JADX INFO: renamed from: g */
        public long f2095g = 0;

        /* JADX INFO: renamed from: h */
        public long f2096h = 0;

        /* JADX INFO: renamed from: i */
        public long f2097i = 0;

        /* JADX INFO: renamed from: j */
        public long f2098j = 0;

        /* JADX INFO: renamed from: k */
        public String f2099k = Operators.SUB;

        /* JADX INFO: renamed from: l */
        public String f2100l = Operators.SUB;

        /* JADX INFO: renamed from: m */
        public int f2101m = 0;

        /* JADX INFO: renamed from: n */
        public int f2102n = 0;

        /* JADX INFO: Access modifiers changed from: protected */
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final c clone() {
            try {
                return (c) super.clone();
            } catch (CloneNotSupportedException unused) {
                return null;
            }
        }

        /* JADX INFO: renamed from: b */
        protected final String m3123b() {
            String str;
            String str2;
            if (TextUtils.isEmpty(this.f2091c)) {
                str = "-#";
            } else {
                str = this.f2091c + "#";
            }
            if (!TextUtils.isEmpty(this.f2092d)) {
                str2 = str + this.f2092d + "#";
            } else {
                str2 = str + "-#";
            }
            String strM2568b = C0721im.m2568b(C0780kr.m2996a(((((str2 + this.f2090b.m3173a() + "#") + this.f2096h + "#") + this.f2098j + "#") + this.f2094f).getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
            C0788kz.m3107b();
            return strM2568b;
        }

        public final String toString() {
            return "RequestInfo{csid='" + this.f2089a + "', degradeType=" + this.f2090b + ", serverIp='" + this.f2091c + "', path='" + this.f2092d + "', hostname='" + this.f2093e + "', totalTime=" + this.f2094f + ", DNSTime=" + this.f2095g + ", connectionTime=" + this.f2096h + ", writeTime=" + this.f2097i + ", readTime=" + this.f2098j + ", serverTime='" + this.f2099k + "', datasize='" + this.f2100l + "', errorcode=" + this.f2101m + ", errorcodeSub=" + this.f2102n + Operators.BLOCK_END;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kz$a */
    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class a implements Cloneable, Comparable {

        /* JADX INFO: renamed from: a */
        public int f2077a;

        /* JADX INFO: renamed from: b */
        public String f2078b;

        /* JADX INFO: renamed from: c */
        public String f2079c;

        /* JADX INFO: renamed from: d */
        public String f2080d;

        /* JADX INFO: renamed from: e */
        public String f2081e;

        /* JADX INFO: renamed from: f */
        public int f2082f;

        /* JADX INFO: renamed from: g */
        public int f2083g;

        /* JADX INFO: renamed from: h */
        public int f2084h;

        /* JADX INFO: renamed from: i */
        public long f2085i;

        /* JADX INFO: renamed from: j */
        public volatile AtomicInteger f2086j = new AtomicInteger(1);

        public a(c cVar) {
            this.f2078b = cVar.f2091c;
            this.f2079c = cVar.f2093e;
            this.f2081e = cVar.f2092d;
            this.f2082f = cVar.f2101m;
            this.f2083g = cVar.f2102n;
            this.f2084h = cVar.f2090b.m3173a();
            this.f2080d = cVar.f2089a;
            this.f2085i = cVar.f2094f;
            if (this.f2082f == 10) {
                this.f2077a = 0;
            }
        }

        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final a clone() {
            try {
                return (a) super.clone();
            } catch (CloneNotSupportedException unused) {
                return null;
            }
        }

        @Override // java.lang.Comparable
        public final int compareTo(Object obj) {
            return this.f2077a - ((a) obj).f2077a;
        }

        /* JADX INFO: renamed from: b */
        public final String m3121b() {
            String str;
            String str2;
            String str3;
            String str4;
            try {
                String str5 = this.f2082f + "#";
                if (!TextUtils.isEmpty(this.f2081e)) {
                    str = str5 + this.f2081e + "#";
                } else {
                    str = str5 + "-#";
                }
                String str6 = (str + this.f2084h + "#") + this.f2086j + "#";
                if (!TextUtils.isEmpty(this.f2078b)) {
                    str2 = str6 + this.f2078b + "#";
                } else {
                    str2 = str6 + "-#";
                }
                if (this.f2082f == 1) {
                    str3 = str2 + this.f2080d + "#";
                } else {
                    str3 = str2 + "-#";
                }
                if (this.f2082f == 1) {
                    str4 = str3 + this.f2085i + "#";
                } else {
                    str4 = str3 + "-#";
                }
                String strM2568b = C0721im.m2568b(C0780kr.m2996a(((str4 + this.f2079c + "#") + this.f2083g).getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                C0788kz.m3107b();
                return strM2568b;
            } catch (Exception unused) {
                return null;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m3099a(String str, String str2) {
        return String.format("platform=Android&sdkversion=%s&product=%s&manufacture=%s&abitype=%s", str, str2, Build.MANUFACTURER, C0717ii.f1478c != null ? C0729iu.m2654a(C0717ii.f1478c) : "");
    }
}
