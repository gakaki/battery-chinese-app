package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.JSUtil;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.dv */
/* JADX INFO: compiled from: StatisticsUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0595dv {

    /* JADX INFO: renamed from: a */
    private static boolean f696a = false;

    /* JADX INFO: renamed from: b */
    private static boolean f697b = false;

    /* JADX INFO: renamed from: c */
    private static boolean f698c = false;

    /* JADX INFO: renamed from: d */
    private static boolean f699d = false;

    /* JADX INFO: renamed from: e */
    private static boolean f700e = false;

    /* JADX INFO: renamed from: f */
    private static boolean f701f = false;

    /* JADX INFO: renamed from: g */
    private static boolean f702g = false;

    /* JADX INFO: renamed from: h */
    private static boolean f703h = false;

    /* JADX INFO: renamed from: i */
    private static boolean f704i = false;

    /* JADX INFO: renamed from: j */
    private static boolean f705j = false;

    /* JADX INFO: renamed from: k */
    private static HashMap<String, Boolean> f706k = new HashMap<>();

    /* JADX INFO: renamed from: l */
    private static ConcurrentHashMap<Integer, Integer> f707l = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: m */
    private static ConcurrentHashMap<Integer, Integer> f708m = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: a */
    public static void m1493a(Context context, boolean z) {
        try {
            String strM1485a = m1485a(z);
            C0801ll c0801ll = new C0801ll(context, "3dmap", "10.0.700", "O001");
            c0801ll.m3200a(strM1485a);
            C0802lm.m3205a(c0801ll, context);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m1485a(boolean z) {
        try {
            return "{\"Quest\":" + z + Operators.BLOCK_END_STR;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1490a(Context context, long j) {
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_rendertime", Long.valueOf(j));
            map.put("amap_3dmap_render_background", 0L);
            m1492a(context, "O005", m1484a(map));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m1496b(Context context, boolean z) {
        if (f696a) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_stylemap", Integer.valueOf(z ? 1 : 0));
            m1492a(context, "O006", m1484a(map));
            f696a = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m1499c(Context context, boolean z) {
        if (f697b) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_indoormap", Integer.valueOf(z ? 1 : 0));
            m1492a(context, "O007", m1484a(map));
            f697b = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized void m1491a(Context context, String str) {
        try {
            if (f706k != null && !TextUtils.isEmpty(str)) {
                if (f706k.containsKey(str) && f706k.get(str).booleanValue()) {
                    return;
                }
                HashMap map = new HashMap();
                map.put("amap_3dmap_coordinate", str);
                m1492a(context, "O008", m1484a(map));
                if (!f706k.containsKey(str)) {
                    f706k.put(str, Boolean.TRUE);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1486a(Context context) {
        if (f698c) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_heatmap", 1);
            m1492a(context, "O009", m1484a(map));
            f698c = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m1494b(Context context) {
        if (f699d) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_offlinemap", 1);
            m1492a(context, "O010", m1484a(map));
            f699d = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m1497c(Context context) {
        if (f700e) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_particleoverlay", 1);
            m1492a(context, "O011", m1484a(map));
            f700e = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m1500d(Context context) {
        if (f702g) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_bzmapreview", 1);
            m1492a(context, "O012", m1484a(map));
            f702g = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m1501e(Context context) {
        if (f703h) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_wxmapreview", 1);
            m1492a(context, "O013", m1484a(map));
            f703h = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: f */
    public static void m1502f(Context context) {
        if (f704i) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_dxmapreview", 1);
            m1492a(context, "0016", m1484a(map));
            f704i = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: g */
    public static void m1503g(Context context) {
        if (f701f) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_renderfps", 1);
            m1492a(context, "O014", m1484a(map));
            f701f = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: h */
    public static void m1504h(Context context) {
        if (f705j) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_buildingoverlay", 1);
            m1492a(context, "O015", m1484a(map));
            f705j = true;
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1488a(Context context, int i, int i2, String str) {
        if (context == null) {
            return;
        }
        try {
            synchronized (f707l) {
                if (!f707l.containsKey(Integer.valueOf(i)) || f707l.get(Integer.valueOf(i)).intValue() < 2) {
                    HashMap map = new HashMap();
                    map.put("amap_3dmap_map_request_type", String.valueOf(i2));
                    map.put("amap_3dmap_map_request_info", str);
                    m1492a(context, "O019", m1484a(map));
                    if (!f707l.containsKey(Integer.valueOf(i))) {
                        f707l.put(Integer.valueOf(i), 0);
                    } else {
                        f707l.put(Integer.valueOf(i), Integer.valueOf(f707l.get(Integer.valueOf(i)).intValue() + 1));
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1489a(Context context, int i, long j, long j2) {
        try {
            synchronized (f708m) {
                if (!f708m.containsKey(Integer.valueOf(i)) || f708m.get(Integer.valueOf(i)).intValue() < 2) {
                    HashMap map = new HashMap();
                    map.put("amap_3dmap_map_request_rendertime", Long.valueOf(j));
                    map.put("amap_3dmap_map_request_size", Long.valueOf(j2));
                    m1492a(context, "O020", m1484a(map));
                    if (!f708m.containsKey(Integer.valueOf(i))) {
                        f708m.put(Integer.valueOf(i), 0);
                    } else {
                        f708m.put(Integer.valueOf(i), Integer.valueOf(f708m.get(Integer.valueOf(i)).intValue() + 1));
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m1495b(Context context, String str) {
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_engine_init_fail", str);
            m1492a(context, "O021", m1484a(map));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    public static void m1498c(Context context, String str) {
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_res_load_fail", str);
            m1492a(context, "O022", m1484a(map));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1487a(Context context, int i) {
        try {
            HashMap map = new HashMap();
            map.put("amap_3dmap_draw_fail", Integer.valueOf(i));
            m1492a(context, "O023", m1484a(map));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static <T> String m1484a(Map<String, T> map) {
        try {
            StringBuilder sb = new StringBuilder();
            sb.append(Operators.BLOCK_START_STR);
            for (Map.Entry<String, T> entry : map.entrySet()) {
                sb.append(JSUtil.QUOTE + entry.getKey() + "\":");
                sb.append(entry.getValue());
                sb.append(",");
            }
            sb.deleteCharAt(sb.length() - 1);
            sb.append(Operators.BLOCK_END_STR);
            return sb.toString();
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1492a(Context context, String str, String str2) {
        if (context == null) {
            return;
        }
        try {
            C0801ll c0801ll = new C0801ll(context, "3dmap", "10.0.700", str);
            c0801ll.m3200a(str2);
            C0802lm.m3205a(c0801ll, context);
        } catch (Throwable unused) {
        }
    }
}
