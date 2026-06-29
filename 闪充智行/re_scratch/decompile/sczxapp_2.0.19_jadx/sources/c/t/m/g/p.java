package c.t.m.g;

import android.content.Context;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p {
    public static HashMap a = new HashMap();

    public static int a(Context context) {
        try {
            return a((WifiManager) context.getSystemService("wifi"));
        } catch (Throwable unused) {
            return 4;
        }
    }

    public static int a(WifiManager wifiManager) {
        if (wifiManager == null) {
            return 4;
        }
        try {
            return wifiManager.getWifiState();
        } catch (Throwable unused) {
            return 4;
        }
    }

    public static String a() {
        int iB;
        try {
            g2 g2VarA = j5.a();
            if (g2VarA != null) {
                String strA = g2VarA.a();
                if (!j5.a(strA) && (iB = g2VarA.b()) >= -100 && iB <= -20) {
                    return "{\"mac\":\"" + strA + "\",\"rssi\":" + iB + ",\"ssid\":\"" + g2VarA.c().replace("\"", "").replace("|", "") + "\"}";
                }
            }
        } catch (Throwable unused) {
        }
        return "{}";
    }

    public static boolean a(List<ScanResult> list) {
        if (list != null && list.size() > 1) {
            String str = list.get(0).BSSID;
            for (int i = 1; i < list.size(); i++) {
                if (!str.equals(list.get(i).BSSID)) {
                    return false;
                }
            }
        }
        return true;
    }

    public static synchronized boolean a(List<ScanResult> list, List<ScanResult> list2) {
        if (list == list2) {
            return true;
        }
        int size = list == null ? 0 : list.size();
        if (size != (list2 == null ? 0 : list2.size())) {
            return false;
        }
        if (size == 0) {
            return true;
        }
        try {
            HashMap map = a;
            map.clear();
            for (ScanResult scanResult : list) {
                map.put(scanResult.BSSID, Integer.valueOf(scanResult.level));
            }
            for (ScanResult scanResult2 : list2) {
                if (!map.containsKey(scanResult2.BSSID) || scanResult2.level != ((Integer) map.get(scanResult2.BSSID)).intValue()) {
                    return false;
                }
            }
        } catch (Throwable th) {
            u4.a("Wifis", "", th);
        }
        return true;
    }
}
