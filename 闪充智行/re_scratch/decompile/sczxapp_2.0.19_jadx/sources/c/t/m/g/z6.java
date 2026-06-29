package c.t.m.g;

import android.net.wifi.ScanResult;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class z6 {
    public static boolean a(List<ScanResult> list, List<ScanResult> list2) {
        if (list != null && list2 != null) {
            int size = list.size();
            int size2 = list2.size();
            if (size == 0 && size2 == 0) {
                return true;
            }
            if (size != 0 && size2 != 0) {
                if (list.size() > list2.size()) {
                    list2 = list;
                    list = list2;
                }
                int i = 0;
                for (ScanResult scanResult : list) {
                    Iterator<ScanResult> it = list2.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        if (it.next().BSSID.equals(scanResult.BSSID)) {
                            i++;
                            break;
                        }
                    }
                }
                int i2 = size2 + size;
                z = ((double) (i * 2)) < ((double) i2) * 0.85d || i < 13;
                if (f8.d()) {
                    f8.c("TxWifiChange", "isDiffrent:c=" + size + ",k=" + i + ",f=" + i2 + ",fun_r=0.85,s=" + z);
                }
            }
        }
        return z;
    }
}
