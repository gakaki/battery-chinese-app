package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.col.p1093sl.C0719ik;
import com.amap.api.col.p1093sl.C0722in;
import com.amap.api.col.p1093sl.C0727is;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.col.p1093sl.C0784kv;
import com.amap.api.col.p1093sl.C0793ld;
import com.amap.api.maps.AMap;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DTileBuildType;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import java.util.HashMap;
import java.util.Locale;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.c */
/* JADX INFO: compiled from: LocNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1074c {

    /* JADX INFO: renamed from: b */
    private static C1074c f4258b;

    /* JADX INFO: renamed from: a */
    C0784kv f4259a;

    /* JADX INFO: renamed from: c */
    private Context f4260c;

    /* JADX INFO: renamed from: d */
    private int f4261d = C1079b.f4373i;

    /* JADX INFO: renamed from: e */
    private boolean f4262e = false;

    /* JADX INFO: renamed from: f */
    private int f4263f = 0;

    private C1074c(Context context) {
        this.f4259a = null;
        this.f4260c = null;
        try {
            C0722in.m2574a().m2579a(context);
        } catch (Throwable unused) {
        }
        this.f4260c = context;
        this.f4259a = C0784kv.m3055a();
    }

    /* JADX INFO: renamed from: a */
    public static C1074c m4531a(Context context) {
        if (f4258b == null) {
            f4258b = new C1074c(context);
        }
        return f4258b;
    }

    /* JADX INFO: renamed from: a */
    public final void m4535a(long j, boolean z, int i) {
        try {
            this.f4262e = z;
            this.f4261d = Long.valueOf(j).intValue();
            this.f4263f = i;
        } catch (Throwable th) {
            C1079b.m4607a(th, "LocNetManager", "setOption");
        }
    }

    /* JADX INFO: renamed from: a */
    public final C1075d m4533a(Context context, byte[] bArr, String str, String str2, boolean z) {
        try {
            HashMap map = new HashMap(16);
            C1075d c1075d = new C1075d(context, C1079b.m4616c());
            try {
                map.put(NetWork.CONTENT_TYPE, "application/octet-stream");
                map.put("Accept-Encoding", "gzip");
                map.put("gzipped", "1");
                map.put("Connection", "Keep-Alive");
                map.put(IWebview.USER_AGENT, "AMAP_Location_SDK_Android 6.4.5");
                map.put("KEY", C0716ih.m2415f(context));
                map.put("enginever", C1079b.f4365a);
                String strM2481a = C0719ik.m2481a();
                String strM2483a = C0719ik.m2483a(context, strM2481a, "key=" + C0716ih.m2415f(context));
                map.put("ts", strM2481a);
                map.put("scode", strM2483a);
                if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.3d) {
                    map.put("aps_s_src", "openapi");
                }
                map.put("encr", "1");
                c1075d.m4540b(map);
                String str3 = z ? "loc" : "locf";
                c1075d.m4541b(true);
                c1075d.m4536a(String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "6.4.5", str3, 3));
                c1075d.m4538a(z);
                c1075d.m4539b(str);
                c1075d.m4543c(str2);
                c1075d.m4544c(C1087j.m4723a(bArr));
                c1075d.setProxy(C0727is.m2626a(context));
                HashMap map2 = new HashMap(16);
                map2.put("output", "bin");
                map2.put("policy", AMap3DTileBuildType.AIRPORT_TERMINAL);
                int i = this.f4263f;
                if (i == 0) {
                    map2.remove(AMap.CUSTOM);
                } else if (i == 1) {
                    map2.put(AMap.CUSTOM, "language:cn");
                } else if (i == 2) {
                    map2.put(AMap.CUSTOM, "language:en");
                } else {
                    map2.remove(AMap.CUSTOM);
                }
                c1075d.m4537a(map2);
                c1075d.setConnectionTimeout(this.f4261d);
                c1075d.setSoTimeout(this.f4261d);
                if (!this.f4262e) {
                    return c1075d;
                }
                c1075d.setHttpProtocol(AbstractC0792lc.c.HTTPS);
                return c1075d;
            } catch (Throwable unused) {
                return c1075d;
            }
        } catch (Throwable unused2) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public final C0793ld m4532a(C1075d c1075d) throws Throwable {
        if (this.f4262e) {
            c1075d.setHttpProtocol(AbstractC0792lc.c.HTTPS);
        }
        return C0784kv.m3057a(c1075d);
    }

    /* JADX INFO: renamed from: a */
    public final String m4534a(Context context, double d, double d2) {
        try {
            HashMap map = new HashMap(16);
            C1075d c1075d = new C1075d(context, C1079b.m4616c());
            map.clear();
            map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
            map.put("Connection", "Keep-Alive");
            map.put(IWebview.USER_AGENT, "AMAP_Location_SDK_Android 6.4.5");
            HashMap map2 = new HashMap(16);
            map2.put(AMap.CUSTOM, "26260A1F00020002");
            map2.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(context));
            int i = this.f4263f;
            if (i == 0) {
                map2.remove(IApp.ConfigProperty.CONFIG_LANGUAGE);
            } else if (i == 1) {
                map2.put(IApp.ConfigProperty.CONFIG_LANGUAGE, "zh-CN");
            } else if (i == 2) {
                map2.put(IApp.ConfigProperty.CONFIG_LANGUAGE, "en");
            } else {
                map2.remove(IApp.ConfigProperty.CONFIG_LANGUAGE);
            }
            map2.put("curLocationType", C1087j.m4757m(this.f4260c) ? "coarseLoc" : "fineLoc");
            String strM2481a = C0719ik.m2481a();
            String strM2483a = C0719ik.m2483a(context, strM2481a, C0729iu.m2667b(map2));
            map2.put("ts", strM2481a);
            map2.put("scode", strM2483a);
            c1075d.m4542b(("output=json&radius=1000&extensions=all&location=" + d2 + "," + d).getBytes("UTF-8"));
            c1075d.m4541b(false);
            c1075d.m4538a(true);
            c1075d.m4536a(String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s", "6.4.5", "loc", 3));
            c1075d.m4537a(map2);
            c1075d.m4540b(map);
            c1075d.setProxy(C0727is.m2626a(context));
            c1075d.setConnectionTimeout(C1079b.f4373i);
            c1075d.setSoTimeout(C1079b.f4373i);
            try {
                c1075d.m4543c("http://dualstack-arestapi.amap.com/v3/geocode/regeo");
                c1075d.m4539b("http://restsdk.amap.com/v3/geocode/regeo");
                if (this.f4262e) {
                    c1075d.setHttpProtocol(AbstractC0792lc.c.HTTPS);
                }
                return new String(C0784kv.m3057a(c1075d).f2185a, "utf-8");
            } catch (Throwable th) {
                C1079b.m4607a(th, "LocNetManager", "post");
                return null;
            }
        } catch (Throwable unused) {
        }
    }
}
