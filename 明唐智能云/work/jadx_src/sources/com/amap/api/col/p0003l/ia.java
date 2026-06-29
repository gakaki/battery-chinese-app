package com.amap.api.col.p0003l;

import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.p0003l.fk;
import com.amap.api.col.p0003l.hw;
import com.amap.api.col.p0003l.id;
import com.amap.api.maps.AMapException;
import com.huawei.hms.framework.common.ContainerUtils;
import com.umeng.analytics.pro.o;
import com.xiaomi.mipush.sdk.Constants;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.lang.ref.SoftReference;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.Proxy;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.URLEncoder;
import java.net.UnknownHostException;
import java.text.DecimalFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.Vector;
import java.util.concurrent.atomic.AtomicInteger;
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

/* JADX INFO: compiled from: HttpUrlUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class ia {
    private static SoftReference<SSLContext> k;
    private static SoftReference<ib> t;
    private boolean a;
    private SSLContext b;
    private Proxy c;
    private String g;
    private hw.a h;
    private d i;
    private boolean l;
    private String m;
    private String n;
    private volatile boolean d = false;
    private long e = -1;
    private long f = 0;
    private String j = "";
    private boolean o = false;
    private boolean p = false;
    private String q = "";
    private String r = "";
    private String s = "";
    private f u = new f();

    public static void b() {
    }

    private void d(id idVar) throws fi {
        this.i = new d((byte) 0);
        this.p = idVar.isIPV6Request();
        this.c = idVar.getProxy();
        this.h = idVar.getUrlConnectionImpl();
        this.l = idVar.isBinary();
        this.j = idVar.parseSdkNameFromRequest();
        this.a = fo.a().a(idVar.isHttps());
        String strB = idVar.getDegradeType().b() ? idVar.b() : idVar.a();
        this.m = strB;
        this.m = hz.a(strB, this.j);
        this.n = idVar.getIPDNSName();
        if ("loc".equals(this.j)) {
            String strA = idVar.a();
            String strB2 = idVar.b();
            if (!TextUtils.isEmpty(strA)) {
                try {
                    this.r = new URL(strA).getHost();
                } catch (Exception unused) {
                }
            }
            if (TextUtils.isEmpty(strB2)) {
                return;
            }
            try {
                if (!TextUtils.isEmpty(this.n)) {
                    this.q = this.n;
                } else {
                    this.q = new URL(strB2).getHost();
                }
            } catch (Exception unused2) {
            }
        }
    }

    ia() {
        fk.e();
        try {
            this.g = UUID.randomUUID().toString().replaceAll(Constants.ACCEPT_TIME_SEPARATOR_SERVER, "").toLowerCase();
        } catch (Throwable th) {
            gv.a(th, "ht", "ic");
        }
    }

    final void a() {
        this.d = true;
    }

    final void a(long j) {
        this.f = j;
    }

    final void b(long j) {
        this.e = j;
    }

    private static String a(String str, Map<String, String> map) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        if (hw.e != null) {
            if (map != null) {
                map.putAll(hw.e);
            } else {
                map = hw.e;
            }
        }
        if (map == null || map.size() <= 0) {
            return str;
        }
        int iIndexOf = str.indexOf("?");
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
        String strA = a(map);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        if (iIndexOf >= 0) {
            if (!str.endsWith("?") && !str.endsWith("&")) {
                stringBuffer.append("&");
            }
        } else {
            stringBuffer.append("?");
        }
        if (strA != null) {
            stringBuffer.append(strA);
        }
        return stringBuffer.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x0076  */
    /* JADX WARN: Removed duplicated region for block: B:505:0x0520 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:509:0x042e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:511:0x0439 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:513:0x0556 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:515:0x0561 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:517:0x046c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:519:0x0477 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:523:0x0385 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:527:0x0390 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:529:0x0597 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:531:0x05a2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:533:0x04aa A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:535:0x04b5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:537:0x03bd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:539:0x03c8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:541:0x05d5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:543:0x04df A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:545:0x05e0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:550:0x04ea A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:552:0x03f2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:554:0x03fd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:560:0x0515 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:564:0x041d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:568:0x03e1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:570:0x0545 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:574:0x0504 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:576:0x045b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:578:0x03ac A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:580:0x0374 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:582:0x04ce A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:584:0x0586 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:586:0x05c4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:588:0x0499 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final void a(com.amap.api.col.p0003l.id r20, com.amap.api.col.3l.hy.a r21) {
        /*
            Method dump skipped, instruction units count: 1560
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.ia.a(com.amap.api.col.3l.id, com.amap.api.col.3l.hy$a):void");
    }

    final Map<String, String> a(id idVar) throws fi {
        int i;
        HttpURLConnection httpURLConnection;
        String headerFieldKey;
        HttpURLConnection httpURLConnection2 = null;
        try {
            try {
                d(idVar);
                this.m = a(this.m, idVar.getParams());
                httpURLConnection = a(idVar, false, false).a;
            } catch (Throwable th) {
                if (0 != 0) {
                    try {
                        httpURLConnection2.disconnect();
                    } catch (Throwable th2) {
                        gv.a(th2, "hth", "mgr");
                    }
                }
                this.u.d();
                throw th;
            }
        } catch (fi e2) {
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
            this.u.b = SystemClock.elapsedRealtime();
            httpURLConnection.connect();
            this.u.a();
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode >= 400) {
                this.u.b(responseCode);
                this.u.a(10);
                fi fiVar = new fi("http读取header失败");
                fiVar.a(responseCode);
                throw fiVar;
            }
            HashMap map = new HashMap();
            for (i = 0; i < 50 && (headerFieldKey = httpURLConnection.getHeaderFieldKey(i)) != null; i++) {
                map.put(headerFieldKey.toLowerCase(), httpURLConnection.getHeaderField(headerFieldKey));
            }
            this.u.a((ie) null);
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th4) {
                    gv.a(th4, "hth", "mgr");
                }
            }
            this.u.d();
            return map;
        } catch (fi e8) {
            e = e8;
            this.u.a(e.g());
            throw e;
        } catch (ConnectTimeoutException e9) {
            e = e9;
            e.printStackTrace();
            this.u.b(a(e));
            this.u.a(2);
            throw new fi("IO 操作异常 - IOException");
        } catch (InterruptedIOException unused5) {
            this.u.b(7101);
            this.u.a(7);
            throw new fi(AMapException.ERROR_UNKNOWN);
        } catch (ConnectException e10) {
            e = e10;
            this.u.b(a(e));
            this.u.a(6);
            throw new fi(AMapException.ERROR_CONNECTION);
        } catch (MalformedURLException unused6) {
            this.u.a(8);
            throw new fi("url异常 - MalformedURLException");
        } catch (SocketException e11) {
            e = e11;
            this.u.b(a(e));
            this.u.a(6);
            throw new fi(AMapException.ERROR_SOCKET);
        } catch (SocketTimeoutException e12) {
            e = e12;
            this.u.b(a(e));
            this.u.a(2);
            throw new fi("socket 连接超时 - SocketTimeoutException");
        } catch (UnknownHostException unused7) {
            this.u.a(9);
            throw new fi("未知主机 - UnKnowHostException");
        } catch (SSLException e13) {
            e = e13;
            e.printStackTrace();
            this.u.b(a(e));
            this.u.a(4);
            throw new fi("IO 操作异常 - IOException");
        } catch (IOException unused8) {
            this.u.a(7);
            throw new fi("IO 操作异常 - IOException");
        } catch (Throwable th5) {
            th = th5;
            this.u.a(9);
            th.printStackTrace();
            throw new fi(AMapException.ERROR_UNKNOWN);
        }
    }

    final ie b(id idVar) throws fi {
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                try {
                    try {
                        try {
                            try {
                                try {
                                    try {
                                        d(idVar);
                                        String strA = a(this.m, idVar.getParams());
                                        this.m = strA;
                                        ie ieVarB = hz.b(strA, this.j);
                                        if (ieVarB == null) {
                                            b bVarA = a(idVar, false, true);
                                            httpURLConnection = bVarA.a;
                                            this.u.b = SystemClock.elapsedRealtime();
                                            httpURLConnection.connect();
                                            this.u.a();
                                            ie ieVarA = a(bVarA, idVar.isIgnoreGZip());
                                            this.u.a(ieVarA);
                                            if (httpURLConnection != null) {
                                                try {
                                                    httpURLConnection.disconnect();
                                                } catch (Throwable th) {
                                                    gv.a(th, "ht", "mgr");
                                                }
                                            }
                                            this.u.d();
                                            return ieVarA;
                                        }
                                        this.u.d();
                                        return ieVarB;
                                    } catch (SocketException e2) {
                                        this.u.b(a(e2));
                                        this.u.a(6);
                                        throw new fi(AMapException.ERROR_SOCKET);
                                    }
                                } catch (fi e3) {
                                    if (!e3.i() && e3.g() != 10) {
                                        this.u.a(e3.f());
                                    }
                                    throw e3;
                                }
                            } catch (ConnectException e4) {
                                this.u.b(a(e4));
                                this.u.a(6);
                                throw new fi(AMapException.ERROR_CONNECTION);
                            }
                        } catch (SSLException e5) {
                            e5.printStackTrace();
                            this.u.b(a(e5));
                            this.u.a(4);
                            throw new fi("IO 操作异常 - IOException");
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                            this.u.a(9);
                            throw new fi(AMapException.ERROR_UNKNOWN);
                        }
                    } catch (MalformedURLException unused) {
                        this.u.a(8);
                        throw new fi("url异常 - MalformedURLException");
                    } catch (UnknownHostException unused2) {
                        this.u.a(9);
                        throw new fi("未知主机 - UnKnowHostException");
                    }
                } catch (SocketTimeoutException e6) {
                    this.u.b(a(e6));
                    this.u.a(2);
                    throw new fi("socket 连接超时 - SocketTimeoutException");
                } catch (ConnectTimeoutException e7) {
                    e7.printStackTrace();
                    this.u.b(a(e7));
                    this.u.a(2);
                    throw new fi("IO 操作异常 - IOException");
                }
            } catch (InterruptedIOException unused3) {
                this.u.b(7101);
                this.u.a(7);
                throw new fi(AMapException.ERROR_UNKNOWN);
            } catch (IOException unused4) {
                this.u.a(7);
                throw new fi("IO 操作异常 - IOException");
            }
        } catch (Throwable th3) {
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th4) {
                    gv.a(th4, "ht", "mgr");
                }
            }
            this.u.d();
            throw th3;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v17 */
    final ie c(id idVar) throws fi {
        OutputStream outputStream;
        DataOutputStream dataOutputStream = 0;
        dataOutputStream = 0;
        try {
            try {
                d(idVar);
                ie ieVarB = hz.b(this.m, this.j);
                if (ieVarB == null) {
                    b bVarA = a(idVar, true, true);
                    HttpURLConnection httpURLConnection = bVarA.a;
                    try {
                        this.u.b = SystemClock.elapsedRealtime();
                        httpURLConnection.connect();
                        this.u.a();
                        byte[] entityBytes = idVar.getEntityBytes();
                        if (entityBytes == null || entityBytes.length == 0) {
                            Map<String, String> params = idVar.getParams();
                            if (hw.e != null) {
                                if (params != null) {
                                    params.putAll(hw.e);
                                } else {
                                    params = hw.e;
                                }
                            }
                            String strA = a(params);
                            if (!TextUtils.isEmpty(strA)) {
                                entityBytes = fv.a(strA);
                            }
                        }
                        if (entityBytes != null && entityBytes.length > 0) {
                            try {
                                this.u.b = SystemClock.elapsedRealtime();
                                outputStream = httpURLConnection.getOutputStream();
                                try {
                                    DataOutputStream dataOutputStream2 = new DataOutputStream(outputStream);
                                    try {
                                        dataOutputStream2.write(entityBytes);
                                        dataOutputStream2.close();
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.u.b();
                                    } catch (Throwable th) {
                                        th = th;
                                        dataOutputStream = dataOutputStream2;
                                        if (dataOutputStream != 0) {
                                            dataOutputStream.close();
                                        }
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.u.b();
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
                        ie ieVarA = a(bVarA, idVar.isIgnoreGZip());
                        this.u.a(ieVarA);
                        if (httpURLConnection != null) {
                            try {
                                httpURLConnection.disconnect();
                            } catch (Throwable th4) {
                                gv.a(th4, "ht", "mPt");
                            }
                        }
                        this.u.d();
                        return ieVarA;
                    } catch (fi e2) {
                        e = e2;
                    } catch (ConnectTimeoutException e3) {
                        e = e3;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(2);
                        throw new fi("IO 操作异常 - IOException");
                    } catch (InterruptedIOException unused) {
                        this.u.b(7101);
                        this.u.a(7);
                        throw new fi(AMapException.ERROR_UNKNOWN);
                    } catch (ConnectException e4) {
                        e = e4;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(6);
                        throw new fi(AMapException.ERROR_CONNECTION);
                    } catch (MalformedURLException e5) {
                        e = e5;
                        e.printStackTrace();
                        this.u.a(8);
                        throw new fi("url异常 - MalformedURLException");
                    } catch (SocketException e6) {
                        e = e6;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(6);
                        throw new fi(AMapException.ERROR_SOCKET);
                    } catch (SocketTimeoutException e7) {
                        e = e7;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(2);
                        throw new fi("socket 连接超时 - SocketTimeoutException");
                    } catch (UnknownHostException e8) {
                        e = e8;
                        e.printStackTrace();
                        this.u.a(5);
                        throw new fi("未知主机 - UnKnowHostException");
                    } catch (SSLException e9) {
                        e = e9;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(4);
                        throw new fi("IO 操作异常 - IOException");
                    } catch (IOException e10) {
                        e = e10;
                        e.printStackTrace();
                        this.u.a(7);
                        throw new fi("IO 操作异常 - IOException");
                    } catch (Throwable th5) {
                        th = th5;
                        gv.a(th, "ht", "mPt");
                        this.u.a(9);
                        throw new fi(AMapException.ERROR_UNKNOWN);
                    }
                } else {
                    this.u.d();
                    return ieVarB;
                }
            } catch (Throwable th6) {
                if (0 != 0) {
                    try {
                        dataOutputStream.disconnect();
                    } catch (Throwable th7) {
                        gv.a(th7, "ht", "mPt");
                    }
                }
                this.u.d();
                throw th6;
            }
        } catch (fi e11) {
            e = e11;
        } catch (InterruptedIOException unused2) {
        } catch (ConnectException e12) {
            e = e12;
        } catch (MalformedURLException e13) {
            e = e13;
        } catch (SocketException e14) {
            e = e14;
        } catch (SocketTimeoutException e15) {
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
        if (!e.i() && e.g() != 10) {
            this.u.a(e.g());
        }
        gv.a(e, "ht", "mPt");
        throw e;
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class b {
        public HttpURLConnection a;
        public int b = this.b;
        public int b = this.b;

        public b(HttpURLConnection httpURLConnection) {
            this.a = httpURLConnection;
        }
    }

    private ib c() {
        try {
            if (t == null || t.get() == null) {
                t = new SoftReference<>(new ib(fk.c, this.b));
            }
            ib ibVar = k != null ? t.get() : null;
            return ibVar == null ? new ib(fk.c, this.b) : ibVar;
        } catch (Throwable th) {
            gy.b(th, "ht", "gsf");
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:127:0x0271  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x02a1  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x02b0  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0202 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:144:0x00d3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0062  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x014a A[Catch: all -> 0x01b8, TryCatch #2 {all -> 0x01b8, blocks: (B:45:0x00d3, B:48:0x00eb, B:50:0x00ee, B:52:0x00f2, B:54:0x00f8, B:58:0x0101, B:61:0x010d, B:63:0x0110, B:65:0x0116, B:75:0x0144, B:77:0x014a, B:79:0x0154, B:81:0x0165, B:83:0x018d, B:85:0x01ae, B:86:0x01b1, B:66:0x012c, B:68:0x0130, B:70:0x0133, B:72:0x0139, B:73:0x0140), top: B:144:0x00d3 }] */
    /* JADX WARN: Removed duplicated region for block: B:91:0x01bd  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x01e9  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x01ee  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x01f1  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.amap.api.col.3l.ia.b a(com.amap.api.col.p0003l.id r17, boolean r18, boolean r19) throws java.io.IOException, com.amap.api.col.p0003l.fi {
        /*
            Method dump skipped, instruction units count: 702
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.ia.a(com.amap.api.col.3l.id, boolean, boolean):com.amap.api.col.3l.ia$b");
    }

    private static String a(HttpURLConnection httpURLConnection) {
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
    /* JADX WARN: Removed duplicated region for block: B:105:0x017a A[Catch: all -> 0x01c7, IOException -> 0x01cd, SocketTimeoutException -> 0x01fb, ConnectTimeoutException -> 0x0200, TRY_ENTER, TryCatch #18 {SocketTimeoutException -> 0x01fb, ConnectTimeoutException -> 0x0200, IOException -> 0x01cd, all -> 0x01c7, blocks: (B:3:0x0009, B:5:0x001d, B:7:0x0027, B:9:0x002d, B:10:0x0034, B:44:0x00a8, B:105:0x017a, B:106:0x01c6), top: B:165:0x0009 }] */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0220 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:158:0x022b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:166:0x020a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:168:0x0215 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:183:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00a3 A[PHI: r4
      0x00a3: PHI (r4v10 java.lang.String) = (r4v0 java.lang.String), (r4v26 java.lang.String), (r4v26 java.lang.String) binds: [B:4:0x001b, B:152:0x00a3, B:12:0x0044] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00a8 A[Catch: all -> 0x01c7, IOException -> 0x01cd, SocketTimeoutException -> 0x01fb, ConnectTimeoutException -> 0x0200, TRY_ENTER, TRY_LEAVE, TryCatch #18 {SocketTimeoutException -> 0x01fb, ConnectTimeoutException -> 0x0200, IOException -> 0x01cd, all -> 0x01c7, blocks: (B:3:0x0009, B:5:0x001d, B:7:0x0027, B:9:0x002d, B:10:0x0034, B:44:0x00a8, B:105:0x017a, B:106:0x01c6), top: B:165:0x0009 }] */
    /* JADX WARN: Type inference failed for: r6v0 */
    /* JADX WARN: Type inference failed for: r6v20 */
    /* JADX WARN: Type inference failed for: r6v21 */
    /* JADX WARN: Type inference failed for: r6v3, types: [java.io.InputStream] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.amap.api.col.p0003l.ie a(com.amap.api.col.3l.ia.b r17, boolean r18) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 565
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.ia.a(com.amap.api.col.3l.ia$b, boolean):com.amap.api.col.3l.ie");
    }

    private static String b(Map<String, List<String>> map) {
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

    /* JADX WARN: Removed duplicated region for block: B:17:0x003c  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x003f A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0040  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private boolean a(java.util.Map<java.lang.String, java.util.List<java.lang.String>> r7, boolean r8) {
        /*
            r6 = this;
            java.lang.String r0 = "#"
            java.lang.String r1 = "lct"
            r2 = 1
            r3 = 0
            java.lang.String r4 = "sc"
            java.lang.Object r4 = r7.get(r4)     // Catch: java.lang.Throwable -> L62
            java.util.List r4 = (java.util.List) r4     // Catch: java.lang.Throwable -> L62
            if (r4 == 0) goto L3c
            int r5 = r4.size()     // Catch: java.lang.Throwable -> L62
            if (r5 <= 0) goto L3c
            java.lang.Object r4 = r4.get(r3)     // Catch: java.lang.Throwable -> L62
            java.lang.String r4 = (java.lang.String) r4     // Catch: java.lang.Throwable -> L62
            boolean r5 = android.text.TextUtils.isEmpty(r4)     // Catch: java.lang.Throwable -> L62
            if (r5 != 0) goto L3c
            boolean r5 = r4.contains(r0)     // Catch: java.lang.Throwable -> L62
            if (r5 != 0) goto L2a
        L28:
            r0 = 1
            goto L3d
        L2a:
            java.lang.String[] r0 = r4.split(r0)     // Catch: java.lang.Throwable -> L62
            int r4 = r0.length     // Catch: java.lang.Throwable -> L62
            if (r4 <= r2) goto L3c
            java.lang.String r4 = "1"
            r0 = r0[r2]     // Catch: java.lang.Throwable -> L62
            boolean r0 = r4.equals(r0)     // Catch: java.lang.Throwable -> L62
            if (r0 == 0) goto L3c
            goto L28
        L3c:
            r0 = 0
        L3d:
            if (r0 != 0) goto L40
            return r3
        L40:
            if (r8 == 0) goto L63
            boolean r8 = r7.containsKey(r1)     // Catch: java.lang.Throwable -> L62
            if (r8 == 0) goto L62
            java.lang.Object r7 = r7.get(r1)     // Catch: java.lang.Throwable -> L62
            java.util.List r7 = (java.util.List) r7     // Catch: java.lang.Throwable -> L62
            if (r7 == 0) goto L62
            int r8 = r7.size()     // Catch: java.lang.Throwable -> L62
            if (r8 <= 0) goto L62
            long r7 = com.amap.api.col.p0003l.fk.a(r7)     // Catch: java.lang.Throwable -> L62
            java.lang.String r0 = r6.j     // Catch: java.lang.Throwable -> L62
            boolean r7 = com.amap.api.col.p0003l.fk.a(r0, r7)     // Catch: java.lang.Throwable -> L62
            r2 = r7
            goto L63
        L62:
            r2 = 0
        L63:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.p0003l.ia.a(java.util.Map, boolean):boolean");
    }

    private void a(Map<String, String> map, HttpURLConnection httpURLConnection, boolean z) {
        c cVarG;
        if (map != null) {
            try {
                for (String str : map.keySet()) {
                    httpURLConnection.addRequestProperty(str, map.get(str));
                }
            } catch (Throwable th) {
                gv.a(th, "ht", "adh");
                return;
            }
        }
        if (hw.d != null) {
            for (String str2 : hw.d.keySet()) {
                httpURLConnection.addRequestProperty(str2, hw.d.get(str2));
            }
        }
        String strB = "";
        if (z && !this.m.contains("/v3/iasdkauth") && !TextUtils.isEmpty(this.j) && fk.d(this.j)) {
            this.o = true;
            fk.g gVarF = fk.f(this.j);
            httpURLConnection.addRequestProperty("lct", String.valueOf(gVarF.a));
            httpURLConnection.addRequestProperty("lct-info", gVarF.b);
            httpURLConnection.addRequestProperty("aks", fk.c(fk.a(this.j)));
            httpURLConnection.addRequestProperty("lct-args", a(fk.b(this.j) != null ? fk.b(this.j).b() : "", this.j));
        }
        httpURLConnection.addRequestProperty("csid", this.g);
        if (a(this.u.c.e)) {
            f fVar = this.u;
            if (!TextUtils.isEmpty(fVar.c.c)) {
                strB = fn.b(hs.a(fVar.c.c.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                StringBuilder sb = new StringBuilder("上报本次请求serverIp:");
                sb.append(fVar.c.c);
                sb.append("加密后：");
                sb.append(strB);
            }
            if (!TextUtils.isEmpty(strB)) {
                httpURLConnection.addRequestProperty("sip", strB);
            }
            if (fk.j && (cVarG = fk.g()) != null) {
                httpURLConnection.addRequestProperty("nls", cVarG.b());
                this.u.e = cVarG;
            }
            a aVarF = fk.f();
            if (aVarF != null) {
                httpURLConnection.addRequestProperty("nlf", aVarF.b());
                this.u.d = aVarF;
            }
        }
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    private static class e implements HostnameVerifier {
        private String a;
        private String b;

        private e() {
        }

        /* synthetic */ e(byte b) {
            this();
        }

        public final void a(String str) {
            String[] strArrSplit;
            if (!TextUtils.isEmpty(this.a) && str.contains(":") && (strArrSplit = str.split(":")) != null && strArrSplit.length > 0) {
                this.a = strArrSplit[0];
            } else {
                this.a = str;
            }
        }

        public final void b(String str) {
            this.b = str;
        }

        public final String a() {
            return this.b;
        }

        @Override // javax.net.ssl.HostnameVerifier
        public final boolean verify(String str, SSLSession sSLSession) {
            HostnameVerifier defaultHostnameVerifier = HttpsURLConnection.getDefaultHostnameVerifier();
            if (!TextUtils.isEmpty(this.a)) {
                return this.a.equals(str);
            }
            if (!TextUtils.isEmpty(this.b)) {
                return defaultHostnameVerifier.verify(this.b, sSLSession);
            }
            return defaultHostnameVerifier.verify(str, sSLSession);
        }
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    private static class d {
        private Vector<e> a;
        private volatile e b;

        private d() {
            this.a = new Vector<>();
            this.b = new e((byte) 0);
        }

        /* synthetic */ d(byte b) {
            this();
        }

        public final e a(String str) {
            if (TextUtils.isEmpty(str)) {
                return this.b;
            }
            byte b = 0;
            for (int i = 0; i < this.a.size(); i++) {
                e eVar = this.a.get(i);
                if (eVar != null && eVar.a().equals(str)) {
                    return eVar;
                }
            }
            e eVar2 = new e(b);
            eVar2.b(str);
            this.a.add(eVar2);
            return eVar2;
        }
    }

    static String a(Map<String, String> map) {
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
            sb.append(ContainerUtils.KEY_VALUE_DELIMITER);
            sb.append(URLEncoder.encode(value));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(String str) {
        if (this.l) {
            return true;
        }
        return (!TextUtils.isEmpty(this.n) && (this.n.contains("rest") || this.n.contains("apilocate"))) || b(str);
    }

    private static boolean b(String str) {
        return str.contains("rest") || str.contains("apilocate");
    }

    private static int a(Exception exc) {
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
            return o.a.h;
        }
        if (exc instanceof ConnectException) {
            return 6101;
        }
        if (exc instanceof SocketException) {
            return 6102;
        }
        return exc instanceof ConnectTimeoutException ? com.amap.api.services.core.AMapException.CODE_AMAP_NEARBY_KEY_NOT_BIND : exc instanceof SocketTimeoutException ? 2102 : 0;
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    class f {
        long a = 0;
        long b = 0;
        c c = new c();
        a d;
        c e;
        String f;
        URL g;

        f() {
        }

        public final void a(id idVar, URL url) {
            this.g = url;
            this.c.d = url.getPath();
            this.c.e = url.getHost();
            if (!TextUtils.isEmpty(ia.this.n) && idVar.getDegradeType().b()) {
                c cVar = this.c;
                cVar.c = cVar.e.replace("[", "").replace("]", "");
                this.c.e = ia.this.n;
            }
            if (idVar.getDegradeType().b()) {
                idVar.setNon_degrade_final_Host(this.c.e);
            }
            if (idVar.getDegradeType().d()) {
                this.f = idVar.getNon_degrade_final_Host();
            }
        }

        public final void a() {
            this.c.h = SystemClock.elapsedRealtime() - this.b;
        }

        public final void b() {
            this.c.i = SystemClock.elapsedRealtime() - this.b;
        }

        public final void c() {
            this.c.j = SystemClock.elapsedRealtime() - this.b;
        }

        public final void a(ie ieVar) {
            c cVarClone;
            try {
                this.c.f = SystemClock.elapsedRealtime() - this.a;
                if (ieVar != null) {
                    ieVar.f = this.c.b.c();
                }
                if (this.c.b.b() && this.c.f > com.heytap.mcssdk.constant.a.q) {
                    fk.a(false, this.c.e);
                }
                if (this.c.b.d()) {
                    fk.a(false, this.f);
                }
                boolean zA = ia.this.a(this.c.e);
                if (zA) {
                    fk.c(this.c);
                    fk.a(true, this.d);
                    if (this.c.f > fk.e && (cVarClone = this.c.clone()) != null) {
                        cVarClone.m = 1;
                        fk.b(cVarClone);
                        new StringBuilder("!!!finish&error-").append(cVarClone.toString());
                        ia.b();
                    }
                }
                fk.a(this.g.toString(), this.c.b.c(), false, zA);
                new StringBuilder("!!!finish-").append(this.c.toString());
                ia.b();
            } catch (Throwable unused) {
            }
        }

        public final void a(int i) {
            "----errorcode-----".concat(String.valueOf(i));
            ia.b();
            try {
                this.c.f = SystemClock.elapsedRealtime() - this.a;
                this.c.m = i;
                if (this.c.b.e()) {
                    fk.a(false, this.c.e);
                }
                boolean zA = ia.this.a(this.c.e);
                if (zA) {
                    if (ia.this.p && !TextUtils.isEmpty(ia.this.n) && this.c.b.b()) {
                        fk.d();
                    }
                    if (this.c.b.c()) {
                        fk.a(this.c.b.c(), this.c.e);
                    }
                    fk.c(this.e);
                    fk.a(false, this.d);
                    fk.b(this.c);
                }
                fk.a(this.g.toString(), this.c.b.c(), true, zA);
                new StringBuilder("!!!error-").append(this.c.toString());
                ia.b();
            } catch (Throwable unused) {
            }
        }

        public final void b(int i) {
            this.c.n = i;
        }

        public final void a(long j) {
            this.c.l = new DecimalFormat("0.00").format(j / 1024.0f);
        }

        public final void d() {
            c cVarClone = this.c.clone();
            if (this.c.f > fk.e) {
                cVarClone.m = 1;
            }
            fk.a(cVarClone);
        }
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class c implements Cloneable {
        public String a = "";
        public id.b b = id.b.FIRST_NONDEGRADE;
        public String c = "";
        public String d = "";
        public String e = "";
        public long f = 0;
        public long g = 0;
        public long h = 0;
        public long i = 0;
        public long j = 0;
        public String k = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        public String l = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        public int m = 0;
        public int n = 0;

        /* JADX INFO: Access modifiers changed from: protected */
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public final c clone() {
            try {
                return (c) super.clone();
            } catch (CloneNotSupportedException unused) {
                return null;
            }
        }

        protected final String b() {
            String str;
            String str2;
            if (TextUtils.isEmpty(this.c)) {
                str = "-#";
            } else {
                str = this.c + "#";
            }
            if (!TextUtils.isEmpty(this.d)) {
                str2 = str + this.d + "#";
            } else {
                str2 = str + "-#";
            }
            String str3 = (((str2 + this.b.a() + "#") + this.h + "#") + this.j + "#") + this.f;
            String strB = fn.b(hs.a(str3.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
            StringBuilder sb = new StringBuilder("上报耗时数据");
            sb.append(str3);
            sb.append("加密后：");
            sb.append(strB);
            ia.b();
            return strB;
        }

        public final String toString() {
            return "RequestInfo{csid='" + this.a + "', degradeType=" + this.b + ", serverIp='" + this.c + "', path='" + this.d + "', hostname='" + this.e + "', totalTime=" + this.f + ", DNSTime=" + this.g + ", connectionTime=" + this.h + ", writeTime=" + this.i + ", readTime=" + this.j + ", serverTime='" + this.k + "', datasize='" + this.l + "', errorcode=" + this.m + ", errorcodeSub=" + this.n + '}';
        }
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class a implements Cloneable, Comparable {
        public int a;
        public String b;
        public String c;
        public String d;
        public String e;
        public int f;
        public int g;
        public int h;
        public long i;
        public volatile AtomicInteger j = new AtomicInteger(1);

        public a(c cVar) {
            this.b = cVar.c;
            this.c = cVar.e;
            this.e = cVar.d;
            this.f = cVar.m;
            this.g = cVar.n;
            this.h = cVar.b.a();
            this.d = cVar.a;
            this.i = cVar.f;
            if (this.f == 10) {
                this.a = 0;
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
            return this.a - ((a) obj).a;
        }

        public final String b() {
            String str;
            String str2;
            String str3;
            String str4;
            try {
                String str5 = this.f + "#";
                if (!TextUtils.isEmpty(this.e)) {
                    str = str5 + this.e + "#";
                } else {
                    str = str5 + "-#";
                }
                String str6 = (str + this.h + "#") + this.j + "#";
                if (!TextUtils.isEmpty(this.b)) {
                    str2 = str6 + this.b + "#";
                } else {
                    str2 = str6 + "-#";
                }
                if (this.f == 1) {
                    str3 = str2 + this.d + "#";
                } else {
                    str3 = str2 + "-#";
                }
                if (this.f == 1) {
                    str4 = str3 + this.i + "#";
                } else {
                    str4 = str3 + "-#";
                }
                String str7 = (str4 + this.c + "#") + this.g;
                String strB = fn.b(hs.a(str7.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                StringBuilder sb = new StringBuilder("上报异常数据");
                sb.append(str7);
                sb.append("加密后：");
                sb.append(strB);
                ia.b();
                return strB;
            } catch (Exception unused) {
                return null;
            }
        }
    }

    private static String a(String str, String str2) {
        return String.format("platform=Android&sdkversion=%s&product=%s&manufacture=%s&abitype=%s", str, str2, Build.MANUFACTURER, fk.c != null ? fv.a(fk.c) : "");
    }
}
