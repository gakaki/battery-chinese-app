package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.maps.AMapException;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import java.util.Hashtable;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hz */
/* JADX INFO: compiled from: AbstractBasicHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0707hz<T, V> extends AbstractC0576dc {

    /* JADX INFO: renamed from: a */
    protected T f1387a;

    /* JADX INFO: renamed from: c */
    protected Context f1389c;

    /* JADX INFO: renamed from: d */
    protected String f1390d;

    /* JADX INFO: renamed from: b */
    protected int f1388b = 1;

    /* JADX INFO: renamed from: e */
    protected boolean f1391e = false;

    /* JADX INFO: renamed from: a */
    protected V mo1269a(C0793ld c0793ld) throws C0706hy {
        return null;
    }

    /* JADX INFO: renamed from: a */
    protected abstract V mo1270a(String str) throws C0706hy;

    /* JADX INFO: renamed from: c */
    protected abstract String mo1273c();

    public AbstractC0707hz(Context context, T t) {
        m2339a(context, t);
    }

    /* JADX INFO: renamed from: a */
    private void m2339a(Context context, T t) {
        this.f1389c = context;
        this.f1387a = t;
        this.f1388b = 1;
        setSoTimeout(HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT);
        setConnectionTimeout(HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT);
    }

    /* JADX INFO: renamed from: a */
    protected V mo1271a(byte[] bArr) throws C0706hy {
        String str;
        try {
            str = new String(bArr, "utf-8");
        } catch (Exception e) {
            e.printStackTrace();
            str = null;
        }
        if (str == null || "".equals(str)) {
            return null;
        }
        C0710ib.m2356a(str);
        return mo1270a(str);
    }

    /* JADX INFO: renamed from: d */
    public final V m2343d() throws C0706hy {
        if (this.f1387a == null) {
            return null;
        }
        try {
            return m2342e();
        } catch (C0706hy e) {
            C0598dy.m1540a(e);
            throw e;
        }
    }

    /* JADX INFO: renamed from: e */
    private V m2342e() throws C0706hy {
        V vM2341b = null;
        int i = 0;
        while (i < this.f1388b) {
            try {
                setProxy(C0727is.m2626a(this.f1389c));
                if (this.f1391e) {
                    vM2341b = m2340b(makeHttpRequestNeedHeader());
                } else {
                    vM2341b = m2341b(makeHttpRequest());
                }
                i = this.f1388b;
            } catch (C0706hy e) {
                i++;
                if (i >= this.f1388b) {
                    throw new C0706hy(e.m2338a());
                }
            } catch (C0715ig e2) {
                i++;
                if (i < this.f1388b) {
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException unused) {
                        if (AMapException.ERROR_CONNECTION.equals(e2.getMessage()) || AMapException.ERROR_SOCKET.equals(e2.getMessage()) || AMapException.ERROR_UNKNOW_SERVICE.equals(e2.getMessage())) {
                            throw new C0706hy(com.amap.api.services.core.AMapException.AMAP_CLIENT_NETWORK_EXCEPTION);
                        }
                        throw new C0706hy(e2.m2392a());
                    }
                } else {
                    if (AMapException.ERROR_CONNECTION.equals(e2.getMessage()) || AMapException.ERROR_SOCKET.equals(e2.getMessage()) || AMapException.ERROR_UNKNOWN.equals(e2.m2392a()) || AMapException.ERROR_UNKNOW_SERVICE.equals(e2.getMessage())) {
                        throw new C0706hy(com.amap.api.services.core.AMapException.AMAP_CLIENT_NETWORK_EXCEPTION);
                    }
                    throw new C0706hy(e2.m2392a());
                }
            }
        }
        return vM2341b;
    }

    /* JADX INFO: renamed from: b */
    private V m2341b(byte[] bArr) throws C0706hy {
        return mo1271a(bArr);
    }

    /* JADX INFO: renamed from: b */
    private V m2340b(C0793ld c0793ld) throws C0706hy {
        return mo1269a(c0793ld);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getRequestHead() {
        C0728it c0728itM1529a = C0598dy.m1529a();
        String strM2635b = c0728itM1529a != null ? c0728itM1529a.m2635b() : null;
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(IWebview.USER_AGENT, C0883x.f2756c);
        hashtable.put("Accept-Encoding", "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", strM2635b, "3dmap"));
        hashtable.put("X-INFO", C0719ik.m2489b(this.f1389c));
        hashtable.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(this.f1389c));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }
}
