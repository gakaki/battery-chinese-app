package c.t.m.g;

import android.location.GnssClock;
import android.location.GnssMeasurement;
import android.location.GnssMeasurementsEvent;
import android.location.Location;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import c.t.m.g.g3;
import c.t.m.g.o4;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocation;
import com.tencent.tencentmap.lbssdk.officialservice.RegTxGposListener;
import com.tencent.tencentmap.lbssdk.officialservice.TencentRtkJni;
import com.tencent.tencentmap.lbssdk.officialservice.TxGposListener;
import io.dcloud.WebAppActivity;
import io.dcloud.common.constant.AbsoluteConst;
import java.nio.charset.StandardCharsets;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v6 extends i3 {
    public static int l = 0;
    public static String m = "LocationSDKDefKey";
    public static String n = "LocationSDKDefPass";
    public static int o = 10;
    public static boolean p = true;
    public static String q = "https://corssdk.map.qq.com";
    public static int r = 8002;
    public static String s = "RTCM32";
    public static int t = 0;
    public static int u = 21;
    public static boolean v = false;
    public TxGposListener e;
    public h3 f;
    public String g = "LocationSDKDefId";
    public String h = "LocationSDKDefType";
    public long i = 0;
    public final byte[] j = new byte[0];
    public k2 k = new a();

    /* JADX INFO: compiled from: TML */
    public class a extends k2 {
        public a() {
        }

        @Override // c.t.m.g.k2
        public void a(j2 j2Var) {
            if (j2Var.a() == 10007) {
                n2 n2Var = (n2) j2Var;
                if (n2Var.b() == 1002) {
                    v6.this.b(n2Var.c(), n2Var.d());
                } else if (n2Var.b() == 1003) {
                    v6.this.a(n2Var.c(), n2Var.d());
                }
            }
        }
    }

    public v6() {
        this.f = null;
        this.f = p2.a().a(g3.a.CORSSDK);
    }

    public static void a(int i) {
        if (i == 21 || i == 22) {
            u = 21;
        } else {
            if (i != 31) {
                u = 20;
                return;
            }
            u = 22;
        }
        if (f8.e()) {
            f8.d("RTK", "setLocMode:" + i + "," + u);
        }
    }

    public static int k() {
        return l;
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "TxRtkProvider";
    }

    public void b(String str, String str2) {
        if (!p) {
            if (f8.d()) {
                f8.c("TxRtkProvider", "not allow ntrip");
                return;
            }
            return;
        }
        if (f8.d()) {
            f8.c("TxRtkProvider", "requestNtripAsync " + str + Operators.SPACE_STR + str2);
        }
        if (str == null || str2 == null || str.isEmpty() || str2.isEmpty()) {
            if (f8.e()) {
                f8.d("RTK", "param not valid, auth:" + str + ", gga:" + str2);
                return;
            }
            return;
        }
        byte[] bArrA = s3.a(str);
        if (bArrA == null) {
            if (f8.e()) {
                f8.d("RTK", "base64 decode fail");
                return;
            }
            return;
        }
        if (this.f == null) {
            this.f = p2.a().a(g3.a.CORSSDK);
        }
        byte[] bArrA2 = i4.a(16);
        byte[] bArrA3 = this.f.a(bArrA, bArrA2);
        if (bArrA3 == null || bArrA3.length == 0) {
            if (f8.e()) {
                f8.d("RTK", "rsa enc fail");
                return;
            }
            return;
        }
        String strA = s3.a(bArrA3);
        HashMap map = new HashMap();
        map.put("Authorization", "Basic " + strA);
        map.put("encryptType", "4");
        map.put(AbsoluteConst.JSONKEY_MAP_COORD_TYPE, String.valueOf(r));
        map.put("deviceId", this.g);
        map.put("deviceType", this.h);
        if (f8.e()) {
            f8.d("RTK", "requestNtrip, gga:" + str2);
        }
        h5.a(new b(this, str2, map, bArrA2));
    }

    @Override // c.t.m.g.l3
    public void c() {
        n4.a(d(), 6010);
        a(6009, 0L);
        if (f8.d()) {
            f8.c("TxRtkProvider", "shutdown rtkProvider");
        }
    }

    public void i() {
        synchronized (this.j) {
            TencentRtkJni.stopRtk();
            if (f8.e()) {
                f8.d("RTK", "stopRTK");
            }
            i2.a().b(this.k);
            v = false;
        }
    }

    public final int j() {
        return u;
    }

    public final void l() {
        synchronized (this.j) {
            long jCurrentTimeMillis = System.currentTimeMillis() - this.i;
            if (jCurrentTimeMillis < WebAppActivity.SPLASH_SECOND) {
                a(6010, 6000 - jCurrentTimeMillis);
                if (f8.d()) {
                    f8.c("TxRtkProvider", "timeFromStart:" + jCurrentTimeMillis + ",startDelay");
                }
                return;
            }
            this.i = System.currentTimeMillis();
            String strReplaceAll = v5.a(x3.a()).a().r().replaceAll("_", "");
            if (f8.d()) {
                f8.c("TxRtkProvider", "getUserId, " + strReplaceAll);
            }
            String str = strReplaceAll + "_" + v5.a(x3.a()).a().n() + "_" + m6.b;
            String strH = g5.h();
            if (strH.isEmpty()) {
                strH = this.h;
            }
            this.h = strH;
            this.g = str;
            if (f8.d()) {
                f8.c("TxRtkProvider", "setDeviceInfo, UniID:" + this.g + ", DeviceType:" + this.h);
            }
            int iJ = j();
            TencentRtkJni.startLog(f8.b());
            int iStartRtk = TencentRtkJni.startRtk(m, n, this.h, this.g, o, iJ, t, q, r, s);
            if (iStartRtk == 1) {
                if (f8.e()) {
                    f8.d("RTK", String.format(Locale.ENGLISH, "startRtk succ,%s,%s,%s,%s,%d,%d,%d,%s,%s,%s", m, n, this.h, this.g, Integer.valueOf(o), Integer.valueOf(iJ), Integer.valueOf(t), q, Integer.valueOf(r), s));
                }
                i2.a().a(this.k);
                v = true;
            } else if (f8.e()) {
                f8.d("RTK", "startRtk fail," + iStartRtk);
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ HashMap f195c;

        public c(v6 v6Var, HashMap map) {
            this.f195c = map;
        }

        @Override // c.t.m.g.r4
        public void c() {
            o4.b("https://corssdk.map.qq.com/ephdata", new byte[0], this.f195c, new a(this));
        }

        /* JADX INFO: compiled from: TML */
        public class a implements o4.a {
            public a(c cVar) {
            }

            @Override // c.t.m.g.o4.a
            public void a(byte[] bArr) {
                byte[] bArrB = y3.b(bArr);
                if (f8.e()) {
                    f8.d("RTK", "requestNav succ, size:" + bArrB.length);
                }
                TencentRtkJni.setGlobalConfigStringValue("nav".getBytes(StandardCharsets.UTF_8), bArrB);
            }

            @Override // c.t.m.g.o4.a
            public void a(String str) {
                if (f8.e()) {
                    f8.d("RTK", "requestNav fail, " + str);
                }
            }
        }
    }

    public void a(TxGposListener txGposListener) {
        this.e = txGposListener;
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        l = k8.a("LocationSDK", "is_support_beidou", 0);
        int i = u;
        if (i != 21 && i != 22) {
            if (f8.d()) {
                f8.c("TxRtkProvider", "not rtk mode");
            }
        } else {
            a(6010, 0L);
            if (f8.d()) {
                f8.c("TxRtkProvider", "startup rtkProvider");
            }
        }
        return 0;
    }

    @Override // c.t.m.g.i3
    public void a(Message message) throws Exception {
        int i = message.what;
        if (i == 6001) {
            if (Build.VERSION.SDK_INT >= 24) {
                GnssMeasurementsEvent gnssMeasurementsEventM = e8$$ExternalSyntheticApiModelOutline3.m(message.obj);
                String strA = a(gnssMeasurementsEventM);
                if (f8.d()) {
                    f8.c("TxRtkProvider", "setMeasureMent size:" + gnssMeasurementsEventM.getMeasurements().size() + ",lenth:" + strA.length());
                }
                if (v) {
                    TencentRtkJni.setGlobalConfigStringValue("measurement".getBytes(StandardCharsets.UTF_8), strA.getBytes(StandardCharsets.UTF_8));
                    return;
                }
                return;
            }
            return;
        }
        if (i == 6002) {
            String strA2 = a((Location) message.obj);
            if (f8.d()) {
                f8.c("TxRtkProvider", "setGnssLoc:" + strA2);
            }
            if (v) {
                TencentRtkJni.setGlobalConfigStringValue("loc".getBytes(StandardCharsets.UTF_8), strA2.getBytes(StandardCharsets.UTF_8));
                return;
            }
            return;
        }
        if (i == 6009) {
            i();
        } else {
            if (i != 6010) {
                return;
            }
            TxGposListener txGposListener = this.e;
            if (txGposListener != null) {
                RegTxGposListener.registTxGposListener(txGposListener);
            }
            l();
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f194c;
        public final /* synthetic */ HashMap d;
        public final /* synthetic */ byte[] e;

        public b(v6 v6Var, String str, HashMap map, byte[] bArr) {
            this.f194c = str;
            this.d = map;
            this.e = bArr;
        }

        @Override // c.t.m.g.r4
        public void c() {
            o4.a(v6.q + "/" + v6.s, this.f194c.getBytes(StandardCharsets.UTF_8), this.d, new a());
        }

        /* JADX INFO: compiled from: TML */
        public class a implements o4.a {
            public a() {
            }

            @Override // c.t.m.g.o4.a
            public void a(byte[] bArr) {
                if (f8.e()) {
                    f8.d("RTK", "ntrip recv, size: " + bArr.length);
                }
                if (bArr.length <= 128) {
                    if (f8.e()) {
                        f8.d("RTK", "ntrip error, ".concat(new String(bArr)));
                        return;
                    }
                    return;
                }
                byte[] bArrA = s3.a(new String(bArr));
                byte[] bArr2 = b.this.e;
                byte[] bArrA2 = e4.a(bArrA, bArr2, bArr2);
                if (bArrA2 == null || bArrA2.length == 0) {
                    if (f8.e()) {
                        f8.d("RTK", "aes decode fail");
                        return;
                    }
                    return;
                }
                byte[] bArrB = y3.b(bArrA2);
                if (bArrB == null || bArrB.length == 0) {
                    if (f8.e()) {
                        f8.d("RTK", "unzip fail");
                    }
                } else {
                    if (f8.d()) {
                        f8.c("TxRtkProvider", "ntrip decode succ, size:" + bArrB.length);
                    }
                    TencentRtkJni.setGlobalConfigStringValue("ntrip".getBytes(StandardCharsets.UTF_8), bArrB);
                }
            }

            @Override // c.t.m.g.o4.a
            public void a(String str) {
                if (f8.e()) {
                    f8.d("RTK", "requestNtrip failed ,desc=" + str);
                }
            }
        }
    }

    public static boolean b(v7 v7Var) {
        String strA = a(v7Var);
        return strA.equals(TencentLocation.BEIDOU_PROVIDER) || strA.equals(TencentLocation.RTK_PROVIDER) || strA.equals(TencentLocation.SINGLE_PROVIDER);
    }

    public static void a(Object obj) {
        if (l == 1) {
            return;
        }
        c7 c7VarC = c8.c(obj);
        if (c7VarC.a() >= 1) {
            l = 1;
            k8.b("LocationSDK", "is_support_beidou", 1);
        } else if (c7VarC.b() >= 12) {
            l = -1;
            k8.b("LocationSDK", "is_support_beidou", -1);
        }
    }

    public void a(int i, int i2, int i3, Object obj) {
        n4.b(d(), i, i2, i3, obj);
    }

    public void a(String str, String str2) {
        if ((str == null || str2 == null || str.isEmpty() || str2.isEmpty()) && f8.e()) {
            f8.d("RTK", "param not valid, auth:" + str + ", ephSystem:" + str2);
        }
        HashMap map = new HashMap();
        map.put("Authorization", "Basic " + str);
        map.put("encryptType", "3");
        map.put("ephSystem", str2);
        if (f8.e()) {
            f8.d("RTK", "requestNav, ephSystem:" + str2);
        }
        h5.a(new c(this, map));
    }

    public static String a(v7 v7Var) {
        String string;
        if (v7Var == null) {
            if (f8.e()) {
                f8.d("RTK", "location is null");
            }
            return "";
        }
        Bundle extra = v7Var.getExtra();
        return (extra == null || (string = extra.getString("gnss_source")) == null || string.isEmpty()) ? "" : string;
    }

    public String a(GnssMeasurementsEvent gnssMeasurementsEvent) {
        StringBuffer stringBuffer = new StringBuffer();
        Collection measurements = gnssMeasurementsEvent.getMeasurements();
        GnssClock clock = gnssMeasurementsEvent.getClock();
        Iterator it = measurements.iterator();
        int i = 0;
        while (it.hasNext()) {
            GnssMeasurement gnssMeasurementM = e7$$ExternalSyntheticApiModelOutline0.m(it.next());
            i++;
            String str = String.format(Locale.ENGLISH, "Raw,%d,%d,%d,%f,%d,%f,%f,%f,%f,%d,%d,%f,%d,%d,%d,%f,%f,%f,%d,%f,%f,%f,%d,%f,%f,%d,%f,%d,%f", Long.valueOf(SystemClock.elapsedRealtime()), Long.valueOf(clock.getTimeNanos()), Integer.valueOf(clock.hasLeapSecond() ? clock.getLeapSecond() : 0), Double.valueOf(clock.hasTimeUncertaintyNanos() ? clock.getTimeUncertaintyNanos() : 0.0d), Long.valueOf(clock.getFullBiasNanos()), Double.valueOf(clock.hasBiasNanos() ? clock.getBiasNanos() : 0.0d), Double.valueOf(clock.hasBiasUncertaintyNanos() ? clock.getBiasUncertaintyNanos() : 0.0d), Double.valueOf(clock.hasDriftNanosPerSecond() ? clock.getDriftNanosPerSecond() : 0.0d), Double.valueOf(clock.hasDriftUncertaintyNanosPerSecond() ? clock.getDriftUncertaintyNanosPerSecond() : 0.0d), Integer.valueOf(clock.getHardwareClockDiscontinuityCount()), Integer.valueOf(gnssMeasurementM.getSvid()), Double.valueOf(gnssMeasurementM.getTimeOffsetNanos()), Integer.valueOf(gnssMeasurementM.getState()), Long.valueOf(gnssMeasurementM.getReceivedSvTimeNanos()), Long.valueOf(gnssMeasurementM.getReceivedSvTimeUncertaintyNanos()), Double.valueOf(gnssMeasurementM.getCn0DbHz()), Double.valueOf(gnssMeasurementM.getPseudorangeRateMetersPerSecond()), Double.valueOf(gnssMeasurementM.getPseudorangeRateUncertaintyMetersPerSecond()), Integer.valueOf(gnssMeasurementM.getAccumulatedDeltaRangeState()), Double.valueOf(gnssMeasurementM.getAccumulatedDeltaRangeMeters()), Double.valueOf(gnssMeasurementM.getAccumulatedDeltaRangeUncertaintyMeters()), Float.valueOf(gnssMeasurementM.getCarrierFrequencyHz()), Long.valueOf(gnssMeasurementM.getCarrierCycles()), Double.valueOf(gnssMeasurementM.getCarrierPhase()), Double.valueOf(gnssMeasurementM.getCarrierPhaseUncertainty()), Integer.valueOf(gnssMeasurementM.getMultipathIndicator()), Double.valueOf(gnssMeasurementM.getSnrInDb()), Integer.valueOf(gnssMeasurementM.getConstellationType()), Double.valueOf(0.0d));
            if (i == measurements.size()) {
                str = str + ",TXEPOCHEND";
            }
            stringBuffer.append(str).append("\n");
        }
        return stringBuffer.toString();
    }

    public String a(Location location) {
        return String.format(Locale.ENGLISH, "Fix,%s,%f,%f,%f,%f,%f,%f,%d,%d\n", "gps", Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getSpeed()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Long.valueOf(System.currentTimeMillis()), Long.valueOf(location.getTime()));
    }
}
