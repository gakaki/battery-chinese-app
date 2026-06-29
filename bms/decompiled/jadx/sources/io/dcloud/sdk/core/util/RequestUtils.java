package io.dcloud.sdk.core.util;

import android.content.Context;
import android.util.Base64;
import io.dcloud.p058h.p059a.p061d.p062b.C2461a;
import io.dcloud.p058h.p059a.p061d.p062b.C2467g;
import io.dcloud.p058h.p059a.p061d.p062b.C2470j;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2477e;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2500c;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2505h;
import io.dcloud.sdk.poly.base.utils.C2667d;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class RequestUtils {
    public static String get(Context context, String str) {
        return C2477e.m6555a(context, "dcloud-ads", str);
    }

    public static String getDid(Context context) {
        return C2505h.m6823a(context, true, true);
    }

    public static String getOid(Context context) {
        return C2467g.m6510a().m6514c(context);
    }

    public static String getPost(String str, String str2, String str3) {
        return Base64.encodeToString(C2461a.m6452b(C2470j.m6528a(str), str2, str3), 2);
    }

    public static byte[] httpGet(String str, HashMap<String, String> map) {
        return C2476d.m6553a(str, map, true);
    }

    public static byte[] httpPost(String str, String str2, HashMap<String, String> map) {
        return C2476d.m6549a(str, str2, map);
    }

    /* JADX INFO: renamed from: mc */
    public static String m7458mc(Context context) {
        return C2500c.m6791a(context);
    }

    public static void postMessage(Runnable runnable) {
        C2667d.m7491a().post(runnable);
    }

    public static void save(Context context, String str, String str2) {
        C2477e.m6556a(context, "dcloud-ads", str, str2);
    }
}
