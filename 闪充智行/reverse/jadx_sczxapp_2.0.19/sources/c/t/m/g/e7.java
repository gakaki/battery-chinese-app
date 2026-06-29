package c.t.m.g;

import android.os.Build;
import android.os.SystemClock;
import android.telephony.CellIdentityCdma;
import android.telephony.CellIdentityGsm;
import android.telephony.CellIdentityLte;
import android.telephony.CellIdentityNr;
import android.telephony.CellIdentityWcdma;
import android.telephony.CellInfo;
import android.telephony.CellInfoCdma;
import android.telephony.CellInfoGsm;
import android.telephony.CellInfoLte;
import android.telephony.CellInfoNr;
import android.telephony.CellInfoWcdma;
import android.telephony.CellLocation;
import android.telephony.CellSignalStrengthNr;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import com.taobao.weex.el.parse.Operators;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e7 extends j2 {
    public int n;
    public boolean o;
    public List<e7> s;
    public a a = a.NONE;
    public int b = com.alipay.sdk.m.y.o.i;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f105c = 0;
    public int d = 0;
    public int e = 0;
    public long f = 0;
    public int g = 0;
    public int h = -88;
    public int i = 0;
    public int j = 0;
    public int k = 0;
    public int l = Integer.MAX_VALUE;
    public int m = Integer.MAX_VALUE;
    public long[] v = {65535, 268435455, 2147483647L, 50594049, 8, 10, 33, 0};
    public boolean r = false;
    public long p = System.currentTimeMillis();
    public long q = System.currentTimeMillis();
    public Set<String> t = new HashSet();
    public Set<String> u = new HashSet();

    /* JADX INFO: compiled from: TML */
    public enum a {
        NONE,
        GSM,
        CDMA,
        WCDMA,
        LTE,
        NR,
        TEMP6,
        TEMP7,
        NOSIM
    }

    public static int a(int i) {
        if (i < -40 || i > 40) {
            return -1;
        }
        return i;
    }

    @Override // c.t.m.g.j2
    public int a() {
        return 10003;
    }

    public boolean a(long j) {
        return System.currentTimeMillis() - this.p < j;
    }

    public boolean b(e7 e7Var) {
        if (e7Var == null) {
            return false;
        }
        return b().equals(e7Var.b());
    }

    public String c() {
        return "" + this.b + this.f105c + this.d + this.f;
    }

    public long d() {
        return this.q;
    }

    public List<e7> e() {
        if (this.s == null) {
            this.s = new ArrayList();
        }
        return this.s;
    }

    public int f() {
        return this.e;
    }

    public long g() {
        return this.p;
    }

    public boolean h() {
        int i;
        int i2;
        for (long j : this.v) {
            if (this.f == j) {
                return false;
            }
        }
        int i3 = this.b;
        return i3 >= 0 && (i = this.f105c) >= 0 && i3 != 535 && i != 535 && (i2 = this.d) >= 0 && i2 != Integer.MAX_VALUE && i2 != 25840 && this.f > 0;
    }

    public boolean i() {
        int i;
        int i2;
        if (this.a != a.CDMA) {
            return h();
        }
        int i3 = this.b;
        if (i3 < 0 || (i = this.f105c) < 0 || i3 == 535 || i == 535 || (i2 = this.d) < 0 || i2 == 65535) {
            return false;
        }
        long j = this.f;
        return j != 65535 && j > 0;
    }

    public boolean j() {
        return this.r;
    }

    public String k() {
        return this.b + "," + this.f105c + "," + this.d + "," + this.f + "," + this.e;
    }

    public String l() {
        return this.b + "," + this.f105c + "," + this.d + "," + this.f;
    }

    public String m() {
        try {
            JSONArray jSONArray = new JSONArray();
            jSONArray.put(c(this));
            Iterator<e7> it = e().iterator();
            while (it.hasNext()) {
                jSONArray.put(c(it.next()));
            }
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("tr", ((int) (System.currentTimeMillis() - this.p)) / 1000);
            jSONObject.put("cells", jSONArray);
            return jSONObject.toString();
        } catch (Throwable th) {
            if (!f8.d()) {
                return "";
            }
            f8.b("TxCellInfo", th.toString());
            return "";
        }
    }

    public String toString() {
        return "TxCellInfo [PhoneType=" + this.a + ", MCC=" + this.b + ", MNC=" + this.f105c + ", LAC=" + this.d + ", CID=" + this.f + ", RSSI=" + this.e + ", LAT=" + this.l + ", LNG=" + this.m + ", mTime=" + this.p + Operators.ARRAY_END_STR;
    }

    public static e7 a(e7 e7Var) {
        if (e7Var == null) {
            throw new IllegalArgumentException("cell info is null");
        }
        e7 e7Var2 = new e7();
        e7Var2.a = e7Var.a;
        e7Var2.b = e7Var.b;
        e7Var2.f105c = e7Var.f105c;
        e7Var2.d = e7Var.d;
        e7Var2.f = e7Var.f;
        e7Var2.e = e7Var.e;
        e7Var2.l = e7Var.l;
        e7Var2.m = e7Var.m;
        e7Var2.n = e7Var.n;
        e7Var2.p = e7Var.p;
        e7Var2.r = e7Var.r;
        e7Var2.i = e7Var.i;
        e7Var2.h = e7Var.h;
        e7Var2.j = e7Var.j;
        e7Var2.g = e7Var.g;
        e7Var2.k = e7Var.k;
        e7Var2.s = e7Var.s;
        e7Var2.t = e7Var.t;
        e7Var2.u = e7Var.u;
        e7Var2.o = e7Var.o;
        return e7Var2;
    }

    public void b(long j) {
        this.p = j;
    }

    public final JSONObject c(e7 e7Var) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("mcc", e7Var.b);
        jSONObject.put("mnc", e7Var.f105c);
        jSONObject.put("lac", e7Var.d);
        jSONObject.put("cellid", e7Var.f);
        jSONObject.put("rss", e7Var.e);
        jSONObject.put("pci", e7Var.i);
        jSONObject.put("ssrsrp", e7Var.h);
        jSONObject.put("csisinr", e7Var.g);
        jSONObject.put("earfcn", e7Var.j);
        jSONObject.put("rsrq", e7Var.k);
        jSONObject.put("networktype", e7Var.a.ordinal());
        jSONObject.put("src", e7Var.n);
        jSONObject.put("ts", ((int) (System.currentTimeMillis() - e7Var.p)) / 1000);
        return jSONObject;
    }

    public String b() {
        return "" + this.b + this.f105c + this.d + this.f + this.e;
    }

    public static e7 a(v5 v5Var, h7 h7Var, boolean z) {
        if (v5Var.m() && h7Var != null) {
            j7 j7Var = (j7) h7Var;
            if (r6.o) {
                f8.c("TxCellInfo", "newInstanceFromCellLocation," + j7Var);
            }
            if (z || !j7Var.f124c) {
                if (j7Var.a()) {
                    j7Var.f = a8.b(v5Var);
                    if (r6.o) {
                        f8.c("CellPrivcay", "getCellLocationQuietly from system");
                    }
                    j7Var.b = System.currentTimeMillis();
                }
            } else if (System.currentTimeMillis() - j7Var.b >= com.alipay.sdk.m.y.b.a) {
                j7Var.f = a8.b(v5Var);
                if (r6.o) {
                    f8.c("CellPrivcay", "getCellLocationQuietly from system， due to changed");
                }
                j7Var.b = System.currentTimeMillis();
            }
            if (j7Var.b()) {
                if (r6.o) {
                    f8.c("TxCellInfo", "newInstanceFromCellLocation,use cach");
                }
                return j7Var.d;
            }
            CellLocation cellLocation = j7Var.f;
            SignalStrength signalStrength = j7Var.g;
            if (cellLocation == null) {
                if (r6.o) {
                    f8.c("TxCellInfo", "newInstanceFromCellLocation,cellLocation is null");
                }
                return new e7();
            }
            if (r6.o) {
                f8.c("TxCellInfo", "newInstanceFromCellLocation,start to update cid");
            }
            TelephonyManager telephonyManagerH = v5Var.h();
            e7 e7Var = new e7();
            try {
                if (cellLocation instanceof CdmaCellLocation) {
                    CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) cellLocation;
                    e7Var.a = a.CDMA;
                    e7Var.a(telephonyManagerH, a.CDMA);
                    e7Var.f105c = cdmaCellLocation.getSystemId();
                    e7Var.d = cdmaCellLocation.getNetworkId();
                    e7Var.f = cdmaCellLocation.getBaseStationId();
                    if (r6.o) {
                        f8.c("CellPrivcay", "cellLocation getCid cdma");
                    }
                    e7Var.l = cdmaCellLocation.getBaseStationLatitude();
                    e7Var.m = cdmaCellLocation.getBaseStationLongitude();
                    if (signalStrength == null) {
                        e7Var.e = -1;
                    } else {
                        e7Var.e = signalStrength.getCdmaDbm();
                    }
                } else {
                    e7Var.a = a.GSM;
                    e7Var.a(telephonyManagerH, a.GSM);
                    e7Var.d = ((GsmCellLocation) cellLocation).getLac();
                    e7Var.f = r11.getCid();
                    if (r6.o) {
                        f8.c("CellPrivcay", "cellLocation getCid gsm");
                    }
                    if (signalStrength == null) {
                        e7Var.e = -1;
                    } else {
                        e7Var.e = (signalStrength.getGsmSignalStrength() * 2) - 113;
                    }
                }
            } catch (Throwable th) {
                u4.a("TxCellInfo", "", th);
            }
            if (e7Var.i()) {
                e7Var.r = true;
            }
            if (!s4.a().d(v5Var.a)) {
                e7Var.a = a.NOSIM;
            }
            e7Var.t.add(e7Var.b());
            e7Var.u.add(e7Var.c());
            e7Var.n = 1;
            a8.a("pref_cell_loc_new", e7Var);
            j7Var.d = e7Var;
            j7Var.e = System.currentTimeMillis();
            return e7Var;
        }
        return new e7();
    }

    public static e7 a(v5 v5Var, CellInfo cellInfo) {
        if (r6.o) {
            f8.c("TxCellInfo", "newInstance, info: ");
        }
        if (b5.a(cellInfo, v5Var)) {
            if (r6.o) {
                f8.c("TxCellInfo", "newInstance, info: hasNullObject");
            }
            return new e7();
        }
        TelephonyManager telephonyManagerH = v5Var.h();
        e7 e7Var = new e7();
        try {
            if (cellInfo instanceof CellInfoCdma) {
                CellInfoCdma cellInfoCdma = (CellInfoCdma) cellInfo;
                CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
                e7Var.a = a.CDMA;
                e7Var.a(telephonyManagerH, a.CDMA);
                e7Var.f105c = cellIdentity.getSystemId();
                e7Var.d = cellIdentity.getNetworkId();
                e7Var.f = cellIdentity.getBasestationId();
                if (r6.o) {
                    f8.c("CellPrivcay", "getcid, cdma: ");
                }
                e7Var.l = cellIdentity.getLatitude();
                e7Var.m = cellIdentity.getLongitude();
                e7Var.e = a(a.CDMA, cellInfoCdma.getCellSignalStrength().getDbm());
                if (r6.o) {
                    f8.c("TxCellInfo", "getcid, cdmaInfo celltimestamp: " + cellInfoCdma.getTimestampMillis());
                }
            } else if (cellInfo instanceof CellInfoGsm) {
                CellInfoGsm cellInfoGsm = (CellInfoGsm) cellInfo;
                e7Var.a = a.GSM;
                CellIdentityGsm cellIdentity2 = cellInfoGsm.getCellIdentity();
                e7Var.d = cellIdentity2.getLac();
                e7Var.f = cellIdentity2.getCid();
                if (r6.o) {
                    f8.c("CellPrivcay", "getcid, gsm: ");
                }
                e7Var.b = cellIdentity2.getMcc();
                e7Var.f105c = cellIdentity2.getMnc();
                e7Var.e = a(a.GSM, cellInfoGsm.getCellSignalStrength().getDbm());
                if (r6.o) {
                    f8.c("TxCellInfo", "getcid, gsmInfo celltimestamp: " + cellInfoGsm.getTimestampMillis());
                }
            } else if (cellInfo instanceof CellInfoWcdma) {
                CellInfoWcdma cellInfoWcdma = (CellInfoWcdma) cellInfo;
                e7Var.a = a.WCDMA;
                CellIdentityWcdma cellIdentity3 = cellInfoWcdma.getCellIdentity();
                e7Var.d = cellIdentity3.getLac();
                e7Var.f = cellIdentity3.getCid();
                if (r6.o) {
                    f8.c("CellPrivcay", "getcid, wcdma: ");
                }
                e7Var.b = cellIdentity3.getMcc();
                e7Var.f105c = cellIdentity3.getMnc();
                e7Var.e = a(a.WCDMA, cellInfoWcdma.getCellSignalStrength().getDbm());
                if (r6.o) {
                    f8.c("TxCellInfo", "getcid, wcdma celltimestamp: " + cellInfoWcdma.getTimestampMillis());
                }
            } else if (cellInfo instanceof CellInfoLte) {
                CellInfoLte cellInfoLte = (CellInfoLte) cellInfo;
                e7Var.a = a.LTE;
                CellIdentityLte cellIdentity4 = cellInfoLte.getCellIdentity();
                e7Var.i = cellIdentity4.getPci();
                if (Build.VERSION.SDK_INT >= 24) {
                    e7Var.j = cellIdentity4.getEarfcn();
                }
                e7Var.d = cellIdentity4.getTac();
                e7Var.f = cellIdentity4.getCi();
                if (r6.o) {
                    f8.c("CellPrivcay", "getcid, lte: ");
                }
                e7Var.b = cellIdentity4.getMcc();
                e7Var.f105c = cellIdentity4.getMnc();
                e7Var.e = a(a.LTE, cellInfoLte.getCellSignalStrength().getDbm());
                if (Build.VERSION.SDK_INT >= 26) {
                    e7Var.h = a(a.LTE, cellInfoLte.getCellSignalStrength().getRsrp());
                    e7Var.g = a(cellInfoLte.getCellSignalStrength().getRssnr());
                    e7Var.k = cellInfoLte.getCellSignalStrength().getRsrq();
                }
                if (r6.o) {
                    f8.c("TxCellInfo", "getcid, lte celltimestamp: " + cellInfoLte.getTimestampMillis());
                }
            } else if (e7$$ExternalSyntheticApiModelOutline0.m325m((Object) cellInfo)) {
                CellInfoNr cellInfoNrM302m = e7$$ExternalSyntheticApiModelOutline0.m302m((Object) cellInfo);
                e7Var.a = a.NR;
                CellIdentityNr cellIdentityNrM301m = e7$$ExternalSyntheticApiModelOutline0.m301m((Object) cellInfoNrM302m.getCellIdentity());
                e7Var.f105c = Integer.parseInt(cellIdentityNrM301m.getMncString());
                e7Var.b = Integer.parseInt(cellIdentityNrM301m.getMccString());
                e7Var.d = a(cellIdentityNrM301m);
                e7Var.f = cellIdentityNrM301m.getNci();
                if (r6.o) {
                    f8.c("CellPrivcay", "getcid, nr: ");
                }
                e7Var.i = cellIdentityNrM301m.getPci();
                e7Var.j = cellIdentityNrM301m.getNrarfcn();
                CellSignalStrengthNr cellSignalStrengthNrM304m = e7$$ExternalSyntheticApiModelOutline0.m304m((Object) cellInfoNrM302m.getCellSignalStrength());
                e7Var.e = a(a.NR, cellSignalStrengthNrM304m.getDbm());
                e7Var.h = a(a.NR, cellSignalStrengthNrM304m.getSsRsrp());
                e7Var.g = a(cellSignalStrengthNrM304m.getCsiSinr());
                e7Var.k = cellSignalStrengthNrM304m.getSsRsrq();
                if (r6.o) {
                    f8.c("TxCellInfo", "getcid, nr celltimestamp: " + cellInfoNrM302m.getTimestampMillis() + ",sysTicktime = " + SystemClock.elapsedRealtime() + ",interval:" + (SystemClock.elapsedRealtime() - cellInfoNrM302m.getTimestampMillis()));
                }
            }
        } catch (Throwable th) {
            u4.a("TxCellInfo", "", th);
        }
        if (!s4.a().d(v5Var.a)) {
            e7Var.a = a.NOSIM;
        }
        if (e7Var.i()) {
            e7Var.r = true;
        }
        e7Var.t.add(e7Var.b());
        e7Var.u.add(e7Var.c());
        e7Var.n = 0;
        return e7Var;
    }

    public static int a(CellIdentityNr cellIdentityNr) {
        Integer num;
        if (cellIdentityNr == null) {
            return Integer.MAX_VALUE;
        }
        int tac = cellIdentityNr.getTac();
        if (tac >= 0 && tac != Integer.MAX_VALUE) {
            return tac;
        }
        try {
            Method method = cellIdentityNr.getClass().getMethod("getHwTac", null);
            if (method == null || (num = (Integer) method.invoke(cellIdentityNr, null)) == null) {
                return tac;
            }
            tac = num.intValue();
            u4.c("TxCellInfo", "getHwTac " + tac);
            return tac;
        } catch (Throwable unused) {
            u4.c("TxCellInfo", "getHwTac failed");
            return tac;
        }
    }

    public static int a(a aVar, int i) {
        if (aVar == a.NR) {
            if (i < -156 || i > -44) {
                return -1;
            }
        } else if (i < -140 || i > -40) {
            return -1;
        }
        return i;
    }

    public static e7 a(v5 v5Var, h7 h7Var) {
        if (r6.o) {
            f8.c("TxCellInfo", "newInstanceFromCellInfos, infos: " + h7Var);
        }
        if (r6.o) {
            f8.c("CellPrivcay", "newInstanceFromCellInfos： systemCell.isFromListenChanged: " + h7Var.f124c);
        }
        if (v5Var != null && h7Var != null) {
            i7 i7Var = (i7) h7Var;
            if (r6.o) {
                f8.c("TxCellInfo", "systemCellInfo," + i7Var);
            }
            if (!i7Var.f124c) {
                if (i7Var.a()) {
                    i7Var.f = a8.a(v5Var);
                    if (r6.o) {
                        f8.c("CellPrivcay", "newInstanceFromCellInfo from systems getCellInfosQuietly");
                    }
                    i7Var.b = System.currentTimeMillis();
                } else if (r6.o) {
                    f8.c("CellPrivcay", "newInstanceFromCellInfos, cellinfo has not expired, not need get from system");
                }
            } else if (r6.o) {
                f8.c("CellPrivcay", "newInstanceFromCellInfos, cell is already update, not need get from system");
            }
            if (i7Var.b()) {
                if (r6.o) {
                    f8.c("CellPrivcay", "newInstanceFromCellInfos, use cach cellinfo");
                }
                return i7Var.d;
            }
            List<CellInfo> list = i7Var.f;
            if (list != null && list.size() != 0) {
                if (r6.o) {
                    f8.c("TxCellInfo", "newInstanceFromCellInfos,start to update cid");
                }
                if (r6.o) {
                    f8.c("CellPrivcay", "newInstanceFromCellInfos, force build txcellinfo");
                }
                ArrayList arrayList = new ArrayList();
                e7 e7Var = new e7();
                boolean z = true;
                for (CellInfo cellInfo : list) {
                    if (cellInfo != null && cellInfo.isRegistered()) {
                        e7 e7VarA = a(v5Var, cellInfo);
                        a8.a("pref_cell_info_new", e7VarA);
                        if (e7VarA.i()) {
                            e7Var.r = true;
                            if (z) {
                                e7Var = e7VarA;
                                z = false;
                            } else if (!e7Var.u.contains(e7VarA.c())) {
                                e7Var.t.add(e7VarA.b());
                                e7Var.u.add(e7VarA.c());
                                arrayList.add(e7VarA);
                            }
                        } else {
                            u4.d("Cells", "invalid!" + e7VarA.k());
                        }
                    }
                }
                e7Var.s = arrayList;
                e7Var.n = 0;
                i7Var.d = e7Var;
                i7Var.e = System.currentTimeMillis();
                if (r6.o) {
                    f8.c("CellPrivcay", "newInstanceFromCellInfos, build a new txcellinfo");
                }
                return e7Var;
            }
            if (r6.o) {
                f8.c("CellPrivcay", "newInstanceFromCellInfos, system cellinfo size 0");
            }
            return new e7();
        }
        if (r6.o) {
            f8.c("CellPrivcay", "newInstanceFromCellInfos return empty cell");
        }
        return new e7();
    }

    public final void a(TelephonyManager telephonyManager, a aVar) {
        String networkOperator = telephonyManager.getNetworkOperator();
        u4.a("TxCellInfo", "MCCMNC:" + networkOperator);
        int i = com.alipay.sdk.m.y.o.i;
        if (networkOperator != null && networkOperator.length() >= 5) {
            try {
                int i2 = Integer.parseInt(networkOperator.substring(0, 3));
                try {
                    int i3 = Integer.parseInt(networkOperator.substring(3, 5));
                    boolean z = i2 == 460 && i3 == 3;
                    if (z) {
                        try {
                            if (aVar != a.CDMA && networkOperator.length() == 11) {
                                i3 = Integer.parseInt(networkOperator.substring(9, 11));
                            }
                        } catch (Throwable th) {
                            th = th;
                            i = i3;
                            i = i2;
                            u4.a("TxCellInfo", networkOperator + th.toString());
                        }
                    }
                    i = z ? 0 : i3;
                    i = i2;
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        }
        if (i <= 0 || i < 0) {
            return;
        }
        this.b = i;
        this.f105c = i;
    }
}
