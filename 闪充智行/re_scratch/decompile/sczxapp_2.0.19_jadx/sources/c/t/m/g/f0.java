package c.t.m.g;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.os.Looper;
import android.os.Message;
import io.dcloud.WebAppActivity;
import io.dcloud.common.constant.AbsoluteConst;
import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f0 extends i3 {
    public h0 h;
    public d0 i;
    public long e = WebAppActivity.SPLASH_SECOND;
    public CopyOnWriteArrayList<s> j = new CopyOnWriteArrayList<>();
    public g0 f = new g0();
    public e0 g = new e0();

    public f0() {
        g();
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "ArMgrImpl";
    }

    public boolean a(String str, String str2) {
        try {
            n0.a("ArMgrImpl", "setArData:" + str + "," + str2);
            if ("set_is_d".equals(str)) {
                m0.f143c = AbsoluteConst.TRUE.equals(str2);
                return true;
            }
            try {
                if ("set_ar_detect_cycle".equals(str)) {
                    this.e = a(Long.parseLong(str2), 1000L, 15000L);
                    return true;
                }
                if ("set_ar_model_tran_p".equals(str)) {
                    return a(o0.a, str2);
                }
                if ("set_ar_speed_model".equals(str)) {
                    return a(o0.b, str2);
                }
                if ("set_ar_svm_coefs".equals(str)) {
                    return a(z.d, str2);
                }
                if ("set_ar_svm_bias".equals(str)) {
                    return a(z.e, str2);
                }
                if ("set_ar_lr_coefs".equals(str)) {
                    return a(x.a, str2);
                }
                if ("set_ar_lr_bias".equals(str)) {
                    return a(x.b, str2);
                }
                if ("set_ar_open_available_checker".equals(str)) {
                    t.i = Boolean.parseBoolean(str2);
                    return true;
                }
                if (!"set_ar_register_gps_type".equals(str)) {
                    return false;
                }
                this.g.a(Integer.parseInt(str2));
                return true;
            } catch (Throwable unused) {
                return false;
            }
        } catch (Throwable unused2) {
            return false;
        }
    }

    @Override // c.t.m.g.i3
    public int b(Looper looper) {
        int iB = b() ? 4 : b(x3.a());
        if (iB == 0 || iB == 6) {
            int iB2 = super.b(looper);
            iB = iB2 < 0 ? 100 : iB2;
            if (iB != 0) {
                super.a(200L);
            }
        }
        n0.a("ArMgrImpl", "startup : " + iB + ", ar : " + r.a() + ", common lib: " + x2.a());
        return iB;
    }

    @Override // c.t.m.g.l3
    public void c() {
        a(this.f, this.g, this.h);
        d0 d0Var = this.i;
        if (d0Var != null) {
            d0Var.e();
        }
        this.i = null;
        n0.a("ArMgrImpl", "status : [shutdown]");
    }

    public final void g() {
        n0.a("ArMgrImpl", "set ar default settings.");
        for (Map.Entry<String, String> entry : o0.a().entrySet()) {
            a(entry.getKey(), entry.getValue());
        }
    }

    public final void c(q qVar) {
        Iterator<s> it = this.j.iterator();
        while (it.hasNext()) {
            it.next().b(qVar);
        }
    }

    public void b(s sVar) {
        if (sVar == null) {
            this.j.clear();
            n0.a("ArMgrImpl", "removeArListener:clear all");
            return;
        }
        this.j.remove(sVar);
        n0.a("ArMgrImpl", "removeArListener:" + sVar.getClass().getSimpleName() + "@" + Integer.toHexString(sVar.hashCode()));
    }

    public final void b(q qVar) {
        Iterator<s> it = this.j.iterator();
        while (it.hasNext()) {
            it.next().c(qVar);
        }
    }

    public static int b(Context context) {
        return a(context);
    }

    public final boolean a(double[][] dArr, String str) {
        String[] strArrSplit = str.split(com.alipay.sdk.m.y.j.b);
        if (strArrSplit.length != dArr.length) {
            return false;
        }
        double[][] dArr2 = (double[][]) Array.newInstance((Class<?>) Double.TYPE, dArr.length, dArr[0].length);
        for (int i = 0; i < strArrSplit.length; i++) {
            String[] strArrSplit2 = strArrSplit[i].split(",");
            if (strArrSplit2.length != dArr[i].length) {
                return false;
            }
            for (int i2 = 0; i2 < strArrSplit2.length; i2++) {
                dArr2[i][i2] = Double.parseDouble(strArrSplit2[i2]);
            }
        }
        b3.a(dArr, dArr2);
        return true;
    }

    public final boolean a(double[] dArr, String str) {
        String[] strArrSplit = str.split(",");
        if (strArrSplit.length != dArr.length) {
            return false;
        }
        double[] dArrA = n3.a().a(dArr.length);
        for (int i = 0; i < dArrA.length; i++) {
            dArrA[i] = Double.parseDouble(strArrSplit[i]);
        }
        System.arraycopy(dArrA, 0, dArr, 0, dArr.length);
        n3.a().a(dArrA);
        return true;
    }

    public final long a(long j, long j2, long j3) {
        return Math.max(j2, Math.min(j, j3));
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        try {
            Looper looper2 = d() == null ? null : d().getLooper();
            if (looper2 != null && looper2.getThread().isAlive()) {
                int iB = b(x3.a());
                if (iB != 0 && iB != 6) {
                    return -2;
                }
                d0 d0Var = new d0();
                this.i = d0Var;
                d0Var.a(3, 25, 0.8f, o0.a, o0.b, z.d, z.e, iB);
                a(this.f, looper2);
                a(this.g, looper2);
                a(this.h, looper2);
                a(1001, 2000L);
                n0.a("ArMgrImpl", "ar listeners size = " + this.j.size());
                return 0;
            }
            return -1;
        } catch (Throwable th) {
            n0.a("ArMgrImpl", "startupSubPro error.", th);
            return th instanceof UnsatisfiedLinkError ? 5 : -1;
        }
    }

    public final void a(j3 j3Var, Looper looper) {
        if (j3Var != null) {
            j3Var.a(looper);
        }
    }

    public final void a(j3... j3VarArr) {
        for (j3 j3Var : j3VarArr) {
            if (j3Var != null) {
                j3Var.c();
            }
        }
    }

    public void a(s sVar) {
        if (this.j.contains(sVar)) {
            return;
        }
        this.j.add(sVar);
        n0.a("ArMgrImpl", "addArListener:" + sVar.getClass().getSimpleName() + "@" + Integer.toHexString(sVar.hashCode()));
    }

    @Override // c.t.m.g.i3
    public void a(Message message) {
        double[] dArrB;
        double[] dArrA;
        if (d() != null && message.what == 1001) {
            a(1001, this.e);
            long jCurrentTimeMillis = System.currentTimeMillis();
            j0 j0Var = new j0();
            if (m0.b && (dArrA = this.i.a(jCurrentTimeMillis)) != null) {
                j0Var.c(dArrA);
                double[] dArrA2 = this.i.a();
                if (u4.a()) {
                    u4.c("ArMgrImpl", "getArClassifyResultWithNoGpsFromJava," + Arrays.toString(dArrA2));
                }
                j0Var.d(dArrA2);
                a(j0Var);
            }
            j0 j0Var2 = new j0();
            if (m0.a && (dArrB = this.i.b(jCurrentTimeMillis)) != null) {
                double[] dArrB2 = this.i.b();
                if (u4.a()) {
                    if (dArrB2 == null) {
                        dArrB2 = new double[7];
                    }
                    u4.c("TxFusionProvider", System.currentTimeMillis() + ",dar," + String.format(Locale.ENGLISH, "%d&&%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f&&%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f", 2, Double.valueOf(dArrB[0]), Double.valueOf(dArrB[1]), Double.valueOf(dArrB[2]), Double.valueOf(dArrB[3]), Double.valueOf(dArrB[4]), Double.valueOf(dArrB[5]), Double.valueOf(dArrB[6]), Double.valueOf(dArrB2[0]), Double.valueOf(dArrB2[1]), Double.valueOf(dArrB2[2]), Double.valueOf(dArrB2[3]), Double.valueOf(dArrB2[4]), Double.valueOf(dArrB2[5]), Double.valueOf(dArrB2[6])));
                }
                j0Var2.a(dArrB);
                j0Var2.a(dArrB2);
                this.i.a(System.currentTimeMillis(), dArrB, dArrB2);
                j0Var2.c(dArrB);
                if (u4.a()) {
                    u4.c("ArMgrImpl", "getArClassifyResultWithNoGpsFromNative," + Arrays.toString(dArrB2));
                }
                j0Var2.d(dArrB2);
                b(j0Var2);
            }
            if (m0.b) {
                c(j0Var);
            } else if (m0.a) {
                c(j0Var2);
            }
        }
    }

    public final void a(q qVar) {
        Iterator<s> it = this.j.iterator();
        while (it.hasNext()) {
            it.next().a(qVar);
        }
    }

    public static int a(Context context) {
        int minDelay;
        int i = 6;
        if (m0.d) {
            return 6;
        }
        try {
            SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
            if (sensorManager == null) {
                u4.d("ar", "senMgr,null");
                return 2;
            }
            boolean z = true;
            Sensor defaultSensor = sensorManager.getDefaultSensor(1);
            Sensor defaultSensor2 = sensorManager.getDefaultSensor(4);
            int minDelay2 = 0;
            boolean z2 = (defaultSensor == null || defaultSensor.getName().toLowerCase(Locale.ENGLISH).contains("pseudo")) ? false : true;
            if (defaultSensor2 == null || defaultSensor2.getName().toLowerCase(Locale.ENGLISH).contains("pseudo")) {
                z = false;
            }
            u4.d("ar", "sen," + z2 + "," + z);
            if (z2 || z) {
                if (z2 && !z) {
                    minDelay2 = defaultSensor.getMinDelay();
                    minDelay = 0;
                    if (defaultSensor.getMinDelay() > 43478) {
                        i = 3;
                    }
                } else if (z2 || !z) {
                    minDelay = defaultSensor2.getMinDelay();
                    int minDelay3 = defaultSensor.getMinDelay();
                    if (minDelay3 <= 43478 && minDelay <= 43478) {
                        minDelay2 = minDelay3;
                        i = 0;
                    }
                    minDelay2 = minDelay3;
                    i = 3;
                }
                u4.d("ar", "min," + minDelay2 + "," + minDelay);
                return i;
            }
            minDelay = 0;
            i = 2;
            u4.d("ar", "min," + minDelay2 + "," + minDelay);
            return i;
        } catch (Throwable unused) {
            return 100;
        }
    }
}
