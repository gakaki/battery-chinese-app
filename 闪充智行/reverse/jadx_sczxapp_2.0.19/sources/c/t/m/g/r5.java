package c.t.m.g;

import com.taobao.weex.el.parse.Operators;
import java.util.Calendar;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r5 extends y1 {
    public static volatile r5 h;
    public final Calendar e = Calendar.getInstance();
    public String f = "";
    public StringBuilder g = new StringBuilder(100);

    public static r5 k() {
        if (h == null) {
            synchronized (r5.class) {
                if (h == null) {
                    h = new r5();
                }
            }
        }
        return h;
    }

    public void a(String str, String str2) {
        if (f8.d()) {
            f8.c("staLog", str + "@" + str2);
        }
        if (i() && o8.a().b()) {
            this.g.setLength(0);
            StringBuilder sb = this.g;
            sb.append(j());
            sb.append(Operators.ARRAY_SEPRATOR);
            sb.append(str);
            sb.append(Operators.ARRAY_SEPRATOR);
            sb.append(str2);
            v1.a().a(h().m(), this.g.toString());
        }
    }

    @Override // c.t.m.g.y1, c.t.m.g.k3
    public void d() {
        super.d();
    }

    @Override // c.t.m.g.y1, c.t.m.g.k3
    public int f() {
        return super.f();
    }

    @Override // c.t.m.g.y1
    public z1 g() {
        return new q5();
    }

    public final String j() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis / 1000 != this.e.getTimeInMillis() / 1000 || this.f.isEmpty()) {
            this.f = c4.a(this.e, jCurrentTimeMillis, "");
        }
        return this.f;
    }
}
