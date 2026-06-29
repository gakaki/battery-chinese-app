package c.t.m.g;

import android.location.Location;
import android.net.wifi.ScanResult;
import android.os.SystemClock;
import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import com.tencent.map.geolocation.util.SoUtils;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m8 {
    public static volatile long a;
    public static volatile long b;

    public static double a(double d) {
        return (d * 3.141592653589793d) / 180.0d;
    }

    public static int a(char c2) {
        int i = (c2 < 'A' || c2 > 'Z') ? 256 : c2 - 'A';
        if (c2 >= 'a' && c2 <= 'z') {
            i = c2 - '!';
        }
        return (c2 < '0' || c2 > '9') ? i : c2 + 'P';
    }

    public static void a(String str, int i, int i2, int i3, int i4, long j) {
    }

    public static boolean a(Location location, double[] dArr) {
        int latitude = (int) (location.getLatitude() * 1000000.0d);
        int longitude = (int) (location.getLongitude() * 1000000.0d);
        String strA = n8.a("tencent_loc_lib");
        int iA = 0;
        for (int i = 0; i < strA.length(); i++) {
            iA += a(strA.charAt(i));
        }
        double[] dArr2 = new double[2];
        if (f8.d()) {
            f8.c("SosoLocUtils", "defelect gps:" + latitude + "," + longitude + "," + iA);
        }
        try {
            if (f8.d()) {
                f8.c("hh", "LocalGPSAid fun_b");
            }
            SoUtils.fun_b(latitude ^ iA, longitude ^ iA, dArr2);
        } catch (UnsatisfiedLinkError e) {
            if (f8.d()) {
                f8.a("SosoLocUtils", "deflect", e);
            }
        }
        dArr[0] = dArr2[0];
        dArr[1] = dArr2[1];
        if (f8.d()) {
            f8.b("SosoLocUtils", "defelect:" + dArr[0] + "," + dArr[1] + ",pos:" + dArr2[0] + "," + dArr2[1]);
        }
        return true;
    }

    public static boolean a(ScanResult scanResult, int i) {
        return true;
    }

    public static double a(double d, int i) {
        try {
            if (Double.isNaN(d)) {
                return 0.0d;
            }
            return BigDecimal.valueOf(d).setScale(i, RoundingMode.HALF_DOWN).doubleValue();
        } catch (Exception unused) {
            return 0.0d;
        }
    }

    public static String a(f7 f7Var) {
        if (f7Var == null) {
            return "{}";
        }
        Location location = f7Var.a;
        StringBuilder sb = new StringBuilder("{\"latitude\":");
        double dA = a(location.getLatitude(), 6);
        double dA2 = a(location.getLongitude(), 6);
        double dA3 = a(location.getAltitude(), 1);
        double dA4 = a(location.getAccuracy(), 1);
        double dA5 = a(location.getBearing(), 1);
        double dA6 = a(location.getSpeed(), 1);
        sb.append(dA);
        sb.append(",\"longitude\":");
        sb.append(dA2);
        sb.append(",\"additional\":");
        sb.append("\"" + dA3 + "," + dA4 + "," + dA5 + "," + dA6 + "," + f7Var.b + "\"");
        sb.append(",\"source\":");
        sb.append(f7Var.f.ordinal());
        sb.append("}");
        return sb.toString();
    }

    public static String a(e7 e7Var, boolean z) {
        ArrayList arrayList;
        if (e7Var == null) {
            return "[]";
        }
        int i = e7Var.b;
        int i2 = e7Var.f105c;
        int iOrdinal = e7Var.a.ordinal();
        ArrayList arrayList2 = new ArrayList();
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (a8.a(e7Var)) {
            arrayList2.add(a(i, i2, e7Var.d, e7Var.f, e7Var.e, e7Var.l, e7Var.m, e7Var.i, e7Var.g, e7Var.h, e7Var.j, e7Var.k, z ? 1 : 0, iOrdinal, (jCurrentTimeMillis - e7Var.g()) / 1000, e7Var.n));
            arrayList = arrayList2;
        } else {
            arrayList = arrayList2;
            a("illeagal main cell! ", i, i2, iOrdinal, e7Var.d, e7Var.f);
        }
        try {
            Iterator<e7> it = e7Var.e().iterator();
            while (it.hasNext()) {
                e7 next = it.next();
                Iterator<e7> it2 = it;
                arrayList.add(a(next.b, next.f105c, next.d, next.f, next.e, next.l, next.m, next.i, next.g, next.h, next.j, next.k, -1, next.a.ordinal(), (jCurrentTimeMillis - next.g()) / 1000, next.n));
                it = it2;
            }
        } catch (Throwable th) {
            u4.a("SosoLocUtils", "add neighbor error.", th);
        }
        return Operators.ARRAY_START_STR + d8.b(",").a(arrayList) + Operators.ARRAY_END_STR;
    }

    public static String a(int i, int i2, int i3, long j, int i4, int i5, int i6, int i7, int i8, int i9, int i10, int i11, int i12, int i13, long j2, int i14) {
        StringBuilder sb = new StringBuilder("{\"mcc\":");
        sb.append(i);
        sb.append(",\"mnc\":");
        sb.append(i2);
        sb.append(",\"lac\":");
        sb.append(i3);
        sb.append(",\"cellid\":");
        sb.append(j);
        sb.append(",\"pci\":");
        sb.append(i7);
        sb.append(",\"csisinr\":");
        sb.append(i8);
        sb.append(",\"ssrsrp\":");
        sb.append(i9);
        sb.append(",\"earfcn\":");
        sb.append(i10);
        sb.append(",\"rsrq\":");
        sb.append(i11);
        sb.append(",\"rss\":");
        sb.append(i4);
        if (i12 == 1 || i12 == 0) {
            sb.append(",\"seed\":");
            sb.append(i12);
        }
        sb.append(",\"networktype\":");
        sb.append(i13);
        if (i5 != Integer.MAX_VALUE && i6 != Integer.MAX_VALUE) {
            sb.append(",\"stationLat\":");
            sb.append(String.format("%.6f", Float.valueOf(i5 / 14400.0f)));
            sb.append(",\"stationLng\":");
            sb.append(String.format("%.6f", Float.valueOf(i6 / 14400.0f)));
        }
        sb.append(",\"ts\":");
        sb.append(j2);
        sb.append(",\"src\":");
        sb.append(i14);
        sb.append("}");
        return sb.toString();
    }

    public static String a(k7 k7Var, boolean z) {
        List<ScanResult> listB = k7Var == null ? null : k7Var.b();
        if (listB == null) {
            return "[]";
        }
        StringBuilder sb = new StringBuilder(Operators.ARRAY_START_STR);
        if (listB.size() <= 0) {
            sb.append(Operators.ARRAY_END_STR);
            return sb.toString();
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long j = 1000;
        long j2 = jElapsedRealtime / 1000;
        int i = k7Var.e() ? 500 : 1000;
        Iterator<ScanResult> it = listB.iterator();
        int i2 = 0;
        long j3 = Long.MAX_VALUE;
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            long j4 = j;
            ScanResult next = it.next();
            if (a(next, listB.size())) {
                if (i2 > 0) {
                    sb.append(",");
                }
                sb.append("{\"mac\":\"");
                sb.append(next.BSSID.replace(":", ""));
                sb.append("\",\"rssi\":");
                sb.append(next.level);
                if (z) {
                    long j5 = next.timestamp;
                    int i3 = j5 > 0 ? (int) (j2 - ((j5 / j4) / j4)) : -1;
                    sb.append(",\"ts\":");
                    if (i3 >= i) {
                        i3 = i;
                    }
                    sb.append(i3);
                    long j6 = jElapsedRealtime - (next.timestamp / j4);
                    if (j6 < j3) {
                        j3 = j6;
                    }
                }
                sb.append("}");
                i2++;
            }
            j = j4;
        }
        sb.append(Operators.ARRAY_END_STR);
        a = j3 != Long.MAX_VALUE ? System.currentTimeMillis() - j3 : 0L;
        return sb.toString();
    }

    public static boolean a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            boolean zContains = str.contains("latitude");
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cells");
            int length = jSONArrayOptJSONArray == null ? 0 : jSONArrayOptJSONArray.length();
            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("wifis");
            int length2 = jSONArrayOptJSONArray2 == null ? 0 : jSONArrayOptJSONArray2.length();
            if (f8.e()) {
                StringBuilder sb = new StringBuilder("req gwc:");
                sb.append(zContains ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                sb.append(",");
                sb.append(length2);
                sb.append(",");
                sb.append(length);
                f8.d("LOC", sb.toString());
            }
            return zContains || length > 0 || length2 > 0;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static double a(double d, double d2, double d3, double d4) {
        double dA = a(d);
        double dA2 = a(d3);
        return (Math.round(((Math.asin(Math.sqrt(Math.pow(Math.sin((dA - dA2) / 2.0d), 2.0d) + ((Math.cos(dA) * Math.cos(dA2)) * Math.pow(Math.sin((a(d2) - a(d4)) / 2.0d), 2.0d)))) * 2.0d) * 6378.137d) * 10000.0d) / 10000.0d) * 1000.0d;
    }

    public static boolean a(Location location) {
        try {
            if (location.getAccuracy() > 10000.0f) {
                return false;
            }
            if ((!h8.a(location.getLatitude()) || !h8.a(location.getLongitude())) && Math.abs(location.getLatitude()) >= 1.0E-8d && Math.abs(location.getLongitude()) >= 1.0E-8d && Math.abs(location.getLatitude() - 1.0d) >= 1.0E-8d && Math.abs(location.getLongitude() - 1.0d) >= 1.0E-8d && location.getLatitude() >= -90.0d && location.getLatitude() <= 90.0d && location.getLongitude() >= -180.0d) {
                if (location.getLongitude() <= 180.0d) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            if (f8.d()) {
                f8.c("SosoLocUtils", th.toString());
            }
            return false;
        }
    }
}
