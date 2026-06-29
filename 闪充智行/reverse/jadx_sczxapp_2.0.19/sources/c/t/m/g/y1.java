package c.t.m.g;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class y1 extends k3 {
    public boolean d = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z1 f209c = g();

    @Override // c.t.m.g.k3
    public String a() {
        return "Reflow" + this.f209c.m() + "Pro";
    }

    @Override // c.t.m.g.k3
    public void d() {
        v1.a().b(h().m());
    }

    @Override // c.t.m.g.k3
    public int e() {
        this.d = this.f209c.x();
        return super.e();
    }

    @Override // c.t.m.g.k3
    public int f() {
        v1.a().a(h());
        return 0;
    }

    public abstract z1 g();

    public z1 h() {
        return this.f209c;
    }

    public boolean i() {
        return this.d && this.a;
    }
}
