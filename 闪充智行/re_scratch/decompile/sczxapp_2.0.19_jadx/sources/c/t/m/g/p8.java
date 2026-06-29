package c.t.m.g;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.provider.Settings;
import com.taobao.weex.ui.component.WXImage;
import io.dcloud.common.DHInterface.IApp;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p8 {
    public static boolean a = false;
    public static long b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f164c = false;
    public static volatile boolean d = false;
    public static List<ScanResult> e;
    public static long f;
    public static final Comparator<ScanResult> g = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<ScanResult> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(ScanResult scanResult, ScanResult scanResult2) {
            return scanResult2.level - scanResult.level;
        }
    }

    public static int a(WifiManager wifiManager) {
        if (wifiManager != null) {
            try {
                return wifiManager.getWifiState();
            } catch (Throwable unused) {
            }
        }
        return 4;
    }

    public static boolean b(v5 v5Var) {
        try {
            WifiManager wifiManagerJ = v5Var.j();
            if (wifiManagerJ != null) {
                if (wifiManagerJ.isWifiEnabled()) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    public static boolean c(v5 v5Var) {
        WifiManager wifiManagerJ = v5Var.j();
        if (wifiManagerJ != null) {
            try {
                if (Build.VERSION.SDK_INT >= 23 && Settings.Secure.getInt(v5Var.a.getContentResolver(), "location_mode") == 0) {
                    if (f8.d()) {
                        f8.c("wifis", "wifi not scannable due to location mode off");
                    }
                    return false;
                }
                boolean zIsWifiEnabled = wifiManagerJ.isWifiEnabled();
                if (f8.d()) {
                    f8.c("wifis", "isWifiEnabled = " + zIsWifiEnabled);
                }
                if (!zIsWifiEnabled) {
                    zIsWifiEnabled = wifiManagerJ.isScanAlwaysAvailable();
                    if (f8.d()) {
                        f8.c("wifis", "isScanAlwaysAvailable = " + zIsWifiEnabled);
                    }
                }
                return zIsWifiEnabled;
            } catch (Throwable th) {
                if (th instanceof SecurityException) {
                    a = true;
                }
                if (f8.d()) {
                    f8.a("wifis", "", th);
                }
            }
        }
        return false;
    }

    public static synchronized List<ScanResult> a(WifiManager wifiManager, boolean z) {
        List<ScanResult> scanResults;
        if (m6.f147c) {
            z = true;
        }
        if (f8.d()) {
            f8.b("wifis", "getScanResultsQuietly, due to isWifichanged: " + z + ", isImproveNetLoc: " + m6.f147c);
        }
        if (z) {
            scanResults = null;
        } else {
            long jCurrentTimeMillis = System.currentTimeMillis() - f;
            if (f8.d()) {
                f8.b("wifis", "getScanResultsQuietly, cached wifi time: " + jCurrentTimeMillis);
            }
            scanResults = jCurrentTimeMillis < 20000 ? e : null;
            if (scanResults != null) {
                if (f8.d()) {
                    f8.b("wifis", "getScanResultsQuietly, cached wifi size: " + scanResults.size());
                }
                return scanResults;
            }
        }
        e = null;
        f = 0L;
        if (wifiManager != null) {
            try {
                scanResults = wifiManager.getScanResults();
                e = scanResults;
                f = System.currentTimeMillis();
                if (f8.d()) {
                    f8.b("wifis", "getScanResults systemapi wifi size:" + scanResults.size());
                }
                a = false;
            } catch (Exception unused) {
                a = true;
                if (f8.e()) {
                    f8.d("WIFI", IApp.AUTHORITY_DENIED);
                }
            }
        }
        if (scanResults == null) {
            scanResults = Collections.EMPTY_LIST;
        }
        return scanResults;
    }

    public static synchronized boolean b(WifiManager wifiManager) {
        boolean zStartScan;
        zStartScan = false;
        if (wifiManager != null) {
            try {
                if (f8.d()) {
                    f8.c("wifis", "is Single request: " + d);
                }
                if (System.currentTimeMillis() - b > com.alipay.sdk.m.y.b.a) {
                    zStartScan = wifiManager.startScan();
                    if (f8.c()) {
                        b8.a("wifi scan," + zStartScan);
                    }
                    f164c = zStartScan;
                    b = System.currentTimeMillis();
                    if (f8.d()) {
                        f8.b("wifis", "startScan systemapi ".concat(zStartScan ? WXImage.SUCCEED : "failed"));
                    }
                } else {
                    if (f8.d()) {
                        f8.b("wifis", "force scan reject");
                    }
                    zStartScan = f164c;
                }
            } catch (Exception unused) {
                a = true;
            }
        }
        return zStartScan;
    }

    public static String a(v5 v5Var) {
        g2 g2VarA;
        Context context = v5Var.a;
        if (context == null) {
            return "{}";
        }
        try {
            WifiManager wifiManager = (WifiManager) context.getSystemService("wifi");
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (wifiManager != null && connectivityManager != null && (g2VarA = j5.a()) != null) {
                String strA = g2VarA.a();
                if (j5.a(strA)) {
                    if (f8.d()) {
                        f8.b("Wifis", strA);
                    }
                    return "{}";
                }
                int iB = g2VarA.b();
                int frequency = g2VarA.d() != null ? g2VarA.d().getFrequency() : -1;
                String strReplace = g2VarA.c().replace("\"", "").replace("|", "");
                return "{\"mac\":\"" + strA.replace(":", "") + "\",\"rssi\":" + iB + ",\"ssid\":\"" + strReplace + "\",\"freq\":" + frequency + "}";
            }
        } catch (Exception unused) {
        }
        return "{}";
    }
}
