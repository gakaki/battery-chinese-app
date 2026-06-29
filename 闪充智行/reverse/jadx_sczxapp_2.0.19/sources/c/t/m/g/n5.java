package c.t.m.g;

import android.location.GnssMeasurementsEvent;
import android.location.Location;
import android.os.Build;
import android.text.TextUtils;
import androidx.core.graphics.ColorKt$$ExternalSyntheticApiModelOutline0;
import c.t.m.g.w1;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class n5 extends y1 {
    public static volatile n5 j;
    public volatile Location f;
    public boolean g;
    public volatile int e = 0;
    public String h = null;
    public boolean i = false;

    public static n5 j() {
        if (j == null) {
            synchronized (n5.class) {
                if (j == null) {
                    j = new n5();
                }
            }
        }
        return j;
    }

    public final void a(int i) {
        this.e = i;
        if (f8.d()) {
            f8.c("Gmsbf", "mAllowRecord: " + i);
        }
    }

    public final boolean b(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        String str2 = this.h;
        if (str2 == null) {
            this.h = str;
            return true;
        }
        if (str2.equals(str)) {
            return false;
        }
        this.h = str;
        return true;
    }

    public final boolean c(String str) {
        if (b(str)) {
            this.i = a(str);
        }
        return this.i;
    }

    @Override // c.t.m.g.y1
    public z1 g() {
        return new m5();
    }

    public void a(String str, boolean z) {
        try {
            if (i() && !b5.a(str)) {
                if (str.contains("\n")) {
                    str = str.replaceAll("\n", h().k());
                }
                v1.a().a(h().m(), str + "," + System.currentTimeMillis());
                if (z) {
                    v1.a().a(h().m(), w1.a.BUFFER, 0L);
                }
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.a(a(), "", e);
            }
        }
    }

    public void a(GnssMeasurementsEvent gnssMeasurementsEvent) {
        try {
            if (i() && this.e > 0 && Build.VERSION.SDK_INT >= 26) {
                String strA = e8.a(gnssMeasurementsEvent);
                if (f8.d()) {
                    f8.c(a(), "meas len: " + strA.length());
                }
                a(strA, false);
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.a(a(), "", e);
            }
        }
    }

    public void a(Object obj) {
        Location location;
        try {
            if (i() && (location = this.f) != null && this.e > 0 && Build.VERSION.SDK_INT >= 26) {
                String strA = e8.a(location, ColorKt$$ExternalSyntheticApiModelOutline0.m186m(obj));
                if (f8.d()) {
                    f8.c(a(), "GnssStatus len: " + strA.length());
                }
                a(strA, false);
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.a(a(), "", e);
            }
        }
    }

    public void a(Location location) {
        if (i()) {
            this.f = location;
        }
    }

    public void a(int i, String str) {
        try {
            if (i()) {
                if (c(str)) {
                    if (f8.d()) {
                        f8.c("Gmsbf", "isout: " + this.g + ", indoorLocationTye: " + i);
                    }
                    if (this.g || i == 10) {
                        a(true, 4);
                        return;
                    }
                }
                a(false, 0);
            }
        } catch (Exception e) {
            if (f8.d()) {
                f8.a(a(), "", e);
            }
        }
    }

    public void a(boolean z) {
        this.g = z;
    }

    public final void a(boolean z, int i) {
        if (!z) {
            i = -i;
        }
        a(i);
    }

    public final boolean a(String str) {
        String strE = r0.b().e("enable_gnss_upload_adcode");
        if (strE == null || strE.isEmpty() || str == null) {
            return false;
        }
        for (String str2 : strE.split(",")) {
            if (str.startsWith(str2)) {
                return true;
            }
        }
        return false;
    }
}
