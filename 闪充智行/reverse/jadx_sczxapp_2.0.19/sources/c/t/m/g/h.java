package c.t.m.g;

import android.location.Location;
import android.os.Looper;
import android.os.Message;
import io.dcloud.WebAppActivity;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h extends i3 {
    public static String h = d4.b + "?type=sdk&key=5e1fe70424035ee83066ac22b24f31dc";
    public StringBuilder e = new StringBuilder();
    public AtomicInteger f = new AtomicInteger(0);
    public int g = 0;

    /* JADX INFO: compiled from: TML */
    public static class a extends r4 implements u2 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile String f121c;
        public volatile int d;

        public a(String str, int i) {
            this.d = 0;
            if (b5.a(str)) {
                this.f121c = "";
            } else {
                this.f121c = str;
            }
            this.d = i;
        }

        @Override // c.t.m.g.u2
        public void a(String str) {
        }

        public final void a(byte[] bArr) {
            byte[] bArrA = y3.a(bArr);
            byte[] bArrA2 = v3.a(bArrA.length);
            byte[] bArr2 = new byte[bArrA2.length + 1 + bArrA.length];
            bArr2[0] = 1;
            System.arraycopy(bArrA2, 0, bArr2, 1, bArrA2.length);
            System.arraycopy(bArrA, 0, bArr2, bArrA2.length + 1, bArrA.length);
            byte[] bArrA3 = f4.a(bArr2, f4.a("fc_gps_for_navi"));
            if (u4.a()) {
                u4.a("GpsNaviPro", "start upload:strBytes=" + bArr.length + ",encBytes=" + bArrA3.length);
            }
            String unused = h.h = d4.b + "?type=sdk&key=5e1fe70424035ee83066ac22b24f31dc";
            v2.b.a(h.h, bArrA3, this);
        }

        @Override // c.t.m.g.u2
        public void b(String str) {
            u4.d("FC", "NaviGps," + this.d);
            if (u4.a()) {
                u4.a("GpsNaviPro", "upload success:" + str);
            }
        }

        @Override // c.t.m.g.r4
        public void c() {
            try {
                if (b5.a(this.f121c)) {
                    return;
                }
                u4.c("GpsNaviPro", "upload str:" + this.f121c);
                byte[] bytes = this.f121c.getBytes("UTF-8");
                this.f121c = "";
                a(bytes);
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("GpsNaviPro", "upload error.", th);
                }
            }
        }
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "GpsNaviPro";
    }

    @Override // c.t.m.g.i3
    public void a(Message message) throws Exception {
        String string;
        if (message.what != 1001) {
            return;
        }
        n4.a(d(), 1001);
        n4.a(d(), 1001, WebAppActivity.SPLASH_SECOND);
        int i = this.f.get();
        synchronized (this.b) {
            string = this.e.toString();
            this.e.setLength(0);
            this.f.set(0);
        }
        if (string.length() > 0) {
            h5.a(new a(string, i));
        }
    }

    @Override // c.t.m.g.l3
    public void c() {
        this.e.setLength(0);
        this.f.set(0);
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        n4.a(d(), 1001, WebAppActivity.SPLASH_SECOND);
        this.e.setLength(0);
        this.f.set(0);
        return 0;
    }

    public void a(int i) {
        this.g = i;
    }

    public void a(int i, Location location) {
        String str;
        synchronized (this.b) {
            if (this.e.length() > 5120) {
                this.e.setLength(0);
                this.f.set(0);
            }
            if (this.e.length() > 0) {
                this.e.append('\n');
            }
            if (b5.a(l.m.b())) {
                str = "null";
            } else {
                str = "loc_" + l.m.b();
            }
            String strB = g5.b();
            if (b5.a(strB) || BinTools.hex.equals(strB)) {
                strB = g5.k();
            }
            this.e.append(String.format(Locale.ENGLISH, "%s,%d,%d,%.6f,%.6f,%.3f,%.3f,%.3f,%.3f,%d,%d,%d,%d,%d,%d,%d,%s,%s,%s", strB, 12, Integer.valueOf(i), Double.valueOf(location.getLatitude()), Double.valueOf(location.getLongitude()), Double.valueOf(location.getAltitude()), Float.valueOf(location.getAccuracy()), Float.valueOf(location.getBearing()), Float.valueOf(location.getSpeed()), Long.valueOf(location.getTime() / 1000), 2, 0, 2, 2, 1, Integer.valueOf(this.g), "null", str, b5.a(l.m.a()) ? "null" : l.m.a()));
            this.f.getAndAdd(1);
        }
    }
}
