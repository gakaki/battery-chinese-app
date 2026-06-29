package c.t.m.g;

import android.content.Context;
import com.tencent.tencentmap.lbssdk.service.ar;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile r f170c;
    public byte[] a = new byte[0];
    public f0 b;

    public r(Context context) {
        this.b = null;
        x3.a(context);
        l0.a(context);
        this.b = new f0();
    }

    public static r a(Context context) {
        if (f170c == null) {
            synchronized (r.class) {
                if (f170c == null) {
                    Context applicationContext = context == null ? null : context.getApplicationContext();
                    if (applicationContext == null) {
                        throw new NullPointerException("context is null." + a());
                    }
                    f170c = new r(applicationContext);
                }
            }
        }
        return f170c;
    }

    public void b() {
        synchronized (this.a) {
            this.b.a(200L);
            l4.a("th_loc_calculate", 200L);
        }
    }

    public int c() {
        int iB;
        synchronized (this.a) {
            iB = this.b.b(l4.c("th_loc_calculate").getLooper());
        }
        return iB;
    }

    public void b(s sVar) {
        synchronized (this.a) {
            this.b.b(sVar);
        }
    }

    public void a(s sVar) {
        if (sVar != null) {
            synchronized (this.a) {
                this.b.a(sVar);
            }
            return;
        }
        throw new NullPointerException("listener cannot be null.");
    }

    public boolean a(String str, String str2) {
        boolean zA;
        synchronized (this.a) {
            zA = this.b.a(str, str2);
        }
        return zA;
    }

    public static String a(int i) {
        return j0.a(i);
    }

    public static String a() {
        String strH;
        if (m0.a) {
            strH = ar.h();
        } else {
            strH = "";
        }
        return "1.0.3_" + strH;
    }
}
