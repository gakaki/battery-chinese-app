package c.t.m.g;

import android.content.SharedPreferences;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class o8 {
    public static final o8 V = new o8();
    public SharedPreferences a;
    public long d;
    public long e;
    public long b = 30000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f157c = 1296000000;
    public int f = 0;
    public int g = 0;
    public int h = 0;
    public int i = 0;
    public int j = 0;
    public int k = 0;
    public int l = 0;
    public int m = 0;
    public int n = 0;
    public int o = 0;
    public int p = 0;
    public int q = 0;
    public int r = 0;
    public int s = 0;
    public int t = 0;
    public int u = 0;
    public int v = 0;
    public int w = 0;
    public int x = 0;
    public int y = 0;
    public int z = 0;
    public int A = 0;
    public int B = 0;
    public int C = 0;
    public int D = 0;
    public int E = 0;
    public int F = 0;
    public int G = 0;
    public int H = 0;
    public int I = 0;
    public int J = 0;
    public int K = 0;
    public int L = 0;
    public int M = 0;
    public int N = 0;
    public int O = 0;
    public int P = 0;
    public int Q = 0;
    public int R = 0;
    public int S = 0;
    public int T = 0;
    public int U = 0;

    public static o8 a() {
        return V;
    }

    public boolean b() {
        try {
            if (this.a == null) {
                this.a = f5.a("LocationSDK");
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (this.d == 0) {
                long j = this.a.getLong("app_install_time", 0L);
                if (f8.d()) {
                    f8.b("Statistics", "install time from sp:" + j);
                }
                if (j == 0) {
                    f5.b(this.a, "app_install_time", Long.valueOf(jCurrentTimeMillis));
                    this.d = jCurrentTimeMillis;
                } else {
                    this.d = j;
                }
            }
            int iC = r0.b().c("start_statistics_percentage");
            long j2 = this.d;
            if (j2 % 100 < iC) {
                if (jCurrentTimeMillis - j2 < this.f157c) {
                    return true;
                }
            }
            return false;
        } catch (Throwable th) {
            if (f8.d()) {
                f8.b("Statistics", "get appInstallTime failed:" + th);
            }
            return false;
        }
    }

    public void c() {
        this.f = 0;
        this.g = 0;
        this.h = 0;
        this.i = 0;
        this.j = 0;
        this.k = 0;
        this.l = 0;
        this.m = 0;
        this.n = 0;
        this.o = 0;
        this.p = 0;
        this.q = 0;
        this.r = 0;
        this.s = 0;
        this.t = 0;
        this.u = 0;
        this.v = 0;
        this.w = 0;
        this.x = 0;
        this.y = 0;
        this.z = 0;
        this.A = 0;
        this.B = 0;
        this.C = 0;
        this.D = 0;
        this.E = 0;
        this.F = 0;
        this.G = 0;
        this.H = 0;
        this.I = 0;
        this.J = 0;
        this.K = 0;
        this.L = 0;
        this.M = 0;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.Q = 0;
        this.R = 0;
        this.S = 0;
        this.T = 0;
        this.U = 0;
    }

    public void d() {
        if (this.f == 0 && this.g == 0) {
            return;
        }
        if (f8.f()) {
            f8.e("Statistics", "callback,sig:" + this.f + ",con:" + this.g);
        }
        if (f8.f()) {
            f8.e("Statistics", "provider,gps:" + this.h + ",net:" + this.i + ",cache:" + this.n + ",bd:" + this.j + ",rtk:" + this.k + ",sig:" + this.l + ",coa:" + this.m + ",oth:" + this.o);
        }
        if (f8.f()) {
            f8.e("Statistics", "source,gps:" + this.p + ",wifi:" + this.q + ",cell:" + this.r + ",cache:" + this.s + ",fake:" + this.t + ",bd:" + this.u + ",rtk:" + this.v + ",sig:" + this.w + ",coa:" + this.x + ",oth:" + this.y);
        }
        if (f8.f()) {
            f8.e("Statistics", "acc,0_30:" + this.z + ",30_100:" + this.A + ",100_500:" + this.B + ",500_1k:" + this.C + ",1k_5k:" + this.D + ",5k_:" + this.E);
        }
        if (f8.f()) {
            f8.e("Statistics", "preJs,wifi:" + this.L + ",cell:" + this.M + ",gps:" + this.N + ",check:" + this.O + ",wifiDis:" + this.P);
        }
        if (f8.f()) {
            f8.e("Statistics", "req,wifi:" + this.Q + ",wlan:" + this.R + ",cell:" + this.S + ",gps:" + this.T);
        }
        if (f8.f() && this.F + this.G + this.H + this.I > 0) {
            f8.e("Statistics", "fail,badJs:" + this.F + ",net:" + this.G + ",un:" + this.H + ",oth:" + this.I);
        }
        if (f8.f() && this.J > 0) {
            f8.e("Statistics", "illegalLoc:" + this.J);
        }
        if (f8.f() && this.K > 0) {
            f8.e("Statistics", "timeOutCall:" + this.K);
        }
        if (f8.f() && this.U > 0) {
            f8.e("Statistics", "outdoorCount:" + this.U);
        }
        c();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0088 A[Catch: all -> 0x01bf, TryCatch #0 {all -> 0x01bf, blocks: (B:3:0x0002, B:5:0x0009, B:9:0x001c, B:13:0x0032, B:15:0x003a, B:35:0x008d, B:36:0x0095, B:65:0x010d, B:66:0x0112, B:82:0x014c, B:86:0x015b, B:110:0x01ad, B:112:0x01b9, B:91:0x016b, B:96:0x017b, B:101:0x018b, B:106:0x019c, B:107:0x01a2, B:72:0x0126, B:75:0x012f, B:77:0x0137, B:80:0x0141, B:81:0x0147, B:38:0x009a, B:40:0x00a0, B:41:0x00a7, B:43:0x00af, B:44:0x00b5, B:46:0x00bd, B:47:0x00c3, B:49:0x00cb, B:50:0x00d1, B:52:0x00d7, B:53:0x00dd, B:55:0x00e3, B:56:0x00e9, B:58:0x00ef, B:59:0x00f5, B:61:0x00fb, B:62:0x0101, B:64:0x0107, B:16:0x0040, B:18:0x0046, B:19:0x004c, B:21:0x0052, B:22:0x0058, B:24:0x005e, B:25:0x0064, B:27:0x006a, B:28:0x0070, B:30:0x0076, B:31:0x007c, B:33:0x0082, B:34:0x0088, B:6:0x000f, B:8:0x0017), top: B:119:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x010d A[Catch: all -> 0x01bf, TryCatch #0 {all -> 0x01bf, blocks: (B:3:0x0002, B:5:0x0009, B:9:0x001c, B:13:0x0032, B:15:0x003a, B:35:0x008d, B:36:0x0095, B:65:0x010d, B:66:0x0112, B:82:0x014c, B:86:0x015b, B:110:0x01ad, B:112:0x01b9, B:91:0x016b, B:96:0x017b, B:101:0x018b, B:106:0x019c, B:107:0x01a2, B:72:0x0126, B:75:0x012f, B:77:0x0137, B:80:0x0141, B:81:0x0147, B:38:0x009a, B:40:0x00a0, B:41:0x00a7, B:43:0x00af, B:44:0x00b5, B:46:0x00bd, B:47:0x00c3, B:49:0x00cb, B:50:0x00d1, B:52:0x00d7, B:53:0x00dd, B:55:0x00e3, B:56:0x00e9, B:58:0x00ef, B:59:0x00f5, B:61:0x00fb, B:62:0x0101, B:64:0x0107, B:16:0x0040, B:18:0x0046, B:19:0x004c, B:21:0x0052, B:22:0x0058, B:24:0x005e, B:25:0x0064, B:27:0x006a, B:28:0x0070, B:30:0x0076, B:31:0x007c, B:33:0x0082, B:34:0x0088, B:6:0x000f, B:8:0x0017), top: B:119:0x0002 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(c.t.m.g.v7 r9, int r10, java.lang.String r11, long r12, long r14) {
        /*
            Method dump skipped, instruction units count: 542
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.o8.a(c.t.m.g.v7, int, java.lang.String, long, long):void");
    }
}
