package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.col.s.am;
import com.amap.api.col.s.dz;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.ServiceSettings;
import java.util.Map;

/* JADX INFO: compiled from: BasicHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class e<T, V> extends cd {
    protected T b;
    protected Context e;
    protected boolean a = true;
    protected int c = 1;
    protected String d = "";
    private int g = 1;
    protected String f = "";

    protected abstract V a(String str) throws AMapException;

    protected abstract String a_();

    @Override // com.amap.api.col.s.dz
    public final String d() {
        return "sea";
    }

    protected am.b e() {
        return null;
    }

    @Override // com.amap.api.col.s.dz
    public Map<String, String> f() {
        return null;
    }

    @Override // com.amap.api.col.s.dz
    public Map<String, String> g() {
        return null;
    }

    public e(Context context, T t) {
        a(context, t);
    }

    private void a(Context context, T t) {
        this.e = context;
        this.b = t;
        this.c = 1;
        b(ServiceSettings.getInstance().getSoTimeOut());
        a(ServiceSettings.getInstance().getConnectionTimeOut());
    }

    private String j() {
        return this.f;
    }

    private String z() {
        String strA = a();
        if (strA == null) {
            return null;
        }
        try {
            int iIndexOf = strA.indexOf(".com/");
            int iIndexOf2 = strA.indexOf("?");
            if (iIndexOf2 == -1) {
                return strA.substring(iIndexOf + 5);
            }
            return strA.substring(iIndexOf + 5, iIndexOf2);
        } catch (Throwable unused) {
            return null;
        }
    }

    protected V a(byte[] bArr) throws AMapException {
        String str;
        try {
            str = new String(bArr, "utf-8");
        } catch (Exception e) {
            n.a(e, "ProtocalHandler", "loadData");
            str = null;
        }
        if (str == null || str.equals("")) {
            return null;
        }
        n.b(str);
        return a(str);
    }

    public final V c() throws AMapException {
        if (this.b == null) {
            return null;
        }
        try {
            return A();
        } catch (AMapException e) {
            aw.a(z(), j(), e);
            throw e;
        }
    }

    private V A() throws AMapException {
        V v;
        am amVarA;
        am.c cVarA;
        try {
            am.b bVarE = e();
            boolean zB = am.a().b(bVarE);
            boolean z = false;
            int i = 0;
            V vB = null;
            boolean z2 = false;
            while (i < this.c) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                try {
                    try {
                        try {
                            int protocol = ServiceSettings.getInstance().getProtocol();
                            cc.a().a(this.e);
                            dy dyVarB = dy.b();
                            if (zB && (cVarA = am.a().a(bVarE)) != null && cVarA.a != null) {
                                vB = (V) cVarA.a;
                                try {
                                    aw.a(this.e, bVarE.a, cVarA.b);
                                    z2 = true;
                                } catch (bv e) {
                                    e = e;
                                    z2 = true;
                                    aw.a(this.e, z(), System.currentTimeMillis() - jCurrentTimeMillis, z);
                                    i++;
                                    if (i >= this.c) {
                                        if (!com.amap.api.maps.AMapException.ERROR_CONNECTION.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_SOCKET.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_UNKNOWN.equals(e.a()) && !com.amap.api.maps.AMapException.ERROR_UNKNOW_SERVICE.equals(e.getMessage())) {
                                            throw new AMapException(e.a(), 1, e.c());
                                        }
                                        throw new AMapException(AMapException.AMAP_CLIENT_NETWORK_EXCEPTION, 1, e.c());
                                    }
                                    try {
                                        Thread.sleep(this.g * 1000);
                                        if (zB && !z2) {
                                            am.a().a(bVarE, vB);
                                        }
                                    } catch (InterruptedException unused) {
                                        if (!com.amap.api.maps.AMapException.ERROR_CONNECTION.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_SOCKET.equals(e.getMessage()) && !com.amap.api.maps.AMapException.ERROR_UNKNOW_SERVICE.equals(e.getMessage())) {
                                            throw new AMapException(e.a(), 1, e.c());
                                        }
                                        throw new AMapException(AMapException.AMAP_CLIENT_NETWORK_EXCEPTION, 1, e.c());
                                    }
                                } catch (AMapException e2) {
                                    e = e2;
                                    z2 = true;
                                    aw.a(this.e, z(), System.currentTimeMillis() - jCurrentTimeMillis, z);
                                    i++;
                                    if (i >= this.c) {
                                        throw e;
                                    }
                                    if (zB && !z2) {
                                        amVarA = am.a();
                                        amVarA.a(bVarE, vB);
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    v = vB;
                                    z2 = true;
                                    if (zB) {
                                        am.a().a(bVarE, v);
                                    }
                                    throw th;
                                }
                            }
                            if (vB == null) {
                                byte[] bArrA = a(protocol, dyVarB, this);
                                long jCurrentTimeMillis2 = System.currentTimeMillis();
                                vB = b(bArrA);
                                aw.a(this.e, z(), jCurrentTimeMillis2 - jCurrentTimeMillis, true);
                            }
                            i = this.c;
                        } catch (Throwable th2) {
                            th = th2;
                            v = null;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        v = vB;
                        if (zB && !z2) {
                            am.a().a(bVarE, v);
                        }
                        throw th;
                    }
                } catch (bv e3) {
                    e = e3;
                } catch (AMapException e4) {
                    e = e4;
                }
                if (!zB || z2) {
                    z = false;
                } else {
                    amVarA = am.a();
                    amVarA.a(bVarE, vB);
                }
            }
            return vB;
        } catch (AMapException e5) {
            throw e5;
        } catch (Throwable th4) {
            th4.printStackTrace();
            throw new AMapException(AMapException.AMAP_CLIENT_UNKNOWN_ERROR);
        }
    }

    private byte[] a(int i, dy dyVar, cd cdVar) throws bv {
        ea eaVarE;
        a(i == 1 ? dz.c.HTTP : dz.c.HTTPS);
        if (this.a) {
            eaVarE = dy.a(cdVar);
        } else {
            eaVarE = dy.e(cdVar);
        }
        if (eaVarE == null) {
            return null;
        }
        byte[] bArr = eaVarE.a;
        this.f = eaVarE.d;
        return bArr;
    }

    private V b(byte[] bArr) throws AMapException {
        return a(bArr);
    }
}
