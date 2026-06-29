package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class r4 implements Runnable {
    public long a;
    public long b;

    public long a() {
        return this.a;
    }

    public void a(long j) {
    }

    public void b(long j) {
        this.a = j;
    }

    public abstract void c();

    public void c(long j) {
        this.b = j;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b = System.currentTimeMillis() - this.a;
        c();
    }

    public long b() {
        return this.b;
    }
}
