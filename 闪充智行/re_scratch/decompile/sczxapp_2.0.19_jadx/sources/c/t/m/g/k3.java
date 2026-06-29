package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class k3 {
    public volatile boolean a = false;
    public final byte[] b = new byte[0];

    public abstract String a();

    public boolean b() {
        boolean z;
        synchronized (this.b) {
            z = this.a;
        }
        return z;
    }

    public void c() {
        synchronized (this.b) {
            if (this.a) {
                if (u4.a()) {
                    u4.a(a(), "shutdown()");
                }
                d();
                this.a = false;
            }
        }
    }

    public abstract void d();

    public int e() {
        synchronized (this.b) {
            if (this.a) {
                return -1;
            }
            this.a = true;
            if (u4.a()) {
                u4.a(a(), "startup()");
            }
            return f();
        }
    }

    public abstract int f();
}
