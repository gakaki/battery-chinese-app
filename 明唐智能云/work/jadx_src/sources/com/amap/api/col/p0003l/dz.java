package com.amap.api.col.p0003l;

import android.content.Context;
import android.util.Log;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.PolygonOptions;
import com.amap.api.maps.model.PolylineOptions;
import com.taobao.accs.utl.UtilityImpl;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONObject;

/* JADX INFO: compiled from: LinkLogManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class dz {
    private static Map<String, ea> a = new ConcurrentHashMap();
    private static String b = "";

    public static void a(Context context) {
        if (context == null) {
            return;
        }
        try {
            b();
            gf.a(dx.a()).a(context.getApplicationContext());
        } catch (Throwable unused) {
        }
    }

    private static void b() {
        try {
            a.put("overlay", new ec());
            a.put("normal", new eb());
        } catch (Throwable unused) {
        }
    }

    public static void a(String str, String str2) {
        a(0, "normal", b, str, str2);
    }

    public static void b(String str, String str2) {
        a(1, "normal", b, str, str2);
    }

    private static void c(String str, String str2) {
        a(1, "overlay", b, str, str2);
    }

    private static void a(int i, String str, String str2, String str3, String str4) {
        ea eaVar;
        try {
            String str5 = str3 + str4;
            if (dy.b) {
                a(i, str2, str5);
            }
            if (!dy.a || a == null || (eaVar = a.get(str)) == null) {
                return;
            }
            eaVar.a(i, str2, str5);
        } catch (Throwable unused) {
        }
    }

    public static void a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            boolean zA = fk.a(jSONObject.optString("able", ""), false);
            boolean zA2 = fk.a(jSONObject.optString(UtilityImpl.NET_TYPE_MOBILE, ""), false);
            boolean zA3 = fk.a(jSONObject.optString("debugupload", ""), false);
            boolean zA4 = fk.a(jSONObject.optString("debugwrite", ""), false);
            boolean zA5 = fk.a(jSONObject.optString("forcedUpload", ""), false);
            dy.a = zA;
            boolean zA6 = fk.a(jSONObject.optString("di", ""), false);
            String strOptString = jSONObject.optString("dis", "");
            if (!zA6 || fv.e(strOptString)) {
                gf.a(dx.a()).a(zA, zA2, zA4, zA3, Arrays.asList(jSONObject.optString("filter", "").split("&")));
                if (zA5) {
                    gf.a(dx.a()).a(zA5);
                }
            }
        } catch (Throwable unused) {
        }
    }

    public static void a() {
        try {
            if (dy.a) {
                Iterator<Map.Entry<String, ea>> it = a.entrySet().iterator();
                while (it.hasNext()) {
                    it.next().getValue().a();
                }
            }
        } catch (Throwable unused) {
        }
    }

    private static void a(int i, String str, String str2) {
        if (i == 0) {
            Log.i("linklog", str + " " + str2);
            return;
        }
        Log.e("linklog", str + " " + str2);
    }

    public static void a(String str, String str2, MarkerOptions markerOptions) {
        if (markerOptions != null) {
            c(str, str2 + " " + markerOptions.getPosition() + " " + markerOptions.getIcons());
            return;
        }
        c(str, str2);
    }

    public static void a(String str, String str2, List<MarkerOptions> list) {
        if (list != null) {
            Iterator<MarkerOptions> it = list.iterator();
            while (it.hasNext()) {
                a(str, str2, it.next());
            }
        }
    }

    public static void a(String str, String str2, PolylineOptions polylineOptions) {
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
            c(str, str2 + " " + sb.toString());
            return;
        }
        c(str, str2);
    }

    public static void a(String str, String str2, PolygonOptions polygonOptions) {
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
            c(str, str2 + " " + sb.toString());
            return;
        }
        c(str, str2);
    }
}
