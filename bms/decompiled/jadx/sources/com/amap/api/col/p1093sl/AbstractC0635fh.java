package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.C0670gp;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import com.taobao.weex.p023el.parse.Operators;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fh */
/* JADX INFO: compiled from: BasicHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0635fh<T, V> extends AbstractC0723io {

    /* JADX INFO: renamed from: b */
    protected T f1027b;

    /* JADX INFO: renamed from: e */
    protected Context f1030e;

    /* JADX INFO: renamed from: a */
    protected boolean f1026a = true;

    /* JADX INFO: renamed from: c */
    protected int f1028c = 1;

    /* JADX INFO: renamed from: d */
    protected String f1029d = "";

    /* JADX INFO: renamed from: g */
    private int f1032g = 1;

    /* JADX INFO: renamed from: f */
    protected String f1031f = "";

    /* JADX INFO: renamed from: f */
    private String m1868f() {
        return this.f1031f;
    }

    /* JADX INFO: renamed from: a */
    protected abstract V mo1841a(String str) throws AMapException;

    /* JADX INFO: renamed from: c */
    protected abstract String mo1842c();

    /* JADX INFO: renamed from: e */
    protected C0670gp.b mo1873e() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        return null;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public String getSDKName() {
        return "sea";
    }

    public AbstractC0635fh(Context context, T t) {
        m1865a(context, t);
    }

    /* JADX INFO: renamed from: a */
    private void m1865a(Context context, T t) {
        this.f1030e = context;
        this.f1027b = t;
        this.f1028c = 1;
        setSoTimeout(ServiceSettings.getInstance().getSoTimeOut());
        setConnectionTimeout(ServiceSettings.getInstance().getConnectionTimeOut());
    }

    /* JADX INFO: renamed from: g */
    private String m1869g() {
        String ipv6url = getIPV6URL();
        if (ipv6url == null) {
            return null;
        }
        try {
            int iIndexOf = ipv6url.indexOf(".com/");
            int iIndexOf2 = ipv6url.indexOf(Operators.CONDITION_IF_STRING);
            if (iIndexOf2 == -1) {
                return ipv6url.substring(iIndexOf + 5);
            }
            return ipv6url.substring(iIndexOf + 5, iIndexOf2);
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    protected V mo1871a(byte[] bArr) throws AMapException {
        String str;
        try {
            str = new String(bArr, "utf-8");
        } catch (Exception e) {
            C0644fq.m1911a(e, "ProtocalHandler", "loadData");
            str = null;
        }
        if (str == null || str.equals("")) {
            return null;
        }
        C0644fq.m1914b(str);
        return mo1841a(str);
    }

    /* JADX INFO: renamed from: d */
    public final V m1872d() throws AMapException {
        if (this.f1027b == null) {
            return null;
        }
        try {
            return m1870h();
        } catch (AMapException e) {
            C0680gz.m2186a(m1869g(), m1868f(), e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: h */
    private V m1870h() throws AMapException {
        V v;
        C0670gp c0670gpM2114a;
        C0670gp.c cVarM2115a;
        try {
            C0670gp.b bVarMo1873e = mo1873e();
            boolean zM2121b = C0670gp.m2114a().m2121b(bVarMo1873e);
            boolean z = false;
            int i = 0;
            V vM1867b = null;
            boolean z2 = false;
            while (i < this.f1028c) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                try {
                    try {
                        try {
                            int protocol = ServiceSettings.getInstance().getProtocol();
                            C0722in.m2574a().m2579a(this.f1030e);
                            C0791lb c0791lbM3166c = C0791lb.m3166c();
                            if (zM2121b && (cVarM2115a = C0670gp.m2114a().m2115a(bVarMo1873e)) != null && cVarM2115a.f1141a != null) {
                                vM1867b = (V) cVarM2115a.f1141a;
                                try {
                                    C0680gz.m2185a(this.f1030e, bVarMo1873e.f1139a, cVarM2115a.f1142b);
                                    z2 = true;
                                } catch (C0715ig e) {
                                    e = e;
                                    z2 = true;
                                    C0680gz.m2184a(this.f1030e, m1869g(), System.currentTimeMillis() - jCurrentTimeMillis, z);
                                    i++;
                                    if (i >= this.f1028c) {
                                        if (!com.amap.api.maps.AMapException.ERROR_CONNECTION.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_SOCKET.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_UNKNOWN.equals(e.m2392a()) && !com.amap.api.maps.AMapException.ERROR_UNKNOW_SERVICE.equals(e.getMessage())) {
                                            throw new AMapException(e.m2392a(), 1, e.m2397c());
                                        }
                                        throw new AMapException(AMapException.AMAP_CLIENT_NETWORK_EXCEPTION, 1, e.m2397c());
                                    }
                                    try {
                                        Thread.sleep(this.f1032g * 1000);
                                        if (zM2121b && !z2) {
                                            C0670gp.m2114a().m2118a(bVarMo1873e, vM1867b);
                                        }
                                    } catch (InterruptedException unused) {
                                        if (!com.amap.api.maps.AMapException.ERROR_CONNECTION.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_SOCKET.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_UNKNOW_SERVICE.equals(e.getMessage())) {
                                            throw new AMapException(e.m2392a(), 1, e.m2397c());
                                        }
                                        throw new AMapException(AMapException.AMAP_CLIENT_NETWORK_EXCEPTION, 1, e.m2397c());
                                    }
                                } catch (AMapException e2) {
                                    e = e2;
                                    z2 = true;
                                    C0680gz.m2184a(this.f1030e, m1869g(), System.currentTimeMillis() - jCurrentTimeMillis, z);
                                    i++;
                                    if (i >= this.f1028c) {
                                        throw e;
                                    }
                                    if (zM2121b && !z2) {
                                        c0670gpM2114a = C0670gp.m2114a();
                                        c0670gpM2114a.m2118a(bVarMo1873e, vM1867b);
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    v = vM1867b;
                                    z2 = true;
                                    if (zM2121b) {
                                        C0670gp.m2114a().m2118a(bVarMo1873e, v);
                                    }
                                    throw th;
                                }
                            }
                            if (vM1867b == null) {
                                byte[] bArrM1866a = m1866a(protocol, c0791lbM3166c, this);
                                long jCurrentTimeMillis2 = System.currentTimeMillis();
                                vM1867b = m1867b(bArrM1866a);
                                C0680gz.m2184a(this.f1030e, m1869g(), jCurrentTimeMillis2 - jCurrentTimeMillis, true);
                            }
                            i = this.f1028c;
                        } catch (Throwable th2) {
                            th = th2;
                            v = null;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        v = vM1867b;
                        if (zM2121b && !z2) {
                            C0670gp.m2114a().m2118a(bVarMo1873e, v);
                        }
                        throw th;
                    }
                } catch (C0715ig e3) {
                    e = e3;
                } catch (AMapException e4) {
                    e = e4;
                }
                if (!zM2121b || z2) {
                    z = false;
                } else {
                    c0670gpM2114a = C0670gp.m2114a();
                    c0670gpM2114a.m2118a(bVarMo1873e, vM1867b);
                }
            }
            return vM1867b;
        } catch (AMapException e5) {
            throw e5;
        } catch (Throwable th4) {
            th4.printStackTrace();
            throw new AMapException(AMapException.AMAP_CLIENT_UNKNOWN_ERROR);
        }
    }

    /* JADX INFO: renamed from: a */
    private byte[] m1866a(int i, C0791lb c0791lb, AbstractC0723io abstractC0723io) throws C0715ig {
        C0793ld c0793ldM3168e;
        setHttpProtocol(i == 1 ? AbstractC0792lc.c.HTTP : AbstractC0792lc.c.HTTPS);
        if (this.f1026a) {
            c0793ldM3168e = C0791lb.m3057a(abstractC0723io);
        } else {
            c0793ldM3168e = C0791lb.m3168e(abstractC0723io);
        }
        if (c0793ldM3168e == null) {
            return null;
        }
        byte[] bArr = c0793ldM3168e.f2185a;
        this.f1031f = c0793ldM3168e.f2188d;
        return bArr;
    }

    /* JADX INFO: renamed from: b */
    private V m1867b(byte[] bArr) throws AMapException {
        return mo1871a(bArr);
    }
}
