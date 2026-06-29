package c.t.m.g;

import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public final int a;
    public final int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f92c;
    public final int d;
    public final long e;
    public final int f;

    /* JADX INFO: compiled from: TML */
    public enum a {
        NONE,
        GSM,
        CDMA,
        WCDMA,
        LTE,
        NR,
        TEMP6,
        TEMP7,
        NOSIM
    }

    public d(int i, int i2, int i3, long j, int i4, int i5) {
        this.a = i;
        this.b = i2;
        this.f92c = i3;
        this.e = j;
        this.d = i4;
        this.f = i5;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && d.class == obj.getClass()) {
            d dVar = (d) obj;
            if (this.a == dVar.a && this.b == dVar.b && this.f92c == dVar.f92c && this.e == dVar.e) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        return "CellCoreInfo{MCC=" + this.a + ", MNC=" + this.b + ", LAC=" + this.f92c + ", RSSI=" + this.d + ", CID=" + this.e + ", PhoneType=" + this.f + Operators.BLOCK_END;
    }
}
