package c.t.m.g;

import android.os.Looper;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class j3 extends k3 {
    public int a(Looper looper) {
        synchronized (this.b) {
            if (this.a) {
                return -1;
            }
            this.a = true;
            if (u4.a()) {
                u4.a(a(), "startup()");
            }
            return b(looper);
        }
    }

    public abstract int b(Looper looper);

    @Override // c.t.m.g.k3
    public int e() {
        return a(Looper.myLooper());
    }

    @Override // c.t.m.g.k3
    public int f() {
        return 0;
    }
}
