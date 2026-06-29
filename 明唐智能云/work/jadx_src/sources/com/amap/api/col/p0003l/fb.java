package com.amap.api.col.p0003l;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.amap.api.maps.AMapException;
import java.util.Hashtable;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: compiled from: AbstractBasicHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class fb<T, V> extends db {
    protected T a;
    protected Context c;
    protected String d;
    protected int b = 1;
    protected boolean e = false;

    protected V a(ie ieVar) throws fa {
        return null;
    }

    protected abstract V a(String str) throws fa;

    protected abstract String c();

    public fb(Context context, T t) {
        a(context, t);
    }

    private void a(Context context, T t) {
        this.c = context;
        this.a = t;
        this.b = 1;
        setSoTimeout(30000);
        setConnectionTimeout(30000);
    }

    protected V a(byte[] bArr) throws fa {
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
        fd.a(str);
        return a(str);
    }

    public final V d() throws fa {
        if (this.a == null) {
            return null;
        }
        try {
            return e();
        } catch (fa e) {
            dx.a(e);
            throw e;
        }
    }

    private V e() throws fa {
        V vB = null;
        int i = 0;
        while (i < this.b) {
            try {
                setProxy(ft.a(this.c));
                if (this.e) {
                    vB = b(makeHttpRequestNeedHeader());
                } else {
                    vB = b(makeHttpRequest());
                }
                i = this.b;
            } catch (fa e) {
                i++;
                if (i >= this.b) {
                    throw new fa(e.a());
                }
            } catch (fi e2) {
                i++;
                if (i < this.b) {
                    try {
                        Thread.sleep(1000L);
                    } catch (InterruptedException unused) {
                        if (AMapException.ERROR_CONNECTION.equals(e2.getMessage()) || AMapException.ERROR_SOCKET.equals(e2.getMessage()) || AMapException.ERROR_UNKNOW_SERVICE.equals(e2.getMessage())) {
                            throw new fa(com.amap.api.services.core.AMapException.AMAP_CLIENT_NETWORK_EXCEPTION);
                        }
                        throw new fa(e2.a());
                    }
                } else {
                    if (AMapException.ERROR_CONNECTION.equals(e2.getMessage()) || AMapException.ERROR_SOCKET.equals(e2.getMessage()) || AMapException.ERROR_UNKNOWN.equals(e2.a()) || AMapException.ERROR_UNKNOW_SERVICE.equals(e2.getMessage())) {
                        throw new fa(com.amap.api.services.core.AMapException.AMAP_CLIENT_NETWORK_EXCEPTION);
                    }
                    throw new fa(e2.a());
                }
            }
        }
        return vB;
    }

    private V b(byte[] bArr) throws fa {
        return a(bArr);
    }

    private V b(ie ieVar) throws fa {
        return a(ieVar);
    }

    @Override // com.amap.api.col.p0003l.id
    public Map<String, String> getRequestHead() {
        fu fuVarA = dx.a();
        String strB = fuVarA != null ? fuVarA.b() : null;
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(HttpHeaders.USER_AGENT, w.c);
        hashtable.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", strB, "3dmap"));
        hashtable.put("X-INFO", fl.b(this.c));
        hashtable.put("key", fj.f(this.c));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }
}
