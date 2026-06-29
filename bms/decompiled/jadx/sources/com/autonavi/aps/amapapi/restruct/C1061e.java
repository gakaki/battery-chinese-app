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
import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0855nl;
import com.amap.api.col.p1093sl.C0820md;
import com.amap.api.col.p1093sl.C0856nm;
import com.amap.api.col.p1093sl.C0857nn;
import com.amap.api.col.p1093sl.C0858no;
import com.amap.api.col.p1093sl.C0859np;
import com.autonavi.amap.mapcore.tools.GlMapUtil;
import com.autonavi.aps.amapapi.C1052c;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.hjq.permissions.Permission;
import com.taobao.weex.common.Constants;
import io.dcloud.b$$ExternalSyntheticApiModelOutline0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.e */
/* JADX INFO: compiled from: CgiManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1061e {

    /* JADX INFO: renamed from: b */
    TelephonyManager f4139b;

    /* JADX INFO: renamed from: d */
    SignalStrength f4141d;

    /* JADX INFO: renamed from: h */
    private Context f4145h;

    /* JADX INFO: renamed from: m */
    private C1059c f4150m;

    /* JADX INFO: renamed from: q */
    private TelephonyManager.CellInfoCallback f4154q;

    /* JADX INFO: renamed from: x */
    private C1052c f4161x;

    /* JADX INFO: renamed from: i */
    private boolean f4146i = false;

    /* JADX INFO: renamed from: j */
    private boolean f4147j = false;

    /* JADX INFO: renamed from: a */
    ArrayList<C1060d> f4138a = new ArrayList<>();

    /* JADX INFO: renamed from: k */
    private String f4148k = null;

    /* JADX INFO: renamed from: l */
    private ArrayList<C1060d> f4149l = new ArrayList<>();

    /* JADX INFO: renamed from: n */
    private long f4151n = 0;

    /* JADX INFO: renamed from: c */
    PhoneStateListener f4140c = null;

    /* JADX INFO: renamed from: o */
    private boolean f4152o = false;

    /* JADX INFO: renamed from: p */
    private Object f4153p = new Object();

    /* JADX INFO: renamed from: r */
    private boolean f4155r = false;

    /* JADX INFO: renamed from: e */
    boolean f4142e = false;

    /* JADX INFO: renamed from: f */
    StringBuilder f4143f = null;

    /* JADX INFO: renamed from: s */
    private String f4156s = null;

    /* JADX INFO: renamed from: t */
    private String f4157t = null;

    /* JADX INFO: renamed from: g */
    String f4144g = null;

    /* JADX INFO: renamed from: u */
    private volatile boolean f4158u = true;

    /* JADX INFO: renamed from: v */
    private volatile boolean f4159v = true;

    /* JADX INFO: renamed from: w */
    private volatile boolean f4160w = false;

    /* JADX INFO: renamed from: a */
    public static boolean m4361a(int i) {
        return i > 0 && i <= 15;
    }

    /* JADX INFO: renamed from: b */
    private static int m4363b(int i) {
        return (i * 2) - 113;
    }

    /* JADX INFO: renamed from: a */
    public final void m4381a(C1052c c1052c) {
        this.f4161x = c1052c;
    }

    /* JADX INFO: renamed from: c */
    public final void m4388c(boolean z) {
        this.f4159v = z;
    }

    /* JADX INFO: renamed from: i */
    public final TelephonyManager m4394i() {
        return this.f4139b;
    }

    /* JADX INFO: renamed from: k */
    public final String m4396k() {
        return this.f4144g;
    }

    /* JADX INFO: renamed from: l */
    public final String m4397l() {
        return this.f4148k;
    }

    /* JADX INFO: renamed from: d */
    static /* synthetic */ boolean m4367d(C1061e c1061e) {
        c1061e.f4155r = true;
        return true;
    }

    public C1061e(Context context, Handler handler) {
        this.f4139b = null;
        this.f4150m = null;
        C1081d.m4625a();
        this.f4145h = context;
        if (this.f4139b == null) {
            this.f4139b = (TelephonyManager) C1087j.m4707a(context, "phone");
        }
        m4371o();
        C1059c c1059c = new C1059c(context, "cellAge", handler);
        this.f4150m = c1059c;
        c1059c.m4324a();
    }

    /* JADX INFO: renamed from: a */
    public final List<AbstractC0855nl> m4380a() {
        ArrayList arrayList = new ArrayList();
        List<CellInfo> listM4375s = m4375s();
        if (listM4375s != null) {
            for (CellInfo cellInfo : listM4375s) {
                if (cellInfo instanceof CellInfoCdma) {
                    CellInfoCdma cellInfoCdma = (CellInfoCdma) cellInfo;
                    CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
                    C0856nm c0856nm = new C0856nm(cellInfo.isRegistered(), true);
                    c0856nm.f2584m = cellIdentity.getLatitude();
                    c0856nm.f2585n = cellIdentity.getLongitude();
                    c0856nm.f2581j = cellIdentity.getSystemId();
                    c0856nm.f2582k = cellIdentity.getNetworkId();
                    c0856nm.f2583l = cellIdentity.getBasestationId();
                    c0856nm.f2575d = cellInfoCdma.getCellSignalStrength().getAsuLevel();
                    c0856nm.f2574c = cellInfoCdma.getCellSignalStrength().getCdmaDbm();
                    arrayList.add(c0856nm);
                } else if (cellInfo instanceof CellInfoGsm) {
                    CellInfoGsm cellInfoGsm = (CellInfoGsm) cellInfo;
                    CellIdentityGsm cellIdentity2 = cellInfoGsm.getCellIdentity();
                    C0857nn c0857nn = new C0857nn(cellInfo.isRegistered(), true);
                    c0857nn.f2572a = String.valueOf(cellIdentity2.getMcc());
                    c0857nn.f2573b = String.valueOf(cellIdentity2.getMnc());
                    c0857nn.f2586j = cellIdentity2.getLac();
                    c0857nn.f2587k = cellIdentity2.getCid();
                    c0857nn.f2574c = cellInfoGsm.getCellSignalStrength().getDbm();
                    c0857nn.f2575d = cellInfoGsm.getCellSignalStrength().getAsuLevel();
                    if (Build.VERSION.SDK_INT >= 24) {
                        c0857nn.f2589m = cellIdentity2.getArfcn();
                        c0857nn.f2590n = cellIdentity2.getBsic();
                    }
                    arrayList.add(c0857nn);
                } else if (cellInfo instanceof CellInfoLte) {
                    CellInfoLte cellInfoLte = (CellInfoLte) cellInfo;
                    CellIdentityLte cellIdentity3 = cellInfoLte.getCellIdentity();
                    C0858no c0858no = new C0858no(cellInfo.isRegistered());
                    c0858no.f2572a = String.valueOf(cellIdentity3.getMcc());
                    c0858no.f2573b = String.valueOf(cellIdentity3.getMnc());
                    c0858no.f2594l = cellIdentity3.getPci();
                    c0858no.f2575d = cellInfoLte.getCellSignalStrength().getAsuLevel();
                    c0858no.f2593k = cellIdentity3.getCi();
                    c0858no.f2592j = cellIdentity3.getTac();
                    c0858no.f2596n = cellInfoLte.getCellSignalStrength().getTimingAdvance();
                    c0858no.f2574c = cellInfoLte.getCellSignalStrength().getDbm();
                    if (Build.VERSION.SDK_INT >= 24) {
                        c0858no.f2595m = cellIdentity3.getEarfcn();
                    }
                    arrayList.add(c0858no);
                } else if (cellInfo instanceof CellInfoWcdma) {
                    CellInfoWcdma cellInfoWcdma = (CellInfoWcdma) cellInfo;
                    CellIdentityWcdma cellIdentity4 = cellInfoWcdma.getCellIdentity();
                    C0859np c0859np = new C0859np(cellInfo.isRegistered(), true);
                    c0859np.f2572a = String.valueOf(cellIdentity4.getMcc());
                    c0859np.f2573b = String.valueOf(cellIdentity4.getMnc());
                    c0859np.f2597j = cellIdentity4.getLac();
                    c0859np.f2598k = cellIdentity4.getCid();
                    c0859np.f2599l = cellIdentity4.getPsc();
                    c0859np.f2575d = cellInfoWcdma.getCellSignalStrength().getAsuLevel();
                    c0859np.f2574c = cellInfoWcdma.getCellSignalStrength().getDbm();
                    if (Build.VERSION.SDK_INT >= 24) {
                        c0859np.f2600m = cellIdentity4.getUarfcn();
                    }
                    arrayList.add(c0859np);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    public final void m4384a(boolean z, boolean z2) {
        try {
            this.f4142e = C1087j.m4713a(this.f4145h);
            if (m4376t()) {
                m4364b(z, z2);
                m4359a(m4378v());
                m4382a(m4379w());
            }
            if (this.f4142e) {
                m4395j();
            }
        } catch (SecurityException e) {
            this.f4144g = e.getMessage();
        } catch (Throwable th) {
            C1079b.m4607a(th, "CgiManager", "refresh");
        }
    }

    /* JADX INFO: renamed from: o */
    private void m4371o() {
        if (this.f4139b == null) {
            return;
        }
        m4372p();
    }

    /* JADX INFO: renamed from: b */
    public final void m4385b() {
        try {
            if (Build.VERSION.SDK_INT >= 31) {
                String str = this.f4145h.checkSelfPermission(Permission.ACCESS_FINE_LOCATION) == 0 ? "hasFineLocPerm" : "hasNoFineLocPerm";
                String str2 = this.f4145h.checkSelfPermission(Permission.READ_PHONE_STATE) == 0 ? "hasReadPhoneStatePerm" : "hasNoReadPhoneStatePerm";
                boolean z = (TextUtils.isEmpty(this.f4157t) || this.f4157t.equals(str)) ? false : true;
                if ((TextUtils.isEmpty(this.f4156s) || this.f4156s.equals(str2)) && !z) {
                    return;
                }
                C1081d.m4627b();
                m4372p();
            }
        } catch (Throwable unused) {
            C1081d.m4627b();
        }
    }

    /* JADX INFO: renamed from: p */
    private void m4372p() {
        try {
            if (this.f4140c == null) {
                this.f4140c = new b();
            }
            String str = "hasFineLocPerm";
            int i = 336;
            if (Build.VERSION.SDK_INT >= 31) {
                if (this.f4145h.checkSelfPermission(Permission.ACCESS_FINE_LOCATION) == 0) {
                    this.f4157t = "hasFineLocPerm";
                    C1081d.m4627b();
                } else {
                    this.f4157t = "hasNoFineLocPerm";
                    C1081d.m4627b();
                    i = GlMapUtil.DEVICE_DISPLAY_DPI_HIGH;
                }
            } else {
                C1081d.m4627b();
            }
            if (Build.VERSION.SDK_INT >= 31) {
                boolean z = this.f4145h.checkSelfPermission(Permission.READ_PHONE_STATE) == 0;
                boolean z2 = this.f4145h.checkSelfPermission(Permission.ACCESS_FINE_LOCATION) == 0;
                if (z && z2) {
                    i |= 1024;
                }
                C1081d.m4627b();
                this.f4156s = z ? "hasReadPhoneStatePerm" : "hasNoReadPhoneStatePerm";
                if (!z2) {
                    str = "hasNoFineLocPerm";
                }
                this.f4157t = str;
                C1081d.m4627b();
            } else {
                C1081d.m4627b();
                i |= 1024;
            }
            PhoneStateListener phoneStateListener = this.f4140c;
            if (phoneStateListener != null) {
                this.f4139b.listen(phoneStateListener, i);
                this.f4160w = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    public final synchronized ArrayList<C1060d> m4387c() {
        ArrayList<C1060d> arrayList;
        arrayList = new ArrayList<>();
        ArrayList<C1060d> arrayList2 = this.f4138a;
        if (arrayList2 != null) {
            Iterator<C1060d> it = arrayList2.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().clone());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: d */
    public final synchronized ArrayList<C1060d> m4389d() {
        ArrayList<C1060d> arrayList;
        arrayList = new ArrayList<>();
        ArrayList<C1060d> arrayList2 = this.f4149l;
        if (arrayList2 != null) {
            Iterator<C1060d> it = arrayList2.iterator();
            while (it.hasNext()) {
                arrayList.add(it.next().clone());
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: e */
    public final synchronized C1060d m4390e() {
        if (this.f4142e) {
            return null;
        }
        ArrayList<C1060d> arrayList = this.f4138a;
        if (arrayList.size() <= 0) {
            return null;
        }
        return arrayList.get(0).clone();
    }

    /* JADX INFO: renamed from: f */
    public final synchronized C1060d m4391f() {
        if (this.f4142e) {
            return null;
        }
        ArrayList<C1060d> arrayList = this.f4149l;
        if (arrayList.size() <= 0) {
            return null;
        }
        for (C1060d c1060d : arrayList) {
            if (c1060d.f4131n) {
                return c1060d.clone();
            }
        }
        return arrayList.get(0).clone();
    }

    /* JADX INFO: renamed from: g */
    public final int m4392g() {
        return m4373q() | (this.f4146i ? 4 : 0) | (this.f4147j ? 8 : 0);
    }

    /* JADX INFO: renamed from: q */
    private int m4373q() {
        C1060d c1060dM4390e = m4390e();
        if (c1060dM4390e != null) {
            return c1060dM4390e.f4129l;
        }
        return 0;
    }

    /* JADX INFO: renamed from: h */
    public final int m4393h() {
        return m4373q() & 3;
    }

    /* JADX INFO: renamed from: r */
    private CellLocation m4374r() {
        TelephonyManager telephonyManager = this.f4139b;
        if (telephonyManager != null) {
            try {
                CellLocation cellLocation = telephonyManager.getCellLocation();
                C1081d.m4625a();
                this.f4144g = null;
                return cellLocation;
            } catch (SecurityException e) {
                this.f4144g = e.getMessage();
            } catch (Throwable th) {
                this.f4144g = null;
                C1079b.m4607a(th, "CgiManager", "getCellLocation");
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: s */
    private List<CellInfo> m4375s() {
        TelephonyManager telephonyManager = this.f4139b;
        if (telephonyManager == null) {
            return null;
        }
        List<CellInfo> allCellInfo = telephonyManager.getAllCellInfo();
        C1081d.m4625a();
        return allCellInfo;
    }

    /* JADX INFO: renamed from: t */
    private boolean m4376t() {
        return !this.f4142e && C1087j.m4727b() - this.f4151n >= 45000;
    }

    /* JADX INFO: renamed from: a */
    public final void m4383a(boolean z) {
        this.f4150m.m4328a(z);
        this.f4151n = 0L;
        synchronized (this.f4153p) {
            this.f4152o = true;
        }
        m4377u();
        this.f4141d = null;
        this.f4139b = null;
    }

    /* JADX INFO: renamed from: u */
    private void m4377u() {
        PhoneStateListener phoneStateListener;
        TelephonyManager telephonyManager = this.f4139b;
        if (telephonyManager != null && (phoneStateListener = this.f4140c) != null) {
            try {
                telephonyManager.listen(phoneStateListener, 0);
                this.f4160w = false;
            } catch (Throwable th) {
                C1079b.m4607a(th, "CgiManager", Constants.Event.SLOT_LIFECYCLE.DESTORY);
            }
        }
        this.f4140c = null;
    }

    /* JADX INFO: renamed from: b */
    public final void m4386b(boolean z) {
        this.f4158u = z;
        if (this.f4159v) {
            return;
        }
        if (z && !this.f4160w) {
            m4372p();
        } else {
            if (z || !this.f4160w) {
                return;
            }
            m4377u();
        }
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.e$a */
    /* JADX INFO: compiled from: CgiManager.java */
    class a extends TelephonyManager.CellInfoCallback {
        a() {
        }

        @Override // android.telephony.TelephonyManager.CellInfoCallback
        public final void onCellInfo(List<CellInfo> list) {
            try {
                C1081d.m4625a();
                StringBuilder sb = new StringBuilder("noLocReqCgiEnable:");
                sb.append(C1061e.this.f4159v);
                sb.append(" isStartLocation:");
                sb.append(C1061e.this.f4158u);
                C1081d.m4625a();
                if ((C1061e.this.f4159v || C1061e.this.f4158u) && C1087j.m4727b() - C1061e.this.f4151n >= 500) {
                    C1061e.m4367d(C1061e.this);
                    C1061e.this.m4359a(C1061e.this.m4378v());
                    C1061e.this.m4382a(list);
                    C1061e.this.f4151n = C1087j.m4727b();
                }
            } catch (SecurityException e) {
                C1061e.this.f4144g = e.getMessage();
            } catch (Throwable th) {
                C1079b.m4607a(th, "Cgi", "cellInfo");
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m4364b(boolean z, boolean z2) {
        if (!this.f4142e && this.f4139b != null && Build.VERSION.SDK_INT >= 29 && this.f4145h.getApplicationInfo().targetSdkVersion >= 29) {
            if (this.f4154q == null) {
                this.f4154q = new a();
            }
            try {
                this.f4139b.requestCellInfoUpdate(C0820md.m3332a().m3343d(), this.f4154q);
            } catch (Throwable th) {
                C1079b.m4607a(th, "Cgi", "refreshCgi");
            }
            if (z2 || z) {
                for (int i = 0; !this.f4155r && i < 20; i++) {
                    try {
                        Thread.sleep(5L);
                    } catch (Throwable unused) {
                    }
                }
            }
        }
        this.f4147j = false;
        TelephonyManager telephonyManager = this.f4139b;
        if (telephonyManager != null) {
            String networkOperator = telephonyManager.getNetworkOperator();
            this.f4148k = networkOperator;
            if (!TextUtils.isEmpty(networkOperator)) {
                this.f4147j = true;
            }
        }
        this.f4151n = C1087j.m4727b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: v */
    public CellLocation m4378v() {
        if (this.f4139b == null) {
            return null;
        }
        return m4374r();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public synchronized void m4359a(CellLocation cellLocation) {
        String[] strArrM4724a = C1087j.m4724a(this.f4139b);
        this.f4138a.clear();
        if (cellLocation instanceof GsmCellLocation) {
            GsmCellLocation gsmCellLocation = (GsmCellLocation) cellLocation;
            C1060d c1060d = new C1060d(1, true);
            c1060d.f4118a = C1087j.m4744e(strArrM4724a[0]);
            c1060d.f4119b = C1087j.m4744e(strArrM4724a[1]);
            c1060d.f4120c = gsmCellLocation.getLac();
            c1060d.f4121d = gsmCellLocation.getCid();
            SignalStrength signalStrength = this.f4141d;
            if (signalStrength != null) {
                int gsmSignalStrength = signalStrength.getGsmSignalStrength();
                c1060d.f4136s = gsmSignalStrength == 99 ? Integer.MAX_VALUE : m4363b(gsmSignalStrength);
            }
            c1060d.f4135r = false;
            this.f4150m.m4325a(c1060d);
            this.f4138a.add(c1060d);
            return;
        }
        if (cellLocation instanceof CdmaCellLocation) {
            CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) cellLocation;
            C1060d c1060d2 = new C1060d(2, true);
            c1060d2.f4118a = Integer.parseInt(strArrM4724a[0]);
            c1060d2.f4119b = Integer.parseInt(strArrM4724a[1]);
            c1060d2.f4123f = cdmaCellLocation.getBaseStationLatitude();
            c1060d2.f4124g = cdmaCellLocation.getBaseStationLongitude();
            c1060d2.f4125h = cdmaCellLocation.getSystemId();
            c1060d2.f4126i = cdmaCellLocation.getNetworkId();
            c1060d2.f4127j = cdmaCellLocation.getBaseStationId();
            SignalStrength signalStrength2 = this.f4141d;
            if (signalStrength2 != null) {
                c1060d2.f4136s = signalStrength2.getCdmaDbm();
            }
            c1060d2.f4135r = false;
            this.f4150m.m4325a(c1060d2);
            this.f4138a.add(c1060d2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: w */
    public List<CellInfo> m4379w() {
        List<CellInfo> listM4375s;
        try {
            if (C1087j.m4736c() < 18 || this.f4139b == null) {
                return null;
            }
            try {
                listM4375s = m4375s();
                try {
                    this.f4144g = null;
                } catch (SecurityException e) {
                    e = e;
                    this.f4144g = e.getMessage();
                }
            } catch (SecurityException e2) {
                e = e2;
                listM4375s = null;
            }
            return listM4375s;
        } catch (Throwable th) {
            C1079b.m4607a(th, "Cgi", "getNewCells");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    final synchronized void m4382a(List<CellInfo> list) {
        C1060d c1060dM4357a;
        ArrayList<C1060d> arrayList = this.f4149l;
        if (arrayList != null) {
            arrayList.clear();
        }
        if (list != null && list.size() > 0) {
            for (int i = 0; i < list.size(); i++) {
                CellInfo cellInfo = list.get(i);
                if (cellInfo != null) {
                    boolean zIsRegistered = cellInfo.isRegistered();
                    if (cellInfo instanceof CellInfoCdma) {
                        c1060dM4357a = m4354a((CellInfoCdma) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoGsm) {
                        c1060dM4357a = m4355a((CellInfoGsm) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoWcdma) {
                        c1060dM4357a = m4358a((CellInfoWcdma) cellInfo, zIsRegistered);
                    } else if (cellInfo instanceof CellInfoLte) {
                        c1060dM4357a = m4356a((CellInfoLte) cellInfo, zIsRegistered);
                    } else {
                        c1060dM4357a = (Build.VERSION.SDK_INT < 29 || !b$$ExternalSyntheticApiModelOutline0.m5226m((Object) cellInfo)) ? null : m4357a(b$$ExternalSyntheticApiModelOutline0.m5174m((Object) cellInfo), zIsRegistered);
                    }
                    if (c1060dM4357a != null) {
                        this.f4150m.m4325a(c1060dM4357a);
                        c1060dM4357a.f4130m = (short) Math.min(65535L, this.f4150m.m4334e(c1060dM4357a));
                        c1060dM4357a.f4135r = true;
                        this.f4149l.add(c1060dM4357a);
                    }
                }
            }
            this.f4146i = false;
            ArrayList<C1060d> arrayList2 = this.f4149l;
            if (arrayList2 != null && arrayList2.size() > 0) {
                this.f4146i = true;
            }
        }
    }

    /* JADX INFO: renamed from: j */
    final synchronized void m4395j() {
        this.f4144g = null;
        this.f4138a.clear();
        this.f4149l.clear();
        this.f4146i = false;
        this.f4147j = false;
    }

    /* JADX INFO: renamed from: a */
    private static C1060d m4355a(CellInfoGsm cellInfoGsm, boolean z) {
        if (cellInfoGsm == null || cellInfoGsm.getCellIdentity() == null) {
            return null;
        }
        CellIdentityGsm cellIdentity = cellInfoGsm.getCellIdentity();
        C1060d c1060dM4353a = m4353a(1, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getLac(), cellIdentity.getCid(), cellInfoGsm.getCellSignalStrength().getDbm());
        c1060dM4353a.f4132o = cellInfoGsm.getCellIdentity().getBsic();
        c1060dM4353a.f4133p = cellInfoGsm.getCellIdentity().getArfcn();
        c1060dM4353a.f4134q = cellInfoGsm.getCellSignalStrength().getTimingAdvance();
        c1060dM4353a.f4136s = cellInfoGsm.getCellSignalStrength().getDbm();
        return c1060dM4353a;
    }

    /* JADX INFO: renamed from: a */
    private static C1060d m4358a(CellInfoWcdma cellInfoWcdma, boolean z) {
        if (cellInfoWcdma == null || cellInfoWcdma.getCellIdentity() == null) {
            return null;
        }
        CellIdentityWcdma cellIdentity = cellInfoWcdma.getCellIdentity();
        C1060d c1060dM4353a = m4353a(4, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getLac(), cellIdentity.getCid(), cellInfoWcdma.getCellSignalStrength().getDbm());
        c1060dM4353a.f4132o = cellIdentity.getPsc();
        c1060dM4353a.f4133p = cellInfoWcdma.getCellIdentity().getUarfcn();
        c1060dM4353a.f4136s = cellInfoWcdma.getCellSignalStrength().getDbm();
        return c1060dM4353a;
    }

    /* JADX INFO: renamed from: a */
    private static C1060d m4356a(CellInfoLte cellInfoLte, boolean z) {
        if (cellInfoLte == null || cellInfoLte.getCellIdentity() == null) {
            return null;
        }
        CellIdentityLte cellIdentity = cellInfoLte.getCellIdentity();
        C1060d c1060dM4353a = m4353a(3, z, cellIdentity.getMcc(), cellIdentity.getMnc(), cellIdentity.getTac(), cellIdentity.getCi(), cellInfoLte.getCellSignalStrength().getDbm());
        c1060dM4353a.f4132o = cellIdentity.getPci();
        if (Build.VERSION.SDK_INT >= 24) {
            c1060dM4353a.f4133p = cellIdentity.getEarfcn();
        }
        c1060dM4353a.f4134q = cellInfoLte.getCellSignalStrength().getTimingAdvance();
        c1060dM4353a.f4136s = cellInfoLte.getCellSignalStrength().getDbm();
        return c1060dM4353a;
    }

    /* JADX INFO: renamed from: a */
    private static C1060d m4357a(CellInfoNr cellInfoNr, boolean z) {
        int i;
        int i2;
        int i3;
        if (cellInfoNr == null || cellInfoNr.getCellIdentity() == null) {
            return null;
        }
        CellIdentityNr cellIdentityNrM5173m = b$$ExternalSyntheticApiModelOutline0.m5173m((Object) cellInfoNr.getCellIdentity());
        int tac = cellIdentityNrM5173m.getTac();
        if (tac == Integer.MAX_VALUE && "HUAWEI".equals(Build.MANUFACTURER)) {
            try {
                tac = C1083f.m4653b(cellIdentityNrM5173m, "getHwTac", new Object[0]);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        long nci = cellIdentityNrM5173m.getNci();
        try {
            i = Integer.parseInt(cellIdentityNrM5173m.getMccString());
            try {
                i2 = i;
                i3 = Integer.parseInt(cellIdentityNrM5173m.getMncString());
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
        C1060d c1060dM4353a = m4353a(5, z, i2, i3, cellIdentityNrM5173m.getTac(), 0, b$$ExternalSyntheticApiModelOutline0.m5176m((Object) cellInfoNr.getCellSignalStrength()).getSsRsrp());
        c1060dM4353a.f4122e = nci;
        if (tac > 16777215) {
            c1060dM4353a.f4120c = 65535;
        } else if (tac > 65535) {
            c1060dM4353a.f4120c = 65535;
            c1060dM4353a.f4134q = tac;
        } else {
            c1060dM4353a.f4120c = tac;
        }
        c1060dM4353a.f4132o = cellIdentityNrM5173m.getPci();
        c1060dM4353a.f4133p = cellIdentityNrM5173m.getNrarfcn();
        c1060dM4353a.f4136s = cellInfoNr.getCellSignalStrength().getDbm();
        return c1060dM4353a;
    }

    /* JADX INFO: renamed from: a */
    private C1060d m4354a(CellInfoCdma cellInfoCdma, boolean z) {
        int i;
        int i2;
        int i3;
        if (cellInfoCdma != null && cellInfoCdma.getCellIdentity() != null) {
            CellIdentityCdma cellIdentity = cellInfoCdma.getCellIdentity();
            if (cellIdentity.getSystemId() > 0 && cellIdentity.getNetworkId() >= 0 && cellIdentity.getBasestationId() >= 0) {
                CellIdentityCdma cellIdentity2 = cellInfoCdma.getCellIdentity();
                String[] strArrM4724a = C1087j.m4724a(this.f4139b);
                try {
                    i = Integer.parseInt(strArrM4724a[0]);
                } catch (Throwable unused) {
                    i = 0;
                }
                try {
                    i3 = Integer.parseInt(strArrM4724a[1]);
                    i2 = i;
                } catch (Throwable unused2) {
                    i2 = i;
                    i3 = 0;
                }
                C1060d c1060dM4353a = m4353a(2, z, i2, i3, 0, 0, cellInfoCdma.getCellSignalStrength().getCdmaDbm());
                c1060dM4353a.f4125h = cellIdentity2.getSystemId();
                c1060dM4353a.f4126i = cellIdentity2.getNetworkId();
                c1060dM4353a.f4127j = cellIdentity2.getBasestationId();
                c1060dM4353a.f4123f = cellIdentity2.getLatitude();
                c1060dM4353a.f4124g = cellIdentity2.getLongitude();
                c1060dM4353a.f4136s = cellInfoCdma.getCellSignalStrength().getCdmaDbm();
                return c1060dM4353a;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private static C1060d m4353a(int i, boolean z, int i2, int i3, int i4, int i5, int i6) {
        C1060d c1060d = new C1060d(i, z);
        c1060d.f4118a = i2;
        c1060d.f4119b = i3;
        c1060d.f4120c = i4;
        c1060d.f4121d = i5;
        c1060d.f4128k = i6;
        return c1060d;
    }

    /* JADX INFO: renamed from: m */
    public final synchronized String m4398m() {
        if (this.f4142e) {
            m4395j();
        }
        StringBuilder sb = this.f4143f;
        if (sb == null) {
            this.f4143f = new StringBuilder();
        } else {
            sb.delete(0, sb.length());
        }
        if (m4393h() == 1) {
            for (int i = 1; i < this.f4138a.size(); i++) {
                StringBuilder sb2 = this.f4143f;
                sb2.append("#");
                sb2.append(this.f4138a.get(i).f4119b);
                StringBuilder sb3 = this.f4143f;
                sb3.append("|");
                sb3.append(this.f4138a.get(i).f4120c);
                StringBuilder sb4 = this.f4143f;
                sb4.append("|");
                sb4.append(this.f4138a.get(i).f4121d);
            }
        }
        for (int i2 = 1; i2 < this.f4149l.size(); i2++) {
            C1060d c1060d = this.f4149l.get(i2);
            if (c1060d.f4129l == 1 || c1060d.f4129l == 3 || c1060d.f4129l == 4 || c1060d.f4129l == 5) {
                StringBuilder sb5 = this.f4143f;
                sb5.append("#");
                sb5.append(c1060d.f4129l);
                StringBuilder sb6 = this.f4143f;
                sb6.append("|");
                sb6.append(c1060d.f4118a);
                StringBuilder sb7 = this.f4143f;
                sb7.append("|");
                sb7.append(c1060d.f4119b);
                StringBuilder sb8 = this.f4143f;
                sb8.append("|");
                sb8.append(c1060d.f4120c);
                StringBuilder sb9 = this.f4143f;
                sb9.append("|");
                sb9.append(c1060d.m4348a());
            } else if (c1060d.f4129l == 2) {
                StringBuilder sb10 = this.f4143f;
                sb10.append("#");
                sb10.append(c1060d.f4129l);
                StringBuilder sb11 = this.f4143f;
                sb11.append("|");
                sb11.append(c1060d.f4118a);
                StringBuilder sb12 = this.f4143f;
                sb12.append("|");
                sb12.append(c1060d.f4125h);
                StringBuilder sb13 = this.f4143f;
                sb13.append("|");
                sb13.append(c1060d.f4126i);
                StringBuilder sb14 = this.f4143f;
                sb14.append("|");
                sb14.append(c1060d.f4127j);
            }
        }
        if (this.f4143f.length() > 0) {
            this.f4143f.deleteCharAt(0);
        }
        return this.f4143f.toString();
    }

    /* JADX INFO: renamed from: n */
    public final boolean m4399n() {
        try {
            TelephonyManager telephonyManager = this.f4139b;
            if (telephonyManager != null) {
                if (!TextUtils.isEmpty(telephonyManager.getSimOperator())) {
                    return true;
                }
                if (!TextUtils.isEmpty(this.f4139b.getSimCountryIso())) {
                    return true;
                }
            }
        } catch (Throwable unused) {
        }
        try {
            int iM4705a = C1087j.m4705a(C1087j.m4737c(this.f4145h));
            return iM4705a == 0 || iM4705a == 4 || iM4705a == 2 || iM4705a == 5 || iM4705a == 3;
        } catch (Throwable unused2) {
            return false;
        }
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.e$b */
    /* JADX INFO: compiled from: CgiManager.java */
    class b extends PhoneStateListener {
        b() {
        }

        @Override // android.telephony.PhoneStateListener
        public final void onCellLocationChanged(CellLocation cellLocation) {
            C1081d.m4625a();
            StringBuilder sb = new StringBuilder("noLocReqCgiEnable:");
            sb.append(C1061e.this.f4159v);
            sb.append(" isStartLocation:");
            sb.append(C1061e.this.f4158u);
            C1081d.m4625a();
            if ((C1061e.this.f4159v || C1061e.this.f4158u) && C1087j.m4727b() - C1061e.this.f4151n >= 500) {
                try {
                    C1061e.this.m4359a(cellLocation);
                    C1061e.this.m4382a(C1061e.this.m4379w());
                    C1061e.this.f4151n = C1087j.m4727b();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onDataConnectionStateChanged(int i) {
            super.onDataConnectionStateChanged(i);
            C1081d.m4625a();
        }

        @Override // android.telephony.PhoneStateListener
        public final void onSignalStrengthChanged(int i) {
            super.onSignalStrengthChanged(i);
            C1081d.m4625a();
        }

        @Override // android.telephony.PhoneStateListener
        public final void onSignalStrengthsChanged(SignalStrength signalStrength) {
            C1081d.m4625a();
            StringBuilder sb = new StringBuilder("noLocReqCgiEnable:");
            sb.append(C1061e.this.f4159v);
            sb.append(" isStartLocation:");
            sb.append(C1061e.this.f4158u);
            C1081d.m4625a();
            if (signalStrength == null) {
                return;
            }
            C1061e.this.f4141d = signalStrength;
            if (C1061e.this.f4159v || C1061e.this.f4158u) {
                try {
                    if (C1061e.this.f4161x != null) {
                        C1061e.this.f4161x.m4265c();
                    }
                } catch (Throwable unused) {
                }
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onCellInfoChanged(List<CellInfo> list) {
            try {
                C1081d.m4625a();
                StringBuilder sb = new StringBuilder("noLocReqCgiEnable:");
                sb.append(C1061e.this.f4159v);
                sb.append(" isStartLocation:");
                sb.append(C1061e.this.f4158u);
                C1081d.m4625a();
                if (C1061e.this.f4159v || C1061e.this.f4158u) {
                    if (C1061e.this.f4161x != null) {
                        C1061e.this.f4161x.m4265c();
                    }
                    if (C1087j.m4727b() - C1061e.this.f4151n < 500) {
                        return;
                    }
                    C1061e.this.m4359a(C1061e.this.m4378v());
                    C1061e.this.m4382a(list);
                    C1061e.this.f4151n = C1087j.m4727b();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }

        @Override // android.telephony.PhoneStateListener
        public final void onServiceStateChanged(ServiceState serviceState) {
            try {
                C1081d.m4625a();
                StringBuilder sb = new StringBuilder("noLocReqCgiEnable:");
                sb.append(C1061e.this.f4159v);
                sb.append(" isStartLocation:");
                sb.append(C1061e.this.f4158u);
                C1081d.m4625a();
                if (C1061e.this.f4159v || C1061e.this.f4158u) {
                    int state = serviceState.getState();
                    if (state == 0) {
                        C1061e.this.m4384a(false, false);
                    } else {
                        if (state != 1) {
                            return;
                        }
                        C1061e.this.m4395j();
                    }
                }
            } catch (Throwable unused) {
            }
        }
    }
}
