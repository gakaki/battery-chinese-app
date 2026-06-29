package com.amap.api.col.p1093sl;

import android.content.Context;
import android.util.Log;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.PolygonOptions;
import com.amap.api.maps.model.PolylineOptions;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ea */
/* JADX INFO: compiled from: LinkLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0601ea {

    /* JADX INFO: renamed from: a */
    private static Map<String, InterfaceC0602eb> f751a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: b */
    private static String f752b = "";

    /* JADX INFO: renamed from: a */
    public static void m1608a(Context context) {
        if (context == null) {
            return;
        }
        try {
            m1615b();
            C0740je.m2757a(C0598dy.m1529a()).m2778a(context.getApplicationContext());
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m1615b() {
        try {
            f751a.put("overlay", new C0604ed());
            f751a.put("normal", new C0603ec());
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1609a(String str, String str2) {
        m1607a(0, "normal", f752b, str, str2);
    }

    /* JADX INFO: renamed from: b */
    public static void m1616b(String str, String str2) {
        m1607a(1, "normal", f752b, str, str2);
    }

    /* JADX INFO: renamed from: c */
    public static void m1617c(String str, String str2) {
        m1607a(0, "overlay", f752b, str, str2);
    }

    /* JADX INFO: renamed from: d */
    private static void m1618d(String str, String str2) {
        m1607a(1, "overlay", f752b, str, str2);
    }

    /* JADX INFO: renamed from: a */
    private static void m1607a(int i, String str, String str2, String str3, String str4) {
        Map<String, InterfaceC0602eb> map;
        InterfaceC0602eb interfaceC0602eb;
        try {
            String str5 = str3 + str4;
            if (C0599dz.f716b) {
                m1606a(i, str2, str5);
            }
            if (!C0599dz.f715a || (map = f751a) == null || (interfaceC0602eb = map.get(str)) == null) {
                return;
            }
            interfaceC0602eb.mo1620a(i, str2, str5);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1614a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            boolean zM2441a = C0717ii.m2441a(jSONObject.optString("able", ""), false);
            boolean zM2441a2 = C0717ii.m2441a(jSONObject.optString("mobile", ""), false);
            boolean zM2441a3 = C0717ii.m2441a(jSONObject.optString("debugupload", ""), false);
            boolean zM2441a4 = C0717ii.m2441a(jSONObject.optString("debugwrite", ""), false);
            boolean zM2441a5 = C0717ii.m2441a(jSONObject.optString("forcedUpload", ""), false);
            C0599dz.f715a = zM2441a;
            boolean zM2441a6 = C0717ii.m2441a(jSONObject.optString("di", ""), false);
            String strOptString = jSONObject.optString("dis", "");
            if (!zM2441a6 || C0729iu.m2677e(strOptString)) {
                C0740je.m2757a(C0598dy.m1529a()).m2781a(zM2441a, zM2441a2, zM2441a4, zM2441a3, Arrays.asList(jSONObject.optString(Constants.Name.FILTER, "").split("&")));
                if (zM2441a5) {
                    C0740je.m2757a(C0598dy.m1529a()).m2780a(zM2441a5);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1605a() {
        try {
            if (C0599dz.f715a) {
                Iterator<Map.Entry<String, InterfaceC0602eb>> it = f751a.entrySet().iterator();
                while (it.hasNext()) {
                    it.next().getValue().mo1619a();
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1606a(int i, String str, String str2) {
        if (i == 0) {
            Log.i("linklog", str + Operators.SPACE_STR + str2);
            return;
        }
        Log.e("linklog", str + Operators.SPACE_STR + str2);
    }

    /* JADX INFO: renamed from: a */
    public static void m1610a(String str, String str2, MarkerOptions markerOptions) {
        if (markerOptions != null) {
            m1618d(str, str2 + Operators.SPACE_STR + markerOptions.getPosition() + Operators.SPACE_STR + markerOptions.getIcons());
            return;
        }
        m1618d(str, str2);
    }

    /* JADX INFO: renamed from: a */
    public static void m1613a(String str, String str2, List<MarkerOptions> list) {
        if (list != null) {
            Iterator<MarkerOptions> it = list.iterator();
            while (it.hasNext()) {
                m1610a(str, str2, it.next());
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m1612a(String str, String str2, PolylineOptions polylineOptions) {
        if (polylineOptions != null) {
            StringBuilder sb = new StringBuilder();
            List<LatLng> points = polylineOptions.getPoints();
            if (points != null) {
                sb.append("points size =");
                sb.append(points.size());
            }
            sb.append(";width=");
            sb.append(polylineOptions.getWidth());
            sb.append(";color=");
            sb.append(polylineOptions.getColor());
            sb.append(";visible=");
            sb.append(polylineOptions.isVisible());
            m1618d(str, str2 + Operators.SPACE_STR + sb.toString());
            return;
        }
        m1618d(str, str2);
    }

    /* JADX INFO: renamed from: a */
    public static void m1611a(String str, String str2, PolygonOptions polygonOptions) {
        if (polygonOptions != null) {
            StringBuilder sb = new StringBuilder();
            List<LatLng> points = polygonOptions.getPoints();
            if (points != null) {
                sb.append("points size =");
                sb.append(points.size());
            }
            sb.append(";width=");
            sb.append(polygonOptions.getStrokeWidth());
            sb.append(";fillColor=");
            sb.append(polygonOptions.getFillColor());
            sb.append(";strokeColor=");
            sb.append(polygonOptions.getStrokeColor());
            sb.append(";visible=");
            sb.append(polygonOptions.isVisible());
            m1618d(str, str2 + Operators.SPACE_STR + sb.toString());
            return;
        }
        m1618d(str, str2);
    }
}
