package anet.channel.monitor;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class f {
    protected long b;
    private final double c = 40.0d;
    boolean a = false;
    private boolean d = true;

    public int a() {
        return 0;
    }

    public boolean a(double d) {
        return d < 40.0d;
    }

    protected final boolean b() {
        if (!this.d) {
            return false;
        }
        if (System.currentTimeMillis() - this.b <= a() * 1000) {
            return true;
        }
        this.d = false;
        return false;
    }
}
