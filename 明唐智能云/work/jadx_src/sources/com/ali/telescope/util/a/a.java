package com.ali.telescope.util.a;

import android.os.Process;
import android.system.OsConstants;
import android.util.Log;
import com.ali.telescope.data.DeviceInfoManager;
import com.ali.telescope.internal.plugins.c.c;
import com.ali.telescope.util.m;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: CpuTracker.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    static Method a;
    static int aP;
    static long ag;
    static long ah;
    static long ai;
    static long ak;
    static long al;
    static long am;
    static long an;
    static long ao;
    static long ap;
    public static volatile c b;
    static String r;
    static final int[] c = {288, 8224, 8224, 8224, 8224, 8224, 8224, 8224};
    static final int[] d = {32, 544, 32, 32, 32, 32, 32, 32, 32, 8224, 32, 8224, 32, 8224, 8224, 32, 32, 32, 32, 8224, 32, 8224, 32};
    public static long aj = 0;

    static {
        try {
            r = "/proc/" + Process.myPid() + "/stat";
            Method method = Process.class.getMethod("readProcFile", String.class, int[].class, String[].class, long[].class, float[].class);
            a = method;
            method.setAccessible(true);
        } catch (Exception e) {
            e.printStackTrace();
        }
        try {
            if (DeviceInfoManager.instance().getApiLevel() >= 23 && aP == 0) {
                Class<?> cls = Class.forName("libcore.io.Libcore");
                Class<?> cls2 = Class.forName("libcore.io.Os");
                Field declaredField = cls.getDeclaredField("os");
                declaredField.setAccessible(true);
                Object obj = declaredField.get(cls);
                Method method2 = cls2.getMethod("sysconf", Integer.TYPE);
                method2.setAccessible(true);
                aP = (int) (1000 / ((Long) method2.invoke(obj, Integer.valueOf(OsConstants._SC_CLK_TCK))).longValue());
            } else {
                aP = 10;
            }
            if (aP == 0) {
                aP = 10;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            aP = 10;
        }
    }

    public static synchronized c a() {
        int i;
        int i2;
        long j;
        long j2;
        c cVar = new c();
        cVar.a = m.getTime();
        if (a != null && r != null) {
            long[] jArr = new long[7];
            long[] jArr2 = new long[6];
            try {
                boolean zBooleanValue = ((Boolean) a.invoke(null, "/proc/stat", c, null, jArr, null)).booleanValue();
                if (zBooleanValue) {
                    zBooleanValue = ((Boolean) a.invoke(null, r, d, null, jArr2, null)).booleanValue();
                }
                if (zBooleanValue) {
                    long j3 = jArr2[2];
                    long j4 = jArr2[3];
                    ai = jArr2[4];
                    aj = jArr2[5] * ((long) aP);
                    if (j3 < ag || j4 < ah) {
                        i = 0;
                        i2 = 0;
                    } else {
                        i2 = (int) (j3 - ag);
                        i = (int) (j4 - ah);
                    }
                    long j5 = jArr[0] + jArr[1];
                    long j6 = jArr[2];
                    long j7 = jArr[3];
                    long j8 = jArr[4];
                    long j9 = jArr[5];
                    long j10 = jArr[6];
                    if (j5 >= ak && j6 >= al && j8 >= am && j9 >= an && j10 >= ao && j7 >= ap) {
                        int i3 = (int) (j5 - ak);
                        int i4 = (int) (j6 - al);
                        j2 = j8;
                        j = j10;
                        if (((int) (j8 - am)) + i3 + i4 + ((int) (j9 - an)) + ((int) (j10 - ao)) + ((int) (j7 - ap)) > 1) {
                            cVar.f24a = (short) (((long) ((i2 + i) * 100)) / r6);
                            cVar.b = (short) (((long) (r0 * 100)) / r6);
                            if (cVar.b > 100) {
                                cVar.b = (short) 100;
                            }
                            if (cVar.f24a > cVar.b) {
                                cVar.f24a = cVar.b;
                            }
                        }
                    } else {
                        j = j10;
                        j2 = j8;
                        cVar.f24a = (short) 0;
                        cVar.b = (short) 0;
                    }
                    ag = j3;
                    ah = j4;
                    ak = j5;
                    al = j6;
                    am = j2;
                    an = j9;
                    ao = j;
                    ap = j7;
                }
                b = cVar;
                return cVar;
            } catch (Exception e) {
                e.printStackTrace();
                b = cVar;
                return cVar;
            }
        }
        Log.w("CpuTracker", "readProcFile : " + a + ", mPidStatFile : " + r);
        b = cVar;
        return cVar;
    }

    public static synchronized c b() {
        return b;
    }
}
