package c.t.m.g;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.provider.Settings;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class a7 extends BroadcastReceiver {
    public static boolean n;
    public volatile boolean a;
    public final v5 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final WifiManager f75c;
    public HashSet<String> d;
    public volatile Handler e;
    public volatile Handler f;
    public volatile b g;
    public volatile List<ScanResult> h;
    public volatile List<ScanResult> i;
    public Runnable j;
    public String k;
    public long l = 30000;
    public final byte[] m = new byte[0];

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
            intentFilter.addAction("android.net.wifi.SCAN_RESULTS");
            try {
                if (a7.this.f == null) {
                    a7.this.b.a.registerReceiver(a7.this, intentFilter);
                    return;
                }
                Context context = a7.this.b.a;
                a7 a7Var = a7.this;
                context.registerReceiver(a7Var, intentFilter, null, a7Var.f);
            } catch (Exception e) {
                if (f8.d()) {
                    f8.a("TxWifiProvider", "listenWifiState: failed", e);
                }
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends Handler {
        public b(Looper looper) {
            super(looper);
        }

        public final void a() {
            a7.this.k = "";
            List list = a7.this.h;
            if (list == null || list.size() <= 0) {
                if (f8.d()) {
                    f8.b("TxWifiProvider", "wifis, notify wifiList is null");
                }
                i2.a().a(k7.i);
                return;
            }
            if (a7.this.i == null) {
                a7.this.i = new ArrayList();
            }
            try {
                int iMin = Math.min(20, list.size());
                for (int i = 0; i < iMin; i++) {
                    if (list.get(i) != null) {
                        a7.a(a7.this, (Object) (((ScanResult) list.get(i)).SSID + "," + ((ScanResult) list.get(i)).BSSID + "|"));
                    }
                }
            } catch (Throwable th) {
                if (f8.d()) {
                    f8.b("TxWifiProvider", th.toString());
                }
            }
            a7.this.i.clear();
            a7.this.i.addAll(list);
            b7.a(a7.this.i);
            if (f8.d()) {
                f8.c("TxWifiProvider", "processScanResultsAvailable,mNewScanList size: " + a7.this.i.size());
            }
            if (a7.this.i == null || a7.this.i.size() <= 0) {
                i2.a().a(k7.i);
            } else {
                a7 a7Var = a7.this;
                a7Var.b((List<ScanResult>) a7Var.i);
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            synchronized (a7.this.m) {
                switch (message.what) {
                    case 1201:
                        a7.this.a();
                        break;
                    case 1202:
                        if (f8.d()) {
                            f8.c("TxWifiProvider", "MSG_SCAN_RESULTS_AVAILABLE");
                        }
                        a();
                        break;
                    case 1203:
                        if (f8.d()) {
                            f8.c("TxWifiProvider", "MSG_WIFI_BROADCAST_ONRECEIVE");
                        }
                        a7.this.a((Intent) message.obj);
                        break;
                    case 1204:
                        boolean zC = a7.this.c();
                        if (f8.d()) {
                            f8.c("TxWifiProvider", "wifi scan. interval:" + a7.this.l + ", success:" + zC);
                        }
                        if (a7.this.g != null && a7.this.l > 0) {
                            a7.this.g.removeMessages(1204);
                            a7.this.g.sendEmptyMessageDelayed(1204, a7.this.l);
                        }
                        break;
                }
            }
        }
    }

    public a7(v5 v5Var) {
        this.b = v5Var;
        this.f75c = v5Var.j();
        m8.a = 0L;
        this.d = new HashSet<>();
        this.j = new a();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (f8.d()) {
            f8.c("TxWifiProvider", "wifi broadcast onReceive");
        }
        a(1203, intent);
    }

    public final boolean c() {
        if (!p8.c(this.b) || n) {
            if (!f8.d()) {
                return false;
            }
            f8.b("TxWifiProvider", "wifi is disable");
            return false;
        }
        boolean zB = p8.b(this.f75c);
        if (f8.e()) {
            f8.d("WIFI", "fs:" + b5.a(zB));
        }
        return zB;
    }

    public final void d(List<ScanResult> list) {
        boolean z;
        if (a(list)) {
            k7 k7Var = new k7(list, System.currentTimeMillis(), p8.a(this.f75c));
            if (f8.d()) {
                f8.c("wifis", "notifyListener, wifiInfo: " + k7Var);
            }
            long j = 1000;
            long jElapsedRealtime = SystemClock.elapsedRealtime() / 1000;
            String strA = p8.a(this.b);
            k7Var.a(strA);
            long jMax = -1;
            try {
            } catch (Throwable unused) {
                if (f8.d()) {
                    f8.b("TxWifiProvider", "notify wifiInfo error");
                }
            }
            if ("{}".equals(strA)) {
                z = false;
            } else {
                String string = new JSONObject(strA).getString("mac");
                for (ScanResult scanResult : list) {
                    if (scanResult != null) {
                        long j2 = j;
                        if (string.equals(scanResult.BSSID.replace(":", ""))) {
                            z = true;
                            break;
                        } else {
                            jMax = Math.max((scanResult.timestamp / j2) / j2, jMax);
                            j = j2;
                        }
                    }
                }
                z = false;
            }
            k7Var.c(z);
            k7Var.b(z ? z : !"{}".equals(strA) && ((int) (jElapsedRealtime - jMax)) < 10);
            i2.a().a(k7Var);
            if (f8.d()) {
                f8.c("TxWifiProvider", "notifyListeners wifiInfo");
            }
        }
    }

    public void b() {
        synchronized (this.m) {
            if (this.a) {
                this.a = false;
                m8.a = 0L;
                try {
                    this.b.a.unregisterReceiver(this);
                    if (f8.d()) {
                        f8.b("TxWifiProvider", "unregisterReceiver success");
                    }
                } catch (Exception unused) {
                    if (f8.d()) {
                        f8.b("TxWifiProvider", "unregisterReceiver failed");
                    }
                }
                this.d = null;
                if (this.i != null) {
                    this.i.clear();
                }
                HashSet<String> hashSet = this.d;
                if (hashSet != null) {
                    hashSet.clear();
                }
                if (this.g != null) {
                    this.g.removeCallbacksAndMessages(null);
                    this.g = null;
                }
                if (f8.d()) {
                    f8.c("TxWifiProvider", "shutdown: state=[shutdown]");
                }
            }
        }
    }

    public static /* synthetic */ String a(a7 a7Var, Object obj) {
        String str = a7Var.k + obj;
        a7Var.k = str;
        return str;
    }

    public void a(Handler handler, Handler handler2, Handler handler3, boolean z) {
        synchronized (this.m) {
            if (this.a) {
                return;
            }
            this.a = true;
            m8.a = 0L;
            n = z;
            this.e = handler;
            this.f = handler3;
            if (this.g == null || this.g.getLooper() != handler.getLooper()) {
                if (this.g != null) {
                    this.g.removeCallbacksAndMessages(null);
                }
                if (handler != null) {
                    this.g = new b(handler.getLooper());
                }
            }
            handler2.post(this.j);
            if (!n) {
                a(0L);
            }
            if (f8.d()) {
                f8.c("TxWifiProvider", "startup: state=[start]");
            }
        }
    }

    public final boolean c(List<ScanResult> list) {
        HashSet<String> hashSet = this.d;
        if (hashSet == null || list == null || hashSet.size() != list.size()) {
            return false;
        }
        HashSet hashSet2 = new HashSet();
        for (ScanResult scanResult : list) {
            if (scanResult != null) {
                hashSet2.add(scanResult.BSSID + scanResult.level);
            }
        }
        return this.d.containsAll(hashSet2);
    }

    public void b(long j) {
        this.l = j;
    }

    public final void a(Intent intent) {
        if (intent == null) {
            return;
        }
        try {
            String action = intent.getAction();
            if (f8.d()) {
                f8.c("TxWifiProvider", "onWifiBroadcastReceive: " + action);
            }
            boolean zEquals = "android.net.wifi.WIFI_STATE_CHANGED".equals(action);
            boolean zEquals2 = "android.net.wifi.SCAN_RESULTS".equals(action);
            if (zEquals) {
                a(1201);
            }
            if (zEquals2 || zEquals) {
                try {
                    if (f8.d()) {
                        f8.b("TxWifiProvider", "begin getScanResult, isAvailableAction=" + zEquals2 + ",isStatusAction=" + zEquals);
                    }
                    this.h = p8.a(this.f75c, zEquals2);
                    if (f8.d()) {
                        f8.c("wifis", "onWifiBroadcastReceive, scanList: " + this.h.size());
                    }
                    if (f8.c()) {
                        b8.a("wr," + zEquals2 + "," + zEquals + "," + this.h.size());
                    }
                } catch (Throwable th) {
                    if (f8.d()) {
                        f8.a("TxWifiProvider", "get wifi scans error.", th);
                    }
                    this.h = null;
                }
                a(1202);
            }
        } catch (Throwable th2) {
            if (f8.d()) {
                f8.a("TxWifiProvider", "onReceive() error!", th2);
            }
        }
    }

    public final void b(List<ScanResult> list) {
        if (list != null && list.size() > 0) {
            if (p8.a) {
                if (f8.d()) {
                    f8.c("TxWifiProvider", "handleWifiUpdate,Permission_Denied");
                }
                p8.a = false;
                a();
            }
            boolean zC = c(list);
            if (f8.d()) {
                f8.c("wifis", "handleWifiUpdate isSame: " + zC);
            }
            if (!zC) {
                d(list);
                HashSet<String> hashSet = this.d;
                if (hashSet != null) {
                    hashSet.clear();
                    for (ScanResult scanResult : list) {
                        if (scanResult != null) {
                            this.d.add(scanResult.BSSID + scanResult.level);
                        }
                    }
                }
                if (f8.d()) {
                    f8.b("TxWifiProvider", "wifi list not same. update");
                    return;
                }
                return;
            }
            if (f8.d()) {
                f8.b("TxWifiProvider", "wifi list size, mac and rssi same. not update");
                return;
            }
            return;
        }
        if (f8.d()) {
            f8.c("TxWifiProvider", "handleWifiUpdate,scanList null or empty");
        }
        a();
    }

    public final void a(int i) {
        if (this.g != null) {
            n4.b(this.g, i);
        }
    }

    public final void a(int i, Object obj) {
        b bVar = this.g;
        if (bVar != null) {
            Message messageObtainMessage = bVar.obtainMessage();
            messageObtainMessage.what = i;
            messageObtainMessage.obj = obj;
            n4.a(bVar, messageObtainMessage);
        }
    }

    public void a(long j) {
        if (this.g != null) {
            this.g.sendEmptyMessageDelayed(1204, j);
        }
    }

    public static boolean a(Context context) {
        if (context == null) {
            return false;
        }
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            NetworkInfo networkInfo = connectivityManager == null ? null : connectivityManager.getNetworkInfo(1);
            return (networkInfo != null ? networkInfo.isConnected() : false) && !y4.a();
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("TxWifiProvider", "get wlan err", th);
            }
            return false;
        }
    }

    public final boolean a(List<ScanResult> list) {
        if (this.g != null && !b5.a((Collection) list)) {
            try {
                if (!p8.c(this.b)) {
                    Iterator<ScanResult> it = list.iterator();
                    long jMax = 0;
                    while (it.hasNext()) {
                        jMax = Math.max(it.next().timestamp, jMax);
                    }
                    long jElapsedRealtime = SystemClock.elapsedRealtime() - (jMax / 1000);
                    boolean z = jElapsedRealtime <= 60000;
                    try {
                        if (f8.e()) {
                            f8.d("WIFI", "wifi closed,list v=" + z + ",d_t=" + jElapsedRealtime + "ms");
                        }
                        if (f8.d()) {
                            f8.c("wifis", "checkScanListValid,wifi closed,list v=" + z + ",d_t=" + jElapsedRealtime + "msscanreuslt size: " + list);
                        }
                    } catch (Throwable unused) {
                    }
                    return z;
                }
                if (!f8.d()) {
                    return true;
                }
                f8.c("TxWifiProvider", "checkScanListValid,wifi not scannable!");
                return true;
            } catch (Throwable unused2) {
                return true;
            }
        }
        if (f8.d()) {
            f8.c("TxWifiProvider", "checkScanListValid,ScanResult invalid!");
        }
        return false;
    }

    public final void a() {
        if (f8.d()) {
            f8.c("TxWifiProvider#notifyStatus", "notifyStatus");
        }
        try {
            int iA = p8.a(this.f75c);
            int i = 1;
            if (iA == 3) {
                a(0L);
            } else if (iA == 1) {
                if (!p8.c(this.b)) {
                    if (this.i != null) {
                        this.i.clear();
                    }
                    if (this.e != null) {
                        if (f8.d()) {
                            f8.c("TxWifiProvider#notifyStatus", "wifi开关关闭，且alwaysScan关闭，清空wifi列表， send msg MSG_ID_CLEAR_WIFI(555)");
                        }
                        n4.b(this.e, 555);
                    }
                }
                i = 0;
            } else {
                i = -1;
            }
            try {
                if (Build.VERSION.SDK_INT >= 23) {
                    if (Settings.Secure.getInt(this.b.a.getContentResolver(), "location_mode") == 0) {
                        i = 5;
                    }
                }
            } catch (Throwable unused) {
            }
            if (f8.d()) {
                f8.c("TxWifiProvider#notifyStatus", "notifyStatus wifiProvider");
            }
            i2.a().a(new l2(12001, i));
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("TxWifiProvider#notifyStatus", "notifyStatus error!", th);
            }
        }
    }
}
