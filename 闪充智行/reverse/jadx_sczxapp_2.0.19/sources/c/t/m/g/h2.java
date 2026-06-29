package c.t.m.g;

import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h2 implements Cloneable {
    public double a;
    public double b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public double f122c;

    public h2() {
        this(0.0d, 0.0d);
    }

    public void a(double d, double d2) {
        a(d, d2, this.f122c);
    }

    public void b(double d) {
        this.a = d;
    }

    public void c(double d) {
        this.b = d;
    }

    public Object clone() throws CloneNotSupportedException {
        return super.clone();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && h2.class == obj.getClass()) {
            h2 h2Var = (h2) obj;
            if (Double.compare(this.a, h2Var.a) == 0 && Double.compare(this.b, h2Var.b) == 0 && Double.compare(this.f122c, h2Var.f122c) == 0) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        long jDoubleToLongBits = Double.doubleToLongBits(this.a);
        long jDoubleToLongBits2 = Double.doubleToLongBits(this.b);
        int i = (((int) (jDoubleToLongBits ^ (jDoubleToLongBits >>> 32))) * 31) + ((int) (jDoubleToLongBits2 ^ (jDoubleToLongBits2 >>> 32)));
        long jDoubleToLongBits3 = Double.doubleToLongBits(this.f122c);
        return (i * 31) + ((int) (jDoubleToLongBits3 ^ (jDoubleToLongBits3 >>> 32)));
    }

    public String toString() {
        return "LatLng [lat=" + this.a + ", lng=" + this.b + ", alt=" + this.f122c + Operators.ARRAY_END_STR;
    }

    public h2(double d, double d2) {
        this(d, d2, 0.0d);
    }

    public void a(double d, double d2, double d3) {
        b(d);
        c(d2);
        a(d3);
    }

    public double b() {
        return this.b;
    }

    public h2(double d, double d2, double d3) {
        this.a = d;
        this.b = d2;
        this.f122c = d3;
    }

    public double a() {
        return this.a;
    }

    public void a(double d) {
        this.f122c = d;
    }
}
