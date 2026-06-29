package c.t.m.g;

import android.net.wifi.ScanResult;
import android.os.SystemClock;
import com.tencent.map.geolocation.util.SoUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g7 {
    public static long f;
    public final k7 a;
    public final e7 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f7 f120c;
    public final List<d7> d;
    public final List<e7> e;

    public g7(k7 k7Var, e7 e7Var, f7 f7Var, List<d7> list, List<e7> list2) {
        this.a = k7Var;
        this.b = e7Var;
        this.f120c = f7Var;
        this.d = list;
        this.e = list2;
    }

    public k7 a() {
        return this.a;
    }

    public boolean b() {
        return this.f120c != null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0068  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0069 A[Catch: all -> 0x03ee, TryCatch #5 {all -> 0x03ee, blocks: (B:15:0x002e, B:18:0x0044, B:21:0x004f, B:31:0x006b, B:30:0x0069, B:19:0x0049, B:24:0x005a, B:26:0x0060, B:10:0x001e, B:14:0x0027), top: B:149:0x001e, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0087  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x008a  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x009d A[Catch: all -> 0x03ec, TRY_ENTER, TryCatch #4 {all -> 0x03ec, blocks: (B:36:0x008c, B:39:0x009d, B:40:0x00a1, B:42:0x00a7, B:44:0x00b9, B:45:0x00bc, B:46:0x00c6, B:49:0x00cf, B:51:0x00db, B:53:0x00e5, B:55:0x0101, B:56:0x011f, B:93:0x0211, B:96:0x0219, B:98:0x021f, B:99:0x0225, B:102:0x0241, B:104:0x0250, B:106:0x02b4, B:107:0x02ca, B:109:0x02d4, B:111:0x02f1, B:113:0x0314, B:115:0x038f, B:116:0x03a3, B:118:0x03a9, B:119:0x03b5, B:121:0x03bb, B:122:0x03c7, B:124:0x03cd, B:125:0x03d9, B:127:0x03df, B:112:0x0303, B:90:0x0204, B:92:0x020a, B:77:0x01af, B:79:0x01b5, B:80:0x01cd, B:82:0x01d3, B:84:0x01d9, B:86:0x01e0, B:87:0x01e4), top: B:147:0x008c, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00ce A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00cf A[Catch: all -> 0x03ec, TryCatch #4 {all -> 0x03ec, blocks: (B:36:0x008c, B:39:0x009d, B:40:0x00a1, B:42:0x00a7, B:44:0x00b9, B:45:0x00bc, B:46:0x00c6, B:49:0x00cf, B:51:0x00db, B:53:0x00e5, B:55:0x0101, B:56:0x011f, B:93:0x0211, B:96:0x0219, B:98:0x021f, B:99:0x0225, B:102:0x0241, B:104:0x0250, B:106:0x02b4, B:107:0x02ca, B:109:0x02d4, B:111:0x02f1, B:113:0x0314, B:115:0x038f, B:116:0x03a3, B:118:0x03a9, B:119:0x03b5, B:121:0x03bb, B:122:0x03c7, B:124:0x03cd, B:125:0x03d9, B:127:0x03df, B:112:0x0303, B:90:0x0204, B:92:0x020a, B:77:0x01af, B:79:0x01b5, B:80:0x01cd, B:82:0x01d3, B:84:0x01d9, B:86:0x01e0, B:87:0x01e4), top: B:147:0x008c, inners: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String a(int r28, int r29, java.lang.String r30, c.t.m.g.v5 r31, boolean r32, boolean r33, boolean r34) {
        /*
            Method dump skipped, instruction units count: 1027
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.g7.a(int, int, java.lang.String, c.t.m.g.v5, boolean, boolean, boolean):java.lang.String");
    }

    public final k7 b(k7 k7Var) {
        List<ScanResult> listB;
        if (f8.d()) {
            f8.b("TxHybridInfo", "wifiSortNative start");
        }
        if (k7Var == null || (listB = k7Var.b()) == null || listB.size() == 0) {
            return null;
        }
        int[] iArr = new int[listB.size()];
        int[] iArr2 = new int[listB.size()];
        for (int i = 0; i < listB.size(); i++) {
            iArr[i] = listB.get(i).level;
            iArr2[i] = (int) ((SystemClock.elapsedRealtime() / 1000) - ((listB.get(i).timestamp / 1000) / 1000));
        }
        int[] iArrFun_s = SoUtils.fun_s(iArr, iArr2, listB.size(), true);
        ArrayList arrayList = new ArrayList();
        for (int i2 : iArrFun_s) {
            arrayList.add(listB.get(i2));
        }
        return new k7(arrayList, k7Var.f(), k7Var.g());
    }

    public final k7 a(k7 k7Var) {
        ArrayList arrayList = new ArrayList(k7Var.b());
        Collections.sort(arrayList, p8.g);
        return new k7(arrayList, k7Var.f(), k7Var.g());
    }

    public String a(int i, String str, v5 v5Var, boolean z, boolean z2, boolean z3) {
        return a(i, 0, str, v5Var, z, z2, z3);
    }
}
