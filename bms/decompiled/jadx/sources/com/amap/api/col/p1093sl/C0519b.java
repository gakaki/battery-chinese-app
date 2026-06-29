package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.district.DistrictSearchQuery;
import com.autonavi.aps.amapapi.trans.C1073b;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.taobao.weex.p024ui.component.richtext.node.RichTextNode;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.b */
/* JADX INFO: compiled from: GeoFenceNetManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0519b {

    /* JADX INFO: renamed from: a */
    C0784kv f405a;

    public C0519b(Context context) {
        this.f405a = null;
        try {
            C0722in.m2574a().m2579a(context);
        } catch (Throwable unused) {
        }
        this.f405a = C0784kv.m3055a();
    }

    /* JADX INFO: renamed from: a */
    public final String m1059a(Context context, String str, String str2, String str3, String str4, String str5) {
        Map<String, String> mapM1057b = m1057b(context, str2, str3, str4, str5, null, null, null);
        mapM1057b.put(RichTextNode.CHILDREN, "1");
        mapM1057b.put("page", "1");
        mapM1057b.put("extensions", "base");
        return m1056a(context, str, mapM1057b);
    }

    /* JADX INFO: renamed from: a */
    public final String m1060a(Context context, String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        Map<String, String> mapM1057b = m1057b(context, str2, str3, null, str4, str5, str6, str7);
        mapM1057b.put(RichTextNode.CHILDREN, "1");
        mapM1057b.put("page", "1");
        mapM1057b.put("extensions", "base");
        return m1056a(context, str, mapM1057b);
    }

    /* JADX INFO: renamed from: a */
    public final String m1058a(Context context, String str, String str2) {
        Map<String, String> mapM1057b = m1057b(context, str2, null, null, null, null, null, null);
        mapM1057b.put("extensions", "all");
        mapM1057b.put("subdistrict", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        return m1056a(context, str, mapM1057b);
    }

    /* JADX INFO: renamed from: a */
    private String m1056a(Context context, String str, Map<String, String> map) {
        try {
            HashMap map2 = new HashMap(16);
            C1073b c1073b = new C1073b();
            map2.clear();
            map2.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
            map2.put("Connection", "Keep-Alive");
            map2.put(IWebview.USER_AGENT, "AMAP_Location_SDK_Android 6.4.5");
            String strM2481a = C0719ik.m2481a();
            String strM2483a = C0719ik.m2483a(context, strM2481a, C0729iu.m2667b(map));
            map.put("ts", strM2481a);
            map.put("scode", strM2483a);
            c1073b.m4530b(map);
            c1073b.m4527a(map2);
            c1073b.m4526a(str);
            c1073b.setProxy(C0727is.m2626a(context));
            c1073b.setConnectionTimeout(C1079b.f4373i);
            c1073b.setSoTimeout(C1079b.f4373i);
            try {
                return new String(C0784kv.m3057a(c1073b).f2185a, "utf-8");
            } catch (Throwable th) {
                C1079b.m4607a(th, "GeoFenceNetManager", "post");
                return null;
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static Map<String, String> m1057b(Context context, String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        HashMap map = new HashMap(16);
        map.put(IApp.ConfigProperty.CONFIG_KEY, C0716ih.m2415f(context));
        if (!TextUtils.isEmpty(str)) {
            map.put("keywords", str);
        }
        if (!TextUtils.isEmpty(str2)) {
            map.put("types", str2);
        }
        if (!TextUtils.isEmpty(str5) && !TextUtils.isEmpty(str6)) {
            map.put("location", str6 + "," + str5);
        }
        if (!TextUtils.isEmpty(str3)) {
            map.put(DistrictSearchQuery.KEYWORDS_CITY, str3);
        }
        if (!TextUtils.isEmpty(str4)) {
            map.put("offset", str4);
        }
        if (!TextUtils.isEmpty(str7)) {
            map.put(Constant.Name.RADIUS, str7);
        }
        return map;
    }
}
