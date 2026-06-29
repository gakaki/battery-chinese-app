package com.amap.api.col.s;

import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import com.amap.api.col.s.bx;
import com.amap.api.col.s.dt;
import com.amap.api.col.s.dz;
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
public final class dw {
    private static SoftReference<SSLContext> k;
    private static SoftReference<dx> t;
    private boolean a;
    private SSLContext b;
    private Proxy c;
    private String g;
    private dt.a h;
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

    public static void a() {
    }

    private void c(dz dzVar) throws bv {
        this.i = new d((byte) 0);
        this.p = dzVar.x();
        this.c = dzVar.n();
        this.h = dzVar.s();
        this.l = dzVar.p();
        this.j = dzVar.y();
        this.a = cc.a().b(dzVar.r());
        String strL = dzVar.t().b() ? dzVar.l() : dzVar.k();
        this.m = strL;
        this.m = dv.a(strL, this.j);
        this.n = dzVar.i();
        if ("loc".equals(this.j)) {
            String strK = dzVar.k();
            String strL2 = dzVar.l();
            if (!TextUtils.isEmpty(strK)) {
                try {
                    this.r = new URL(strK).getHost();
                } catch (Exception unused) {
                }
            }
            if (TextUtils.isEmpty(strL2)) {
                return;
            }
            try {
                if (!TextUtils.isEmpty(this.n)) {
                    this.q = this.n;
                } else {
                    this.q = new URL(strL2).getHost();
                }
            } catch (Exception unused2) {
            }
        }
    }

    dw() {
        bx.d();
        try {
            this.g = UUID.randomUUID().toString().replaceAll(Constants.ACCEPT_TIME_SEPARATOR_SERVER, "").toLowerCase();
        } catch (Throwable th) {
            dc.a(th, "ht", "ic");
        }
    }

    private static String a(String str, Map<String, String> map) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        if (dt.e != null) {
            if (map != null) {
                map.putAll(dt.e);
            } else {
                map = dt.e;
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

    final ea a(dz dzVar) throws bv {
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                try {
                    try {
                        try {
                            try {
                                try {
                                    try {
                                        try {
                                            c(dzVar);
                                            String strA = a(this.m, dzVar.f());
                                            this.m = strA;
                                            ea eaVarB = dv.b(strA, this.j);
                                            if (eaVarB == null) {
                                                b bVarA = a(dzVar, false);
                                                httpURLConnection = bVarA.a;
                                                this.u.b = SystemClock.elapsedRealtime();
                                                httpURLConnection.connect();
                                                this.u.a();
                                                ea eaVarA = a(bVarA);
                                                this.u.a(eaVarA);
                                                if (httpURLConnection != null) {
                                                    try {
                                                        httpURLConnection.disconnect();
                                                    } catch (Throwable th) {
                                                        dc.a(th, "ht", "mgr");
                                                    }
                                                }
                                                this.u.d();
                                                return eaVarA;
                                            }
                                            this.u.d();
                                            return eaVarB;
                                        } catch (SocketException e2) {
                                            this.u.b(a(e2));
                                            this.u.a(6);
                                            throw new bv(AMapException.ERROR_SOCKET);
                                        }
                                    } catch (MalformedURLException unused) {
                                        this.u.a(8);
                                        throw new bv("url异常 - MalformedURLException");
                                    }
                                } catch (IOException unused2) {
                                    this.u.a(7);
                                    throw new bv("IO 操作异常 - IOException");
                                }
                            } catch (Throwable th2) {
                                th2.printStackTrace();
                                this.u.a(9);
                                throw new bv(AMapException.ERROR_UNKNOWN);
                            }
                        } catch (bv e3) {
                            if (!e3.i() && e3.g() != 10) {
                                this.u.a(e3.f());
                            }
                            throw e3;
                        }
                    } catch (UnknownHostException unused3) {
                        this.u.a(9);
                        throw new bv("未知主机 - UnKnowHostException");
                    } catch (ConnectTimeoutException e4) {
                        e4.printStackTrace();
                        this.u.b(a(e4));
                        this.u.a(2);
                        throw new bv("IO 操作异常 - IOException");
                    }
                } catch (ConnectException e5) {
                    this.u.b(a(e5));
                    this.u.a(6);
                    throw new bv(AMapException.ERROR_CONNECTION);
                } catch (SocketTimeoutException e6) {
                    this.u.b(a(e6));
                    this.u.a(2);
                    throw new bv("socket 连接超时 - SocketTimeoutException");
                }
            } catch (InterruptedIOException unused4) {
                this.u.b(7101);
                this.u.a(7);
                throw new bv(AMapException.ERROR_UNKNOWN);
            } catch (SSLException e7) {
                e7.printStackTrace();
                this.u.b(a(e7));
                this.u.a(4);
                throw new bv("IO 操作异常 - IOException");
            }
        } catch (Throwable th3) {
            if (httpURLConnection != null) {
                try {
                    httpURLConnection.disconnect();
                } catch (Throwable th4) {
                    dc.a(th4, "ht", "mgr");
                }
            }
            this.u.d();
            throw th3;
        }
    }

    final ea b(dz dzVar) throws bv {
        DataOutputStream dataOutputStream;
        Throwable th;
        OutputStream outputStream;
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                c(dzVar);
                ea eaVarB = dv.b(this.m, this.j);
                if (eaVarB == null) {
                    b bVarA = a(dzVar, true);
                    HttpURLConnection httpURLConnection2 = bVarA.a;
                    try {
                        this.u.b = SystemClock.elapsedRealtime();
                        httpURLConnection2.connect();
                        this.u.a();
                        byte[] bArrH = dzVar.h();
                        if (bArrH == null || bArrH.length == 0) {
                            Map<String, String> mapF = dzVar.f();
                            if (dt.e != null) {
                                if (mapF != null) {
                                    mapF.putAll(dt.e);
                                } else {
                                    mapF = dt.e;
                                }
                            }
                            String strA = a(mapF);
                            if (!TextUtils.isEmpty(strA)) {
                                bArrH = ci.a(strA);
                            }
                        }
                        if (bArrH != null && bArrH.length > 0) {
                            try {
                                this.u.b = SystemClock.elapsedRealtime();
                                outputStream = httpURLConnection2.getOutputStream();
                                try {
                                    dataOutputStream = new DataOutputStream(outputStream);
                                    try {
                                        dataOutputStream.write(bArrH);
                                        dataOutputStream.close();
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.u.b();
                                    } catch (Throwable th2) {
                                        th = th2;
                                        if (dataOutputStream != null) {
                                            dataOutputStream.close();
                                        }
                                        if (outputStream != null) {
                                            outputStream.close();
                                        }
                                        this.u.b();
                                        throw th;
                                    }
                                } catch (Throwable th3) {
                                    dataOutputStream = null;
                                    th = th3;
                                }
                            } catch (Throwable th4) {
                                dataOutputStream = null;
                                th = th4;
                                outputStream = null;
                            }
                        }
                        ea eaVarA = a(bVarA);
                        this.u.a(eaVarA);
                        if (httpURLConnection2 != null) {
                            try {
                                httpURLConnection2.disconnect();
                            } catch (Throwable th5) {
                                dc.a(th5, "ht", "mPt");
                            }
                        }
                        this.u.d();
                        return eaVarA;
                    } catch (bv e2) {
                        e = e2;
                    } catch (ConnectException e3) {
                        e = e3;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(6);
                        throw new bv(AMapException.ERROR_CONNECTION);
                    } catch (SocketTimeoutException e4) {
                        e = e4;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(2);
                        throw new bv("socket 连接超时 - SocketTimeoutException");
                    } catch (UnknownHostException e5) {
                        e = e5;
                        e.printStackTrace();
                        this.u.a(5);
                        throw new bv("未知主机 - UnKnowHostException");
                    } catch (ConnectTimeoutException e6) {
                        e = e6;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(2);
                        throw new bv("IO 操作异常 - IOException");
                    } catch (InterruptedIOException unused) {
                        this.u.b(7101);
                        this.u.a(7);
                        throw new bv(AMapException.ERROR_UNKNOWN);
                    } catch (MalformedURLException e7) {
                        e = e7;
                        e.printStackTrace();
                        this.u.a(8);
                        throw new bv("url异常 - MalformedURLException");
                    } catch (SocketException e8) {
                        e = e8;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(6);
                        throw new bv(AMapException.ERROR_SOCKET);
                    } catch (SSLException e9) {
                        e = e9;
                        e.printStackTrace();
                        this.u.b(a(e));
                        this.u.a(4);
                        throw new bv("IO 操作异常 - IOException");
                    } catch (IOException e10) {
                        e = e10;
                        e.printStackTrace();
                        this.u.a(7);
                        throw new bv("IO 操作异常 - IOException");
                    } catch (Throwable th6) {
                        th = th6;
                        dc.a(th, "ht", "mPt");
                        this.u.a(9);
                        throw new bv(AMapException.ERROR_UNKNOWN);
                    }
                } else {
                    this.u.d();
                    return eaVarB;
                }
            } catch (Throwable th7) {
                if (0 != 0) {
                    try {
                        httpURLConnection.disconnect();
                    } catch (Throwable th8) {
                        dc.a(th8, "ht", "mPt");
                    }
                }
                this.u.d();
                throw th7;
            }
        } catch (bv e11) {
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
        } catch (Throwable th9) {
            th = th9;
        }
        if (!e.i() && e.g() != 10) {
            this.u.a(e.g());
        }
        dc.a(e, "ht", "mPt");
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

    private dx b() {
        try {
            if (t == null || t.get() == null) {
                t = new SoftReference<>(new dx(bx.c, this.b));
            }
            dx dxVar = k != null ? t.get() : null;
            return dxVar == null ? new dx(bx.c, this.b) : dxVar;
        } catch (Throwable th) {
            df.c(th, "ht", "gsf");
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:127:0x026f  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x029d  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x02ac  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0200 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:144:0x00d1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x005f  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00ce  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x0148 A[Catch: all -> 0x01b6, TryCatch #2 {all -> 0x01b6, blocks: (B:45:0x00d1, B:48:0x00e9, B:50:0x00ec, B:52:0x00f0, B:54:0x00f6, B:58:0x00ff, B:61:0x010b, B:63:0x010e, B:65:0x0114, B:75:0x0142, B:77:0x0148, B:79:0x0152, B:81:0x0163, B:83:0x018b, B:85:0x01ac, B:86:0x01af, B:66:0x012a, B:68:0x012e, B:70:0x0131, B:72:0x0137, B:73:0x013e), top: B:144:0x00d1 }] */
    /* JADX WARN: Removed duplicated region for block: B:91:0x01bb  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x01ec  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x01ef  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.amap.api.col.s.dw.b a(com.amap.api.col.s.dz r15, boolean r16) throws com.amap.api.col.s.bv, java.io.IOException {
        /*
            Method dump skipped, instruction units count: 698
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.s.dw.a(com.amap.api.col.s.dz, boolean):com.amap.api.col.s.dw$b");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:104:0x016d A[Catch: all -> 0x01ba, IOException -> 0x01bf, SocketTimeoutException -> 0x01ed, ConnectTimeoutException -> 0x01f2, TRY_ENTER, TryCatch #18 {SocketTimeoutException -> 0x01ed, ConnectTimeoutException -> 0x01f2, IOException -> 0x01bf, all -> 0x01ba, blocks: (B:3:0x0007, B:5:0x0019, B:7:0x0023, B:9:0x0029, B:10:0x0030, B:44:0x00a4, B:104:0x016d, B:105:0x01b9), top: B:158:0x0007 }] */
    /* JADX WARN: Removed duplicated region for block: B:159:0x01fb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:161:0x0205 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:163:0x020f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:168:0x0219 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:181:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x009f A[PHI: r2
      0x009f: PHI (r2v11 java.lang.String) = (r2v0 java.lang.String), (r2v19 java.lang.String), (r2v19 java.lang.String) binds: [B:4:0x0017, B:150:0x009f, B:12:0x0040] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00a4 A[Catch: all -> 0x01ba, IOException -> 0x01bf, SocketTimeoutException -> 0x01ed, ConnectTimeoutException -> 0x01f2, TRY_ENTER, TRY_LEAVE, TryCatch #18 {SocketTimeoutException -> 0x01ed, ConnectTimeoutException -> 0x01f2, IOException -> 0x01bf, all -> 0x01ba, blocks: (B:3:0x0007, B:5:0x0019, B:7:0x0023, B:9:0x0029, B:10:0x0030, B:44:0x00a4, B:104:0x016d, B:105:0x01b9), top: B:158:0x0007 }] */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v18 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.amap.api.col.s.ea a(com.amap.api.col.s.dw.b r15) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 546
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.s.dw.a(com.amap.api.col.s.dw$b):com.amap.api.col.s.ea");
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
            long r7 = com.amap.api.col.s.bx.a(r7)     // Catch: java.lang.Throwable -> L62
            java.lang.String r0 = r6.j     // Catch: java.lang.Throwable -> L62
            boolean r7 = com.amap.api.col.s.bx.a(r0, r7)     // Catch: java.lang.Throwable -> L62
            r2 = r7
            goto L63
        L62:
            r2 = 0
        L63:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: com.amap.api.col.s.dw.a(java.util.Map, boolean):boolean");
    }

    private void a(Map<String, String> map, HttpURLConnection httpURLConnection) {
        c cVarF;
        if (map != null) {
            try {
                for (String str : map.keySet()) {
                    httpURLConnection.addRequestProperty(str, map.get(str));
                }
            } catch (Throwable th) {
                dc.a(th, "ht", "adh");
                return;
            }
        }
        if (dt.d != null) {
            for (String str2 : dt.d.keySet()) {
                httpURLConnection.addRequestProperty(str2, dt.d.get(str2));
            }
        }
        String strB = "";
        if (!this.m.contains("/v3/iasdkauth") && !TextUtils.isEmpty(this.j) && bx.d(this.j)) {
            this.o = true;
            bx.g gVarF = bx.f(this.j);
            httpURLConnection.addRequestProperty("lct", String.valueOf(gVarF.a));
            httpURLConnection.addRequestProperty("lct-info", gVarF.b);
            httpURLConnection.addRequestProperty("aks", bx.c(bx.a(this.j)));
            httpURLConnection.addRequestProperty("lct-args", a(bx.b(this.j) != null ? bx.b(this.j).c() : "", this.j));
        }
        httpURLConnection.addRequestProperty("csid", this.g);
        if (a(this.u.c.e)) {
            f fVar = this.u;
            if (!TextUtils.isEmpty(fVar.c.c)) {
                strB = cb.b(dp.a(fVar.c.c.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                StringBuilder sb = new StringBuilder("上报本次请求serverIp:");
                sb.append(fVar.c.c);
                sb.append("加密后：");
                sb.append(strB);
            }
            if (!TextUtils.isEmpty(strB)) {
                httpURLConnection.addRequestProperty("sip", strB);
            }
            if (bx.j && (cVarF = bx.f()) != null) {
                httpURLConnection.addRequestProperty("nls", cVarF.b());
                this.u.e = cVarF;
            }
            a aVarE = bx.e();
            if (aVarE != null) {
                httpURLConnection.addRequestProperty("nlf", aVarE.b());
                this.u.d = aVarE;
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

        public final void a(dz dzVar, URL url) {
            this.g = url;
            this.c.d = url.getPath();
            this.c.e = url.getHost();
            if (!TextUtils.isEmpty(dw.this.n) && dzVar.t().b()) {
                c cVar = this.c;
                cVar.c = cVar.e.replace("[", "").replace("]", "");
                this.c.e = dw.this.n;
            }
            if (dzVar.t().b()) {
                dzVar.d(this.c.e);
            }
            if (dzVar.t().d()) {
                this.f = dzVar.w();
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

        public final void a(ea eaVar) {
            c cVarClone;
            try {
                this.c.f = SystemClock.elapsedRealtime() - this.a;
                if (eaVar != null) {
                    eaVar.f = this.c.b.c();
                }
                if (this.c.b.b() && this.c.f > com.heytap.mcssdk.constant.a.q) {
                    bx.a(false, this.c.e);
                }
                if (this.c.b.d()) {
                    bx.a(false, this.f);
                }
                boolean zA = dw.this.a(this.c.e);
                if (zA) {
                    bx.c(this.c);
                    bx.a(true, this.d);
                    if (this.c.f > bx.e && (cVarClone = this.c.clone()) != null) {
                        cVarClone.m = 1;
                        bx.b(cVarClone);
                        new StringBuilder("!!!finish&error-").append(cVarClone.toString());
                        dw.a();
                    }
                }
                bx.a(this.g.toString(), this.c.b.c(), false, zA);
                new StringBuilder("!!!finish-").append(this.c.toString());
                dw.a();
            } catch (Throwable unused) {
            }
        }

        public final void a(int i) {
            "----errorcode-----".concat(String.valueOf(i));
            dw.a();
            try {
                this.c.f = SystemClock.elapsedRealtime() - this.a;
                this.c.m = i;
                if (this.c.b.e()) {
                    bx.a(false, this.c.e);
                }
                boolean zA = dw.this.a(this.c.e);
                if (zA) {
                    if (dw.this.p && !TextUtils.isEmpty(dw.this.n) && this.c.b.b()) {
                        bx.c();
                    }
                    if (this.c.b.c()) {
                        bx.a(this.c.b.c(), this.c.e);
                    }
                    bx.c(this.e);
                    bx.a(false, this.d);
                    bx.b(this.c);
                }
                bx.a(this.g.toString(), this.c.b.c(), true, zA);
                new StringBuilder("!!!error-").append(this.c.toString());
                dw.a();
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
            if (this.c.f > bx.e) {
                cVarClone.m = 1;
            }
            bx.a(cVarClone);
        }
    }

    /* JADX INFO: compiled from: HttpUrlUtil.java */
    public static class c implements Cloneable {
        public String a = "";
        public dz.b b = dz.b.FIRST_NONDEGRADE;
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
            String strB = cb.b(dp.a(str3.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
            StringBuilder sb = new StringBuilder("上报耗时数据");
            sb.append(str3);
            sb.append("加密后：");
            sb.append(strB);
            dw.a();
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
                String strB = cb.b(dp.a(str7.getBytes(), "YXBtX25ldHdvcmtf".getBytes()));
                StringBuilder sb = new StringBuilder("上报异常数据");
                sb.append(str7);
                sb.append("加密后：");
                sb.append(strB);
                dw.a();
                return strB;
            } catch (Exception unused) {
                return null;
            }
        }
    }

    private static String a(String str, String str2) {
        return String.format("platform=Android&sdkversion=%s&product=%s&manufacture=%s&abitype=%s", str, str2, Build.MANUFACTURER, bx.c != null ? ci.a(bx.c) : "");
    }
}
