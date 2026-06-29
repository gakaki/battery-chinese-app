package c.t.m.g;

import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.telephony.CellInfo;
import android.telephony.CellLocation;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.util.LruCache;
import c.t.m.g.e7;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class a8 {
    public static boolean a = false;
    public static SharedPreferences b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final LruCache<String, String> f76c = new LruCache<>(30);

    public static boolean a(int i, int i2, int i3, long j) {
        return i >= 0 && i2 >= 0 && i3 > 0 && i3 < 65535 && j > 0 && j < 65535 && i2 != 0;
    }

    public static CellLocation b(v5 v5Var) {
        TelephonyManager telephonyManagerH = v5Var.h();
        if (telephonyManagerH != null) {
            try {
                CellLocation cellLocation = telephonyManagerH.getCellLocation();
                if (f8.d()) {
                    f8.c("Cells", "getCellLocation invoke");
                }
                return cellLocation;
            } catch (Exception e) {
                if (f8.d()) {
                    f8.a("CELL", "getCellLocation error.", e);
                }
            }
        }
        return CellLocation.getEmpty();
    }

    public static boolean b(int i, int i2, int i3, long j) {
        return (i < 0 || i2 < 0 || i3 <= 0 || i3 == Integer.MAX_VALUE || j == 268435455 || j == 2147483647L || j == 50594049 || j == 65535 || j <= 0 || j == 65535 || j <= 0) ? false : true;
    }

    public static boolean a(Context context) {
        return Settings.Global.getInt(context.getContentResolver(), "airplane_mode_on") == 1;
    }

    public static List<CellInfo> a(v5 v5Var) {
        try {
            List<CellInfo> allCellInfo = v5Var.h().getAllCellInfo();
            if (allCellInfo != null) {
                return allCellInfo;
            }
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("CELL", "getCellInfos error.", th);
            }
        }
        return new ArrayList();
    }

    public static int a(CellLocation cellLocation) {
        if (cellLocation instanceof CdmaCellLocation) {
            return ((CdmaCellLocation) cellLocation).getBaseStationId();
        }
        try {
            return ((GsmCellLocation) cellLocation).getCid();
        } catch (Exception unused) {
            return -1;
        }
    }

    public static boolean a(CellLocation cellLocation, CellLocation cellLocation2) {
        if (!i8.b(cellLocation, cellLocation2) && cellLocation.getClass() == cellLocation2.getClass()) {
            return cellLocation instanceof GsmCellLocation ? ((GsmCellLocation) cellLocation).getCid() == ((GsmCellLocation) cellLocation2).getCid() : (cellLocation instanceof CdmaCellLocation) && ((CdmaCellLocation) cellLocation).getBaseStationId() == ((CdmaCellLocation) cellLocation2).getBaseStationId();
        }
        return false;
    }

    public static int b(int i, SignalStrength signalStrength, SignalStrength signalStrength2) {
        try {
            if (b(i)) {
                return signalStrength.getGsmSignalStrength() - signalStrength2.getGsmSignalStrength();
            }
            if (a(i)) {
                return signalStrength.getCdmaDbm() - signalStrength2.getCdmaDbm();
            }
            return 0;
        } catch (Throwable unused) {
            return 0;
        }
    }

    public static boolean b(int i) {
        return i != e7.a.CDMA.ordinal();
    }

    public static boolean a(e7 e7Var) {
        if (i8.a(e7Var)) {
            return false;
        }
        if (a(e7Var.a.ordinal())) {
            return a(e7Var.b, e7Var.f105c, e7Var.d, e7Var.f);
        }
        return b(e7Var.b, e7Var.f105c, e7Var.d, e7Var.f);
    }

    public static boolean a(int i, SignalStrength signalStrength, SignalStrength signalStrength2) {
        if (signalStrength == null || signalStrength2 == null) {
            return true;
        }
        int iAbs = Math.abs(b(i, signalStrength, signalStrength2));
        return b(i) ? iAbs > 3 : a(i) && iAbs > 6;
    }

    public static boolean a(int i) {
        return i == e7.a.CDMA.ordinal();
    }

    /* JADX WARN: Removed duplicated region for block: B:49:0x015b A[Catch: all -> 0x0198, LOOP:1: B:47:0x0155->B:49:0x015b, LOOP_END, TryCatch #2 {all -> 0x0198, blocks: (B:8:0x000a, B:10:0x000e, B:11:0x0016, B:13:0x0021, B:16:0x0029, B:18:0x0042, B:20:0x004c, B:23:0x0051, B:26:0x005f, B:28:0x007b, B:46:0x0142, B:47:0x0155, B:49:0x015b, B:50:0x017e, B:42:0x0134, B:44:0x013a, B:29:0x0093, B:31:0x009f, B:33:0x00b7, B:34:0x00d9, B:37:0x00e6, B:39:0x00fc, B:40:0x0112), top: B:63:0x000a, inners: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static synchronized boolean a(java.lang.String r9, c.t.m.g.e7 r10) {
        /*
            Method dump skipped, instruction units count: 421
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.a8.a(java.lang.String, c.t.m.g.e7):boolean");
    }
}
