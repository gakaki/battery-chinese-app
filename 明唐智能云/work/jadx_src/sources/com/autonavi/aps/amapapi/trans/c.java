package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.amap.api.col.p0003l.fj;
import com.amap.api.col.p0003l.fl;
import com.amap.api.col.p0003l.fo;
import com.amap.api.col.p0003l.ft;
import com.amap.api.col.p0003l.fv;
import com.amap.api.col.p0003l.hw;
import com.amap.api.col.p0003l.id;
import com.amap.api.col.p0003l.ie;
import com.amap.api.maps.AMap;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DTileBuildType;
import com.autonavi.aps.amapapi.utils.i;
import com.umeng.analytics.pro.ak;
import com.xiaomi.mipush.sdk.Constants;
import java.util.HashMap;
import java.util.Locale;

/* JADX INFO: compiled from: LocNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {
    private static c b;
    hw a;
    private Context c;
    private int d = com.autonavi.aps.amapapi.utils.b.i;
    private boolean e = false;
    private int f = 0;

    private c(Context context) {
        this.a = null;
        this.c = null;
        try {
            fo.a().a(context);
        } catch (Throwable unused) {
        }
        this.c = context;
        this.a = hw.a();
    }

    public static c a(Context context) {
        if (b == null) {
            b = new c(context);
        }
        return b;
    }

    public final void a(long j, boolean z, int i) {
        try {
            this.e = z;
            this.d = Long.valueOf(j).intValue();
            this.f = i;
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "LocNetManager", "setOption");
        }
    }

    public final d a(Context context, byte[] bArr, String str, String str2, boolean z) {
        try {
            HashMap map = new HashMap(16);
            d dVar = new d(context, com.autonavi.aps.amapapi.utils.b.c());
            try {
                map.put("Content-Type", OSSConstants.DEFAULT_OBJECT_CONTENT_TYPE);
                map.put(HttpConstant.ACCEPT_ENCODING, "gzip");
                map.put("gzipped", "1");
                map.put("Connection", "Keep-Alive");
                map.put(HttpHeaders.USER_AGENT, "AMAP_Location_SDK_Android 6.3.0");
                map.put("KEY", fj.f(context));
                map.put("enginever", com.autonavi.aps.amapapi.utils.b.a);
                String strA = fl.a();
                String strA2 = fl.a(context, strA, "key=" + fj.f(context));
                map.put("ts", strA);
                map.put("scode", strA2);
                if (Double.valueOf(com.autonavi.aps.amapapi.utils.b.a).doubleValue() >= 5.3d) {
                    map.put("aps_s_src", "openapi");
                }
                map.put("encr", "1");
                dVar.b(map);
                String str3 = z ? "loc" : "locf";
                dVar.b(true);
                dVar.a(String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "6.3.0", str3, 3));
                dVar.a(z);
                dVar.b(str);
                dVar.c(str2);
                dVar.c(i.a(bArr));
                dVar.setProxy(ft.a(context));
                HashMap map2 = new HashMap(16);
                map2.put("output", "bin");
                map2.put(ak.bo, AMap3DTileBuildType.AIRPORT_TERMINAL);
                int i = this.f;
                if (i == 0) {
                    map2.remove(AMap.CUSTOM);
                } else if (i == 1) {
                    map2.put(AMap.CUSTOM, "language:cn");
                } else if (i == 2) {
                    map2.put(AMap.CUSTOM, "language:en");
                } else {
                    map2.remove(AMap.CUSTOM);
                }
                dVar.a(map2);
                dVar.setConnectionTimeout(this.d);
                dVar.setSoTimeout(this.d);
                if (!this.e) {
                    return dVar;
                }
                dVar.setHttpProtocol(id.c.HTTPS);
                return dVar;
            } catch (Throwable unused) {
                return dVar;
            }
        } catch (Throwable unused2) {
            return null;
        }
    }

    public final ie a(d dVar) throws Throwable {
        if (this.e) {
            dVar.setHttpProtocol(id.c.HTTPS);
        }
        return hw.a(dVar);
    }

    public final String a(Context context, double d, double d2) {
        try {
            HashMap map = new HashMap(16);
            d dVar = new d(context, com.autonavi.aps.amapapi.utils.b.c());
            map.clear();
            map.put("Content-Type", "application/x-www-form-urlencoded");
            map.put("Connection", "Keep-Alive");
            map.put(HttpHeaders.USER_AGENT, "AMAP_Location_SDK_Android 6.3.0");
            HashMap map2 = new HashMap(16);
            map2.put(AMap.CUSTOM, "26260A1F00020002");
            map2.put("key", fj.f(context));
            int i = this.f;
            if (i == 0) {
                map2.remove(ak.N);
            } else if (i == 1) {
                map2.put(ak.N, "zh-CN");
            } else if (i == 2) {
                map2.put(ak.N, "en");
            } else {
                map2.remove(ak.N);
            }
            map2.put("curLocationType", i.m(this.c) ? "coarseLoc" : "fineLoc");
            String strA = fl.a();
            String strA2 = fl.a(context, strA, fv.b(map2));
            map2.put("ts", strA);
            map2.put("scode", strA2);
            dVar.b(("output=json&radius=1000&extensions=all&location=" + d2 + Constants.ACCEPT_TIME_SEPARATOR_SP + d).getBytes("UTF-8"));
            dVar.b(false);
            dVar.a(true);
            dVar.a(String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "6.3.0", "loc", 3));
            dVar.a(map2);
            dVar.b(map);
            dVar.setProxy(ft.a(context));
            dVar.setConnectionTimeout(com.autonavi.aps.amapapi.utils.b.i);
            dVar.setSoTimeout(com.autonavi.aps.amapapi.utils.b.i);
            try {
                dVar.c("http://dualstack-arestapi.amap.com/v3/geocode/regeo");
                dVar.b("http://restsdk.amap.com/v3/geocode/regeo");
                if (this.e) {
                    dVar.setHttpProtocol(id.c.HTTPS);
                }
                return new String(hw.a(dVar).a, "utf-8");
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "LocNetManager", "post");
                return null;
            }
        } catch (Throwable unused) {
        }
    }
}
