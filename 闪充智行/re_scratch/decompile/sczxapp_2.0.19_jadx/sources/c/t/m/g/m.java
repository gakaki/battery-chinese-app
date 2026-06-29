package c.t.m.g;

import android.location.Location;
import android.net.wifi.ScanResult;
import android.os.SystemClock;
import com.taobao.weex.el.parse.Operators;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class m {
    public static volatile String a = "209";
    public static volatile String b = "fc_sdk";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Comparator<Object> f142c = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<Object> {
        @Override // java.util.Comparator
        public int compare(Object obj, Object obj2) {
            ScanResult scanResult = (ScanResult) obj;
            ScanResult scanResult2 = (ScanResult) obj2;
            int i = (int) (((scanResult2.timestamp / 1000) / 1000) - ((scanResult.timestamp / 1000) / 1000));
            return i == 0 ? scanResult2.level - scanResult.level : i;
        }
    }

    public static String a(c cVar, Location location, List<ScanResult> list, List<d> list2, boolean z) {
        int size;
        int i;
        if (list != null) {
            try {
                size = list.size();
            } catch (Throwable th) {
                u4.a("DCUtils", "get write string error!", th);
            }
        } else {
            size = 0;
        }
        int size2 = list2 != null ? list2.size() : 0;
        if (cVar != null && location != null && (size != 0 || size2 != 0)) {
            StringBuilder sb = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            StringBuilder sb3 = new StringBuilder();
            StringBuilder sb4 = new StringBuilder();
            sb.append(0);
            sb.append(",");
            sb.append(String.format(Locale.ENGLISH, "%.6f", Double.valueOf(location.getLatitude())));
            sb.append(",");
            sb.append(String.format(Locale.ENGLISH, "%.6f", Double.valueOf(location.getLongitude())));
            sb.append(",");
            sb.append((int) location.getAltitude());
            sb.append(",");
            sb.append((int) location.getAccuracy());
            sb.append(",");
            sb.append((int) location.getBearing());
            sb.append(",");
            sb.append(String.format(Locale.ENGLISH, "%.1f", Float.valueOf(location.getSpeed())));
            sb.append(",");
            sb.append(location.getTime());
            if (!b5.a((Collection) list2)) {
                int i2 = 0;
                while (i2 < list2.size()) {
                    d dVar = list2.get(i2);
                    sb2.append(i2 == 0 ? "" : com.alipay.sdk.m.y.j.b);
                    sb2.append(dVar.a);
                    sb2.append(",");
                    sb2.append(dVar.b);
                    sb2.append(",");
                    sb2.append(dVar.f92c);
                    sb2.append(",");
                    sb2.append(dVar.e);
                    sb2.append(",");
                    sb2.append(dVar.d);
                    sb2.append(",");
                    sb2.append(i2 == 0 ? z4.a(z) : -1);
                    sb2.append(",");
                    sb2.append(dVar.f);
                    i2++;
                }
            }
            if (list != null && list.size() > 0) {
                Object[] array = list.toArray();
                Arrays.sort(array, f142c);
                long jElapsedRealtime = SystemClock.elapsedRealtime() / 1000;
                int i3 = 0;
                while (i3 < array.length) {
                    ScanResult scanResult = (ScanResult) array[i3];
                    sb3.append(i3 == 0 ? "" : com.alipay.sdk.m.w.a.p);
                    sb3.append(scanResult.BSSID.replaceAll(":", "").toLowerCase());
                    sb3.append(com.alipay.sdk.m.w.a.p);
                    sb3.append(scanResult.level);
                    int i4 = i3;
                    long j = jElapsedRealtime;
                    int i5 = scanResult.timestamp > 0 ? (int) (j - ((scanResult.timestamp / 1000) / 1000)) : -1;
                    sb4.append(i4 == 0 ? "" : com.alipay.sdk.m.w.a.p);
                    sb4.append(i5);
                    i3 = i4 + 1;
                    jElapsedRealtime = j;
                }
            }
            StringBuilder sb5 = new StringBuilder();
            String strA = p.a();
            if (strA != null && strA.length() > 5) {
                try {
                    JSONObject jSONObject = new JSONObject(strA);
                    sb5.append(jSONObject.optString("mac").replaceAll(":", "").toLowerCase());
                    sb5.append(com.alipay.sdk.m.w.a.p);
                    sb5.append(jSONObject.optString("ssid"));
                    sb5.append(com.alipay.sdk.m.w.a.p);
                    sb5.append(jSONObject.optString("rssi"));
                    i = 0;
                } catch (Throwable unused) {
                    i = 0;
                    sb5.setLength(0);
                }
                if (sb5.length() < 5) {
                    sb5.setLength(i);
                }
            }
            String str = cVar.b().replaceAll("[| _]", "") + "_" + cVar.c();
            String str2 = cVar.d().replaceAll("[| _]", "") + "_" + cVar.e().replaceAll("[| _]", "");
            StringBuilder sb6 = new StringBuilder();
            SimpleDateFormat simpleDateFormatB = c4.b("yyyy-MM-dd HH:mm:ss");
            sb6.append(Operators.ARRAY_START_STR);
            sb6.append(simpleDateFormatB.format(new Date()));
            sb6.append("]:");
            sb6.append(cVar.f());
            sb6.append("|");
            sb6.append(a);
            sb6.append("|");
            sb6.append(cVar.a());
            sb6.append("|");
            sb6.append(l.f ? o.a() : "");
            sb6.append("|");
            sb6.append(l.f ? o.b() : "");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append((CharSequence) sb);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append((CharSequence) sb2);
            sb6.append("|");
            sb6.append((CharSequence) sb3);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append(b);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append((CharSequence) sb5);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append(l.f ? o.c().replaceAll(":", "").toLowerCase() : "");
            sb6.append("|");
            sb6.append(str);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append(str2);
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append("");
            sb6.append("|");
            sb6.append(sb4.toString());
            sb6.append("|");
            sb6.append("");
            return sb6.toString();
        }
        return "";
    }

    public static void b(String str) {
        a = str;
    }

    public static void a(String str) {
        b = str;
    }
}
