package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class h7 {
    public String a;
    public long b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f124c;
    public e7 d;
    public long e;

    public boolean a() {
        boolean z = System.currentTimeMillis() - this.b > 30000;
        if (r6.o) {
            u4.c("TxSystemCell", "isNeedGetFromSystem, " + z);
        }
        return z;
    }

    public boolean b() {
        boolean z = this.d != null && System.currentTimeMillis() - this.e < 10000;
        if (r6.o) {
            u4.c("TxSystemCell", "isNeedUseThisCell, " + z + ", if use cach: " + this.d);
        }
        return z;
    }

    public void c() {
        this.b = 0L;
        this.f124c = false;
        this.d = null;
        this.e = 0L;
        if (r6.o) {
            u4.c("TxSystemCell", "reset()");
        }
    }
}
