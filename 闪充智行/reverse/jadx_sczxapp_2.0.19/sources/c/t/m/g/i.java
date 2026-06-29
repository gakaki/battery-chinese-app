package c.t.m.g;

import android.location.GnssStatus;
import android.location.GpsSatellite;
import android.location.GpsStatus;
import android.location.Location;
import android.os.Build;
import android.os.Looper;
import android.os.Message;
import androidx.core.graphics.ColorKt$$ExternalSyntheticApiModelOutline0;
import c.t.m.g.q3;
import c.t.m.g.y4;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.common.adapter.util.Logger;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i extends i3 {
    public final File f;
    public volatile long n;
    public volatile int o;
    public volatile int p;
    public volatile int q;
    public volatile int r;
    public volatile float s;
    public volatile float t;
    public final StringBuilder e = new StringBuilder();
    public volatile long g = 0;
    public volatile long h = 0;
    public final long[] i = new long[2];
    public final int[] j = new int[2];
    public ArrayList<Float> k = new ArrayList<>();
    public ArrayList<Float> l = new ArrayList<>();
    public HashSet<Integer> m = new HashSet<>();
    public AtomicBoolean u = new AtomicBoolean(false);

    /* JADX INFO: compiled from: TML */
    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                i.this.h();
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("UserTrackPro", "clearUserTrackDir error.", th);
                }
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (i.this.u.get()) {
                return;
            }
            i.this.u.set(true);
            try {
                i.this.m();
            } finally {
                try {
                } finally {
                }
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c implements u2 {
        public final /* synthetic */ File a;
        public final /* synthetic */ boolean[] b;

        public c(i iVar, File file, boolean[] zArr) {
            this.a = file;
            this.b = zArr;
        }

        @Override // c.t.m.g.u2
        public void a(String str) {
            this.b[0] = true;
        }

        @Override // c.t.m.g.u2
        public void b(String str) {
            if (u4.a()) {
                u4.a("UserTrackPro", "upload succeed:" + str);
            }
            this.a.delete();
        }
    }

    public i(File file) {
        this.f = file;
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "UserTrackPro";
    }

    public void a(long j, int i, double d, double d2, double d3) {
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x007d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void g() {
        /*
            r14 = this;
            long r0 = java.lang.System.currentTimeMillis()
            long r2 = r14.g
            long r2 = r0 - r2
            r4 = 60000(0xea60, double:2.9644E-319)
            java.lang.String r6 = "UserTrackPro"
            int r7 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r7 >= 0) goto L1d
            boolean r0 = c.t.m.g.u4.a()
            if (r0 == 0) goto L8a
            java.lang.String r0 = "last upload time: < 1min"
            c.t.m.g.u4.a(r6, r0)
            return
        L1d:
            r14.g = r0
            c.t.m.g.y4$a r2 = c.t.m.g.y4.c()
            boolean r3 = c.t.m.g.l.i
            r4 = 1
            if (r3 == 0) goto L29
            goto L7e
        L29:
            c.t.m.g.y4$a r3 = c.t.m.g.y4.a.NETWORK_NONE
            if (r2 != r3) goto L2f
            r4 = 0
            goto L7e
        L2f:
            c.t.m.g.y4$a r3 = c.t.m.g.y4.a.NETWORK_MOBILE
            if (r2 != r3) goto L7e
            boolean r2 = c.t.m.g.l.h
            if (r2 != 0) goto L7d
            boolean r3 = c.t.m.g.l.j
            if (r3 == 0) goto L7d
            java.lang.Long r3 = java.lang.Long.valueOf(r0)
            java.lang.String r5 = "LocationSDK"
            java.lang.String r7 = "log_utr_up_in_m"
            java.lang.Object r3 = c.t.m.g.f5.a(r5, r7, r3)
            java.lang.Long r3 = (java.lang.Long) r3
            long r8 = r3.longValue()
            long r10 = r0 - r8
            r12 = 86400000(0x5265c00, double:4.2687272E-316)
            int r3 = (r10 > r12 ? 1 : (r10 == r12 ? 0 : -1))
            if (r3 <= 0) goto L7d
            java.lang.Long r2 = java.lang.Long.valueOf(r0)
            c.t.m.g.f5.b(r5, r7, r2)
            boolean r2 = c.t.m.g.u4.a()
            if (r2 == 0) goto L7e
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            java.lang.String r3 = "upload in mobile once today. lastUpT="
            r2.<init>(r3)
            r2.append(r8)
            java.lang.String r3 = ",curT="
            r2.append(r3)
            r2.append(r0)
            java.lang.String r0 = r2.toString()
            c.t.m.g.u4.a(r6, r0)
            goto L7e
        L7d:
            r4 = r2
        L7e:
            if (r4 == 0) goto L8a
            c.t.m.g.i$b r0 = new c.t.m.g.i$b
            r0.<init>()
            java.lang.String r1 = "th_loc_task_t_consume"
            c.t.m.g.l4.a(r1, r0)
        L8a:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.i.g():void");
    }

    public final void h() {
        File file = this.f;
        File[] fileArrListFiles = (file == null || !file.exists()) ? null : this.f.listFiles();
        if (b5.c(fileArrListFiles)) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        for (File file2 : fileArrListFiles) {
            String name = file2.getName();
            if (file2.exists() && file2.isFile() && name.startsWith("utr_") && Math.abs(jCurrentTimeMillis - file2.lastModified()) > 1296000000) {
                if (u4.a()) {
                    u4.a("UserTrackPro", "del expired file:" + file2.getName() + "," + file2.lastModified());
                }
                file2.delete();
            }
        }
    }

    public final String i() {
        String strN;
        String str = g5.d().replaceAll("[| _,]", "") + "_" + g5.e() + "_" + g5.f();
        String str2 = ((String) a5.a(Build.MANUFACTURER, "")).replaceAll("[| _,]", "") + "_" + ((String) a5.a(g5.h(), "")).replaceAll("[| _,]", "");
        String strB = g5.b();
        if (b5.a(strB) || BinTools.hex.equals(strB)) {
            strB = g5.k();
        }
        StringBuilder sb = new StringBuilder("SYSTEM,");
        try {
            strN = b5.a(l.b) ? g5.n() : l.b;
        } catch (Exception unused) {
            strN = "";
        }
        sb.append(System.currentTimeMillis());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strB);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(l.l == null ? "" : l.l.a());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(str);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(str2);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(Build.VERSION.SDK_INT);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(strN);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(l.a);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(o.c().replaceAll(":", "").toLowerCase());
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(o.d());
        return sb.toString();
    }

    public final String j() {
        String str;
        if (l.k) {
            str = "https://testdatalbs.sparta.html5.qq.com/tr?utr";
        } else {
            str = d4.e + "?utr";
        }
        return !l.g ? str.replace("https:", "http:") : str;
    }

    public final String k() {
        return "utr_" + x4.a(g.class.getName(), "SHA-256").substring(0, 8) + "_" + c4.a(Logger.TIMESTAMP_YYYY_MM_DD);
    }

    public final void l() {
        this.h = System.currentTimeMillis();
        this.e.setLength(0);
        Arrays.fill(this.j, 0);
        Arrays.fill(this.i, 0L);
    }

    public final void m() {
        if (q3.a() == q3.a.BACKGROUND) {
            return;
        }
        File file = this.f;
        File[] fileArrListFiles = (file == null || !file.exists()) ? null : this.f.listFiles();
        if (b5.c(fileArrListFiles)) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        y4.a aVarC = y4.c();
        String strK = k();
        int length = 0;
        for (File file2 : fileArrListFiles) {
            String name = file2.getName();
            if (file2.exists() && file2.isFile() && name.startsWith("utr_") && !strK.equals(name)) {
                if (Math.abs(jCurrentTimeMillis - file2.lastModified()) > 1296000000) {
                    if (u4.a()) {
                        u4.a("UserTrackPro", "del file:" + file2.getName());
                    }
                    file2.delete();
                } else {
                    byte[] bArrC = k4.c(file2);
                    length += bArrC.length;
                    if (u4.a()) {
                        u4.a("UserTrackPro", "upload file:" + file2.getName() + ",len=" + bArrC.length + ",sum=" + length + ",netType=" + aVarC);
                    }
                    if (bArrC.length == 0) {
                        file2.delete();
                    } else {
                        boolean[] zArr = {false};
                        l.n.a(j(), bArrC, new c(this, file2, zArr));
                        if (zArr[0] || aVarC == y4.a.NETWORK_MOBILE || length >= 512000) {
                            return;
                        }
                    }
                }
            }
        }
    }

    @Override // c.t.m.g.i3
    public void a(Message message) throws Exception {
        switch (message.what) {
            case 1001:
                l();
                this.g = System.currentTimeMillis() - 40000;
                a(1004, 300000L);
                break;
            case 1002:
                n4.b(d());
                int[] iArr = this.j;
                if (iArr[0] + iArr[1] >= 3) {
                    c(this.e.toString());
                }
                l();
                g();
                break;
            case 1003:
                b((String) message.obj);
                break;
            case 1004:
                a(1004, 1800000L);
                g();
                break;
        }
    }

    public final void b(String str) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (this.e.length() == 0) {
            this.e.append(i());
            this.h = jCurrentTimeMillis;
        }
        StringBuilder sb = this.e;
        sb.append('$');
        sb.append(str);
        if (this.e.length() >= 15360 || (this.h != 0 && jCurrentTimeMillis - this.h >= 600000)) {
            int[] iArr = this.j;
            if (iArr[0] + iArr[1] >= 3) {
                c(this.e.toString());
            }
            this.e.setLength(0);
            Arrays.fill(this.j, 0);
        }
    }

    @Override // c.t.m.g.l3
    public void c() {
        a(1002, 0L);
        this.k.clear();
        this.l.clear();
        this.m.clear();
    }

    public void c(long j) {
        if (j < 0) {
            j = 0;
        }
        a(1004, j);
    }

    public final void c(String str) {
        if (b5.a(str)) {
            return;
        }
        try {
            byte[] bytes = str.getBytes("UTF-8");
            byte[] bArrA = n.a(bytes, 3);
            if (u4.a()) {
                u4.a("UserTrackPro", "srcBytes.len=" + bytes.length + ",encBytes.len=" + bArrA.length);
            }
            File file = new File(this.f, k());
            k4.a(file, bArrA, true);
            if (file.length() > 51200) {
                file.renameTo(new File(file.getParent(), file.getName() + "_" + c4.a("HHmmss")));
                l4.a("th_loc_task_t_consume", new a());
            }
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("UserTrackPro", "writeStrToFile error.", th);
            }
        }
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        this.n = 0L;
        this.q = -1;
        this.p = -1;
        a(1001, 0L);
        return 0;
    }

    public void a(int i, Location location) {
        String str;
        synchronized (this.b) {
            if (b()) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long[] jArr = this.i;
                if (jCurrentTimeMillis - jArr[0] < 900) {
                    return;
                }
                jArr[0] = jCurrentTimeMillis;
                int[] iArr = this.j;
                iArr[0] = iArr[0] + 1;
                if (location != null) {
                    try {
                        if ("gps".equals(location.getProvider())) {
                            if (!l.k && location.isFromMockProvider()) {
                                return;
                            }
                            if (jCurrentTimeMillis - this.n > 2000) {
                                str = String.format(Locale.ENGLISH, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,-1,-1,0,-1,0", Long.valueOf(jCurrentTimeMillis), Long.valueOf(location.getTime()), Integer.valueOf(i), Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getSpeed()), Float.valueOf(location.getBearing()));
                            } else {
                                str = String.format(Locale.ENGLISH, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%d,%d,%.2f,%d,%.2f,%d", Long.valueOf(jCurrentTimeMillis), Long.valueOf(location.getTime()), Integer.valueOf(i), Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getSpeed()), Float.valueOf(location.getBearing()), Integer.valueOf(this.o), Integer.valueOf(this.p), Float.valueOf(this.s), Integer.valueOf(this.q), Float.valueOf(this.t), Integer.valueOf(this.r));
                            }
                            n4.b(d(), 1003, 0, 0, str);
                        }
                    } catch (Throwable unused) {
                    }
                }
            }
        }
    }

    public void a(int i, long j, Object obj) {
        e eVar;
        int i2;
        if (obj == null) {
            return;
        }
        synchronized (this.b) {
            this.k.clear();
            this.l.clear();
            this.m.clear();
            this.r = i;
            int i3 = 0;
            if (i == 1) {
                Iterable<GpsSatellite> satellites = ((GpsStatus) obj).getSatellites();
                Iterator<GpsSatellite> it = satellites == null ? null : satellites.iterator();
                while (it != null && it.hasNext()) {
                    GpsSatellite next = it.next();
                    float snr = next.getSnr();
                    if (next.usedInFix()) {
                        this.l.add(Float.valueOf(snr));
                    }
                    i3++;
                    if (!z4.a(snr, 0.0f)) {
                        this.k.add(Float.valueOf(snr));
                    }
                }
            } else {
                if (i == 2 && Build.VERSION.SDK_INT >= 24) {
                    GnssStatus gnssStatusM186m = ColorKt$$ExternalSyntheticApiModelOutline0.m186m(obj);
                    i2 = 0;
                    while (i3 < gnssStatusM186m.getSatelliteCount()) {
                        try {
                            int svid = gnssStatusM186m.getSvid(i3) + (gnssStatusM186m.getConstellationType(i3) * 1000);
                            if (!this.m.contains(Integer.valueOf(svid))) {
                                this.m.add(Integer.valueOf(svid));
                                float cn0DbHz = gnssStatusM186m.getCn0DbHz(i3);
                                if (gnssStatusM186m.usedInFix(i3)) {
                                    this.l.add(Float.valueOf(cn0DbHz));
                                }
                                i2++;
                                if (!z4.a(cn0DbHz, 0.0f)) {
                                    this.k.add(Float.valueOf(cn0DbHz));
                                }
                            }
                            i3++;
                        } catch (Throwable unused) {
                        }
                    }
                } else if (i == 3 && (eVar = (e) obj) != null && eVar.a != null) {
                    List<f> list = eVar.a;
                    i2 = 0;
                    while (i3 < list.size()) {
                        f fVar = list.get(i3);
                        if (fVar != null) {
                            if (fVar.b) {
                                this.l.add(Float.valueOf(fVar.a));
                            }
                            i2++;
                            if (!z4.a(fVar.a, 0.0f)) {
                                this.k.add(Float.valueOf(fVar.a));
                            }
                        }
                        i3++;
                    }
                }
                i3 = i2;
            }
            Collections.sort(this.k);
            Collections.sort(this.l);
            this.n = j;
            this.o = i3;
            this.p = this.k.size();
            this.q = this.l.size();
            this.s = a(this.k);
            this.t = a(this.l);
        }
    }

    public final float a(List<Float> list) {
        int size = list.size();
        if (size == 0) {
            return 0.0f;
        }
        if (size % 2 == 0) {
            int i = size / 2;
            return (list.get(i - 1).floatValue() + list.get(i).floatValue()) / 2.0f;
        }
        return list.get((size - 1) / 2).floatValue();
    }
}
