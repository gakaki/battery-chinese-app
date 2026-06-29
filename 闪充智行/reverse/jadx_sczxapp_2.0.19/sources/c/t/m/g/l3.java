package c.t.m.g;

import android.os.Looper;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class l3 extends c5 {
    public volatile boolean a = false;
    public final byte[] b = new byte[0];

    public abstract int a(Looper looper);

    public abstract String a();

    public boolean b() {
        boolean z;
        synchronized (this.b) {
            z = this.a;
        }
        return z;
    }

    public abstract void c();
}
