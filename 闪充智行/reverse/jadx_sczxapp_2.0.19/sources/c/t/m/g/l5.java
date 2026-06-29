package c.t.m.g;

import com.taobao.weex.common.Constants;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocationManagerOptions;
import java.util.Calendar;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l5 extends y1 {
    public static volatile l5 i;
    public StringBuilder e = new StringBuilder(100);
    public final byte[] f = new byte[0];
    public final Calendar g = Calendar.getInstance();
    public String h = "";

    public static l5 k() {
        if (i == null) {
            synchronized (l5.class) {
                if (i == null) {
                    i = new l5();
                }
            }
        }
        return i;
    }

    public void a(String str, String str2) {
        String string;
        if (f8.d()) {
            f8.c("CoreLogPro", str + "@" + str2);
        }
        if (i()) {
            if (r0.b().b("start_core_log") || TencentLocationManagerOptions.startCoreLog) {
                try {
                    if (str2.contains("\n")) {
                        str2 = str2.replace("\n", Operators.DOLLAR_STR);
                    }
                } catch (Throwable th) {
                    f8.b("CoreLogPro", "writeCoreLog error." + th);
                }
                synchronized (this.f) {
                    this.e.setLength(0);
                    StringBuilder sb = this.e;
                    sb.append(j());
                    sb.append(Operators.ARRAY_SEPRATOR);
                    sb.append(str);
                    sb.append(Operators.ARRAY_SEPRATOR);
                    sb.append(str2);
                    string = this.e.toString();
                }
                v1.a().a(h().m(), string);
            }
        }
    }

    @Override // c.t.m.g.y1, c.t.m.g.k3
    public void d() {
        a("LOC", Constants.Event.SLOT_LIFECYCLE.DESTORY);
        super.d();
    }

    @Override // c.t.m.g.y1, c.t.m.g.k3
    public int f() {
        return super.f();
    }

    @Override // c.t.m.g.y1
    public z1 g() {
        return new k5();
    }

    public final String j() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis / 1000 != this.g.getTimeInMillis() / 1000 || this.h.isEmpty()) {
            this.h = c4.a(this.g, jCurrentTimeMillis, "");
        }
        return this.h;
    }
}
