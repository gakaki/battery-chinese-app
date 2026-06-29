package c.t.m.g;

import android.net.wifi.ScanResult;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b7 {
    public static final List<String> a;

    static {
        ArrayList arrayList = new ArrayList();
        a = arrayList;
        arrayList.add("mobile");
        arrayList.add("16wifi");
        arrayList.add("cmcc");
        arrayList.add("360wifi");
        arrayList.add("androidap");
        arrayList.add("htcphone");
        arrayList.add("xiaomi");
        arrayList.add("lenovo");
        arrayList.add("macbook");
    }

    public static void a(List<ScanResult> list) {
        HashSet hashSet = new HashSet();
        Iterator<ScanResult> it = list.iterator();
        while (it.hasNext()) {
            ScanResult next = it.next();
            if (next != null) {
                String str = next.BSSID;
                if (str == null || str.equals("000000000000") || str.equals("00-00-00-00-00-00") || str.equals(com.alipay.sdk.m.y.c.a) || str.equals("02:00:00:00:00:00")) {
                    it.remove();
                } else if (hashSet.contains(str)) {
                    it.remove();
                } else {
                    hashSet.add(str);
                }
            }
        }
    }
}
