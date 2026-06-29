package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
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
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import com.amap.api.col.p0003l.jd;
import com.amap.api.col.p0003l.kl;
import com.amap.api.col.p0003l.km;
import com.amap.api.col.p0003l.kn;
import com.amap.api.col.p0003l.ko;
import com.amap.api.col.p0003l.kp;
import com.autonavi.amap.mapcore.tools.GlMapUtil;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: CgiManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class e {
    TelephonyManager b;
    SignalStrength d;
    private Context h;
    private c m;
    private TelephonyManager.CellInfoCallback q;
    private com.autonavi.aps.amapapi.c u;
    private boolean i = false;
    private boolean j = false;
    ArrayList<d> a = new ArrayList<>();
    private String k = null;
    private ArrayList<d> l = new ArrayList<>();
    private long n = 0;
    PhoneStateListener c = null;
    private boolean o = false;
    private Object p = new Object();
    private boolean r = false;
    boolean e = false;
    StringBuilder f = null;
    private String s = null;
    private String t = null;
    String g = null;

    public static boolean a(int i) {
        return i > 0 && i <= 15;
    }

    private static int b(int i) {
        return (i * 2) - 113;
    }

    static /* synthetic */ boolean b(e eVar) {
        eVar.r = true;
        return true;
    }

    public final List<kl> a() {
        ArrayList arrayList = new ArrayList();
        List<CellInfo> allCellInfo = this.b.getAllCellInfo();
        if (Build.VERSION.SDK_INT >= 17 && allCellInfo != null) {
            for (CellInfo cellInfo : allCellInfo) {
                if (cellInfo instanceof CellInfoCdma) {
                    CellInfoCdma cellInfoCdma = (CellInfoCdma) cellInfo;
                    CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
                    km kmVar = new km(cellInfo.isRegistered(), true);
                    kmVar.m = cellIdentity.getLatitude();
                    kmVar.n = cellIdentity.getLongitude();
                    kmVar.j = cellIdentity.getSystemId();
                    kmVar.k = cellIdentity.getNetworkId();
                    kmVar.l = cellIdentity.getBasestationId();
                    kmVar.d = cellInfoCdma.getCellSignalStrength().getAsuLevel();
                    kmVar.c = cellInfoCdma.getCellSignalStrength().getCdmaDbm();
                    arrayList.add(kmVar);
                } else if (cellInfo instanceof CellInfoGsm) {
                    CellInfoGsm cellInfoGsm = (CellInfoGsm) cellInfo;
                    CellIdentityGsm cellIdentity2 = cellInfoGsm.getCellIdentity();
                    kn knVar = new kn(cellInfo.isRegistered(), true);
                    knVar.a = String.valueOf(cellIdentity2.getMcc());
                    knVar.b = String.valueOf(cellIdentity2.getMnc());
                    knVar.j = cellIdentity2.getLac();
                    knVar.k = cellIdentity2.getCid();
                    knVar.c = cellInfoGsm.getCellSignalStrength().getDbm();
                    knVar.d = cellInfoGsm.getCellSignalStrength().getAsuLevel();
                    if (Build.VERSION.SDK_INT >= 24) {
                        knVar.m = cellIdentity2.getArfcn();
                        knVar.n = cellIdentity2.getBsic();
                    }
                    arrayList.add(knVar);
                } else if (cellInfo instanceof CellInfoLte) {
                    CellInfoLte cellInfoLte = (CellInfoLte) cellInfo;
                    CellIdentityLte cellIdentity3 = cellInfoLte.getCellIdentity();
                    ko koVar = new ko(cellInfo.isRegistered());
                    koVar.a = String.valueOf(cellIdentity3.getMcc());
                    koVar.b = String.valueOf(cellIdentity3.getMnc());
                    koVar.l = cellIdentity3.getPci();
                    koVar.d = cellInfoLte.getCellSignalStrength().getAsuLevel();
                    koVar.k = cellIdentity3.getCi();
                    koVar.j = cellIdentity3.getTac();
                    koVar.n = cellInfoLte.getCellSignalStrength().getTimingAdvance();
                    koVar.c = cellInfoLte.getCellSignalStrength().getDbm();
                    if (Build.VERSION.SDK_INT >= 24) {
                        koVar.m = cellIdentity3.getEarfcn();
                    }
                    arrayList.add(koVar);
                } else if (Build.VERSION.SDK_INT >= 18 && (cellInfo instanceof CellInfoWcdma)) {
                    CellInfoWcdma cellInfoWcdma = (CellInfoWcdma) cellInfo;
                    CellIdentityWcdma cellIdentity4 = cellInfoWcdma.getCellIdentity();
                    kp kpVar = new kp(cellInfo.isRegistered(), true);
                    kpVar.a = String.valueOf(cellIdentity4.getMcc());
                    kpVar.b = String.valueOf(cellIdentity4.getMnc());
                    kpVar.j = cellIdentity4.getLac();
                    kpVar.k = cellIdentity4.getCid();
                    kpVar.l = cellIdentity4.getPsc();
                    kpVar.d = cellInfoWcdma.getCellSignalStrength().getAsuLevel();
                    kpVar.c = cellInfoWcdma.getCellSignalStrength().getDbm();
                    if (Build.VERSION.SDK_INT >= 24) {
                        kpVar.m = cellIdentity4.getUarfcn();
                    }
                    arrayList.add(kpVar);
                }
            }
        }
        return arrayList;
    }

    public final void a(boolean z, boolean z2) {
        try {
            this.e = com.autonavi.aps.amapapi.utils.i.a(this.h);
            if (s()) {
                b(z, z2);
                a(t());
                a(u());
            }
            if (this.e) {
                j();
            }
        } catch (SecurityException e) {
            this.g = e.getMessage();
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "CgiManager", "refresh");
        }
    }

    private void o() {
        if (this.b == null) {
            return;
        }
        p();
    }

    public final void b() {
        boolean z = false;
        try {
            if (Build.VERSION.SDK_INT >= 31) {
                String str = this.h.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0 ? "hasFineLocPerm" : "hasNoFineLocPerm";
                String str2 = this.h.checkSelfPermission("android.permission.READ_PHONE_STATE") == 0 ? "hasReadPhoneStatePerm" : "hasNoReadPhoneStatePerm";
                boolean z2 = true;
                if (!TextUtils.isEmpty(this.t) && !this.t.equals(str)) {
                    z = true;
                }
                if (TextUtils.isEmpty(this.s) || this.s.equals(str2)) {
                    z2 = z;
                }
                if (z2) {
                    p();
                }
            }
        } catch (Throwable unused) {
        }
    }

    private void p() {
        try {
            if (this.c == null) {
                this.c = new b();
            }
            int i = GlMapUtil.DEVICE_DISPLAY_DPI_HIGH;
            String str = "hasFineLocPerm";
            if (Build.VERSION.SDK_INT < 31) {
                i = 336;
            } else if (this.h.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0) {
                this.t = "hasFineLocPerm";
                i = 336;
            } else {
                this.t = "hasNoFineLocPerm";
            }
            if (Build.VERSION.SDK_INT >= 17) {
                if (Build.VERSION.SDK_INT >= 31) {
                    boolean z = true;
                    boolean z2 = this.h.checkSelfPermission("android.permission.READ_PHONE_STATE") == 0;
                    if (this.h.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") != 0) {
                        z = false;
                    }
                    if (z2 && z) {
                        i |= 1024;
                    }
                    this.s = z2 ? "hasReadPhoneStatePerm" : "hasNoReadPhoneStatePerm";
                    if (!z) {
                        str = "hasNoFineLocPerm";
                    }
                    this.t = str;
                    StringBuilder sb = new StringBuilder("CgiManager | mLFLPerm = ");
                    sb.append(this.t);
                    sb.append(";mLRPSPerm = ");
                    sb.append(this.s);
                } else {
                    i |= 1024;
                }
            }
            if (this.c != null) {
                this.b.listen(this.c, i);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public e(Context context, Handler handler) {
        this.b = null;
        this.m = null;
        this.h = context;
        if (this.b == null) {
            this.b = (TelephonyManager) com.autonavi.aps.amapapi.utils.i.a(context, "phone");
        }
        o();
        c cVar = new c(context, "cellAge", handler);
        this.m = cVar;
        cVar.a();
    }

    public final synchronized ArrayList<d> c() {
        ArrayList<d> arrayList;
        arrayList = new ArrayList<>();
        if (this.a != null) {
            Iterator<d> it = this.a.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().clone());
            }
        }
        return arrayList;
    }

    public final synchronized ArrayList<d> d() {
        ArrayList<d> arrayList;
        arrayList = new ArrayList<>();
        if (this.l != null) {
            Iterator<d> it = this.l.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().clone());
            }
        }
        return arrayList;
    }

    public final synchronized d e() {
        if (this.e) {
            return null;
        }
        ArrayList<d> arrayList = this.a;
        if (arrayList.size() <= 0) {
            return null;
        }
        return arrayList.get(0).clone();
    }

    public final synchronized d f() {
        if (this.e) {
            return null;
        }
        ArrayList<d> arrayList = this.l;
        if (arrayList.size() <= 0) {
            return null;
        }
        for (d dVar : arrayList) {
            if (dVar.n) {
                return dVar.clone();
            }
        }
        return arrayList.get(0).clone();
    }

    public final int g() {
        return q() | (this.i ? 4 : 0) | (this.j ? 8 : 0);
    }

    private int q() {
        d dVarE = e();
        if (dVarE != null) {
            return dVarE.l;
        }
        return 0;
    }

    public final int h() {
        return q() & 3;
    }

    private CellLocation r() {
        TelephonyManager telephonyManager = this.b;
        if (telephonyManager != null) {
            try {
                CellLocation cellLocation = telephonyManager.getCellLocation();
                this.g = null;
                return cellLocation;
            } catch (SecurityException e) {
                this.g = e.getMessage();
            } catch (Throwable th) {
                this.g = null;
                com.autonavi.aps.amapapi.utils.b.a(th, "CgiManager", "getCellLocation");
            }
        }
        return null;
    }

    public final TelephonyManager i() {
        return this.b;
    }

    private boolean s() {
        return !this.e && com.autonavi.aps.amapapi.utils.i.b() - this.n >= 45000;
    }

    public final void a(boolean z) {
        PhoneStateListener phoneStateListener;
        this.m.a(z);
        this.n = 0L;
        synchronized (this.p) {
            this.o = true;
        }
        TelephonyManager telephonyManager = this.b;
        if (telephonyManager != null && (phoneStateListener = this.c) != null) {
            try {
                telephonyManager.listen(phoneStateListener, 0);
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "CgiManager", "destroy");
            }
        }
        this.c = null;
        this.d = null;
        this.b = null;
    }

    /* JADX INFO: compiled from: CgiManager.java */
    class a extends TelephonyManager.CellInfoCallback {
        a() {
        }

        @Override // android.telephony.TelephonyManager.CellInfoCallback
        public final void onCellInfo(List<CellInfo> list) {
            try {
                if (com.autonavi.aps.amapapi.utils.i.b() - e.this.n < 500) {
                    return;
                }
                e.b(e.this);
                e.this.a(e.this.t());
                e.this.a(list);
                e.this.n = com.autonavi.aps.amapapi.utils.i.b();
            } catch (SecurityException e) {
                e.this.g = e.getMessage();
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "Cgi", "cellInfo");
            }
        }
    }

    private void b(boolean z, boolean z2) {
        if (!this.e && this.b != null && Build.VERSION.SDK_INT >= 29 && this.h.getApplicationInfo().targetSdkVersion >= 29) {
            if (this.q == null) {
                this.q = new a();
            }
            this.b.requestCellInfoUpdate(jd.a().d(), this.q);
            if (z2 || z) {
                for (int i = 0; !this.r && i < 20; i++) {
                    try {
                        Thread.sleep(5L);
                    } catch (Throwable unused) {
                    }
                }
            }
        }
        this.j = false;
        TelephonyManager telephonyManager = this.b;
        if (telephonyManager != null) {
            String networkOperator = telephonyManager.getNetworkOperator();
            this.k = networkOperator;
            if (!TextUtils.isEmpty(networkOperator)) {
                this.j = true;
            }
        }
        this.n = com.autonavi.aps.amapapi.utils.i.b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CellLocation t() {
        if (this.b == null) {
            return null;
        }
        return r();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(CellLocation cellLocation) {
        String[] strArrA = com.autonavi.aps.amapapi.utils.i.a(this.b);
        this.a.clear();
        if (cellLocation instanceof GsmCellLocation) {
            GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
            d dVar = new d(1, true);
            dVar.a = com.autonavi.aps.amapapi.utils.i.e(strArrA[0]);
            dVar.b = com.autonavi.aps.amapapi.utils.i.e(strArrA[1]);
            dVar.c = gsmCellLocation.getLac();
            dVar.d = gsmCellLocation.getCid();
            if (this.d != null) {
                int gsmSignalStrength = this.d.getGsmSignalStrength();
                dVar.s = gsmSignalStrength == 99 ? Integer.MAX_VALUE : b(gsmSignalStrength);
            }
            dVar.r = false;
            this.m.a(dVar);
            this.a.add(dVar);
            return;
        }
        if (cellLocation instanceof CdmaCellLocation) {
            CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) cellLocation;
            d dVar2 = new d(2, true);
            dVar2.a = Integer.parseInt(strArrA[0]);
            dVar2.b = Integer.parseInt(strArrA[1]);
            dVar2.f = cdmaCellLocation.getBaseStationLatitude();
            dVar2.g = cdmaCellLocation.getBaseStationLongitude();
            dVar2.h = cdmaCellLocation.getSystemId();
            dVar2.i = cdmaCellLocation.getNetworkId();
            dVar2.j = cdmaCellLocation.getBaseStationId();
            if (this.d != null) {
                dVar2.s = this.d.getCdmaDbm();
            }
            dVar2.r = false;
            this.m.a(dVar2);
            this.a.add(dVar2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<CellInfo> u() {
        List<CellInfo> allCellInfo;
        try {
            if (com.autonavi.aps.amapapi.utils.i.c() < 18 || this.b == null) {
                return null;
            }
            try {
                allCellInfo = this.b.getAllCellInfo();
                try {
                    this.g = null;
                } catch (SecurityException e) {
                    e = e;
                    this.g = e.getMessage();
                }
            } catch (SecurityException e2) {
                e = e2;
                allCellInfo = null;
            }
            return allCellInfo;
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "Cgi", "getNewCells");
            return null;
        }
    }

    final synchronized void a(List<CellInfo> list) {
        if (this.l != null) {
            this.l.clear();
        }
        if (list != null && list.size() > 0) {
            for (int i = 0; i < list.size(); i++) {
                CellInfo cellInfo = list.get(i);
                if (cellInfo != null) {
                    d dVarA = null;
                    boolean zIsRegistered = cellInfo.isRegistered();
                    if (cellInfo instanceof CellInfoCdma) {
                        dVarA = a((CellInfoCdma) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoGsm) {
                        dVarA = a((CellInfoGsm) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoWcdma) {
                        dVarA = a((CellInfoWcdma) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoLte) {
                        dVarA = a((CellInfoLte) cellInfo, zIsRegistered);
                    } else if (Build.VERSION.SDK_INT >= 29 && (cellInfo instanceof CellInfoNr)) {
                        dVarA = a((CellInfoNr) cellInfo, zIsRegistered);
                    }
                    if (dVarA != null) {
                        this.m.a(dVarA);
                        dVarA.m = (short) Math.min(65535L, this.m.e(dVarA));
                        dVarA.r = true;
                        this.l.add(dVarA);
                    }
                }
            }
            this.i = false;
            if (this.l != null && this.l.size() > 0) {
                this.i = true;
            }
        }
    }

    final synchronized void j() {
        this.g = null;
        this.a.clear();
        this.l.clear();
        this.i = false;
        this.j = false;
    }

    public final String k() {
        return this.g;
    }

    public final String l() {
        return this.k;
    }

    private static d a(CellInfoGsm cellInfoGsm, boolean z) {
        if (cellInfoGsm == null || cellInfoGsm.getCellIdentity() == null) {
            return null;
        }
        CellIdentityGsm cellIdentity = cellInfoGsm.getCellIdentity();
        d dVarA = a(1, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getLac(), cellIdentity.getCid(), cellInfoGsm.getCellSignalStrength().getDbm());
        dVarA.o = cellInfoGsm.getCellIdentity().getBsic();
        dVarA.p = cellInfoGsm.getCellIdentity().getArfcn();
        dVarA.q = cellInfoGsm.getCellSignalStrength().getTimingAdvance();
        dVarA.s = cellInfoGsm.getCellSignalStrength().getDbm();
        return dVarA;
    }

    private static d a(CellInfoWcdma cellInfoWcdma, boolean z) {
        if (cellInfoWcdma == null || cellInfoWcdma.getCellIdentity() == null) {
            return null;
        }
        CellIdentityWcdma cellIdentity = cellInfoWcdma.getCellIdentity();
        d dVarA = a(4, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getLac(), cellIdentity.getCid(), cellInfoWcdma.getCellSignalStrength().getDbm());
        dVarA.o = cellIdentity.getPsc();
        dVarA.p = cellInfoWcdma.getCellIdentity().getUarfcn();
        dVarA.s = cellInfoWcdma.getCellSignalStrength().getDbm();
        return dVarA;
    }

    private static d a(CellInfoLte cellInfoLte, boolean z) {
        if (cellInfoLte == null || cellInfoLte.getCellIdentity() == null) {
            return null;
        }
        CellIdentityLte cellIdentity = cellInfoLte.getCellIdentity();
        d dVarA = a(3, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getTac(), cellIdentity.getCi(), cellInfoLte.getCellSignalStrength().getDbm());
        dVarA.o = cellIdentity.getPci();
        if (Build.VERSION.SDK_INT >= 24) {
            dVarA.p = cellIdentity.getEarfcn();
        }
        dVarA.q = cellInfoLte.getCellSignalStrength().getTimingAdvance();
        dVarA.s = cellInfoLte.getCellSignalStrength().getDbm();
        return dVarA;
    }

    private static d a(CellInfoNr cellInfoNr, boolean z) {
        int i;
        int i2;
        int i3;
        if (cellInfoNr == null || cellInfoNr.getCellIdentity() == null) {
            return null;
        }
        CellIdentityNr cellIdentityNr = (CellIdentityNr) cellInfoNr.getCellIdentity();
        int tac = cellIdentityNr.getTac();
        if (tac == Integer.MAX_VALUE && "HUAWEI".equals(Build.MANUFACTURER)) {
            try {
                tac = com.autonavi.aps.amapapi.utils.e.b(cellIdentityNr, "getHwTac", new Object[0]);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        long nci = cellIdentityNr.getNci();
        try {
            i = Integer.parseInt(cellIdentityNr.getMccString());
            try {
                i2 = i;
                i3 = Integer.parseInt(cellIdentityNr.getMncString());
            } catch (Throwable th2) {
                th = th2;
                th.printStackTrace();
                i2 = i;
                i3 = 0;
            }
        } catch (Throwable th3) {
            th = th3;
            i = 0;
        }
        d dVarA = a(5, z, i2, i3, cellIdentityNr.getTac(), 0, ((CellSignalStrengthNr) cellInfoNr.getCellSignalStrength()).getSsRsrp());
        dVarA.e = nci;
        if (tac > 16777215) {
            dVarA.c = 65535;
        } else if (tac > 65535) {
            dVarA.c = 65535;
            dVarA.q = tac;
        } else {
            dVarA.c = tac;
        }
        dVarA.o = cellIdentityNr.getPci();
        dVarA.p = cellIdentityNr.getNrarfcn();
        dVarA.s = cellInfoNr.getCellSignalStrength().getDbm();
        return dVarA;
    }

    private d a(CellInfoCdma cellInfoCdma, boolean z) {
        int i;
        int i2;
        int i3;
        if (cellInfoCdma != null && cellInfoCdma.getCellIdentity() != null) {
            CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
            if (cellIdentity.getSystemId() > 0 && cellIdentity.getNetworkId() >= 0 && cellIdentity.getBasestationId() >= 0) {
                CellIdentityCdma cellIdentity2 = cellInfoCdma.getCellIdentity();
                String[] strArrA = com.autonavi.aps.amapapi.utils.i.a(this.b);
                try {
                    i = Integer.parseInt(strArrA[0]);
                } catch (Throwable unused) {
                    i = 0;
                }
                try {
                    i3 = Integer.parseInt(strArrA[1]);
                    i2 = i;
                } catch (Throwable unused2) {
                    i2 = i;
                    i3 = 0;
                }
                d dVarA = a(2, z, i2, i3, 0, 0, cellInfoCdma.getCellSignalStrength().getCdmaDbm());
                dVarA.h = cellIdentity2.getSystemId();
                dVarA.i = cellIdentity2.getNetworkId();
                dVarA.j = cellIdentity2.getBasestationId();
                dVarA.f = cellIdentity2.getLatitude();
                dVarA.g = cellIdentity2.getLongitude();
                dVarA.s = cellInfoCdma.getCellSignalStrength().getCdmaDbm();
                return dVarA;
            }
        }
        return null;
    }

    private static d a(int i, boolean z, int i2, int i3, int i4, int i5, int i6) {
        d dVar = new d(i, z);
        dVar.a = i2;
        dVar.b = i3;
        dVar.c = i4;
        dVar.d = i5;
        dVar.k = i6;
        return dVar;
    }

    public final synchronized String m() {
        if (this.e) {
            j();
        }
        if (this.f == null) {
            this.f = new StringBuilder();
        } else {
            this.f.delete(0, this.f.length());
        }
        if (h() == 1) {
            for (int i = 1; i < this.a.size(); i++) {
                StringBuilder sb = this.f;
                sb.append("#");
                sb.append(this.a.get(i).b);
                StringBuilder sb2 = this.f;
                sb2.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb2.append(this.a.get(i).c);
                StringBuilder sb3 = this.f;
                sb3.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb3.append(this.a.get(i).d);
            }
        }
        for (int i2 = 1; i2 < this.l.size(); i2++) {
            d dVar = this.l.get(i2);
            if (dVar.l == 1 || dVar.l == 3 || dVar.l == 4 || dVar.l == 5) {
                StringBuilder sb4 = this.f;
                sb4.append("#");
                sb4.append(dVar.l);
                StringBuilder sb5 = this.f;
                sb5.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb5.append(dVar.a);
                StringBuilder sb6 = this.f;
                sb6.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb6.append(dVar.b);
                StringBuilder sb7 = this.f;
                sb7.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb7.append(dVar.c);
                StringBuilder sb8 = this.f;
                sb8.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb8.append(dVar.a());
            } else if (dVar.l == 2) {
                StringBuilder sb9 = this.f;
                sb9.append("#");
                sb9.append(dVar.l);
                StringBuilder sb10 = this.f;
                sb10.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb10.append(dVar.a);
                StringBuilder sb11 = this.f;
                sb11.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb11.append(dVar.h);
                StringBuilder sb12 = this.f;
                sb12.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb12.append(dVar.i);
                StringBuilder sb13 = this.f;
                sb13.append(HiAnalyticsConstant.REPORT_VAL_SEPARATOR);
                sb13.append(dVar.j);
            }
        }
        if (this.f.length() > 0) {
            this.f.deleteCharAt(0);
        }
        return this.f.toString();
    }

    public final boolean n() {
        try {
            if (this.b != null) {
                if (!TextUtils.isEmpty(this.b.getSimOperator())) {
                    return true;
                }
                if (!TextUtils.isEmpty(this.b.getSimCountryIso())) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        try {
            int iA = com.autonavi.aps.amapapi.utils.i.a(com.autonavi.aps.amapapi.utils.i.c(this.h));
            return iA == 0 || iA == 4 || iA == 2 || iA == 5 || iA == 3;
        } catch (Throwable unused2) {
            return false;
        }
    }

    public final void a(com.autonavi.aps.amapapi.c cVar) {
        this.u = cVar;
    }

    /* JADX INFO: compiled from: CgiManager.java */
    class b extends PhoneStateListener {
        b() {
        }

        @Override // android.telephony.PhoneStateListener
        public final void onCellLocationChanged(CellLocation cellLocation) {
            if (com.autonavi.aps.amapapi.utils.i.b() - e.this.n < 500) {
                return;
            }
            try {
                e.this.a(cellLocation);
                e.this.a(e.this.u());
                e.this.n = com.autonavi.aps.amapapi.utils.i.b();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onDataConnectionStateChanged(int i) {
            super.onDataConnectionStateChanged(i);
        }

        @Override // android.telephony.PhoneStateListener
        public final void onSignalStrengthChanged(int i) {
            super.onSignalStrengthChanged(i);
        }

        @Override // android.telephony.PhoneStateListener
        public final void onSignalStrengthsChanged(SignalStrength signalStrength) {
            if (signalStrength == null) {
                return;
            }
            e.this.d = signalStrength;
            try {
                if (e.this.u != null) {
                    e.this.u.c();
                }
            } catch (Throwable unused) {
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onCellInfoChanged(List<CellInfo> list) {
            try {
                if (e.this.u != null) {
                    e.this.u.c();
                }
                if (com.autonavi.aps.amapapi.utils.i.b() - e.this.n < 500) {
                    return;
                }
                e.this.a(e.this.t());
                e.this.a(list);
                e.this.n = com.autonavi.aps.amapapi.utils.i.b();
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onServiceStateChanged(ServiceState serviceState) {
            try {
                int state = serviceState.getState();
                if (state == 0) {
                    e.this.a(false, false);
                } else {
                    if (state != 1) {
                        return;
                    }
                    e.this.j();
                }
            } catch (Throwable unused) {
            }
        }
    }
}
