package c.t.m.g;

import c.t.m.g.x0;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f3 implements h3 {
    public x0 a;
    public d3 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g3 f108c;
    public final e5 d;

    public f3(g3 g3Var) {
        this.f108c = g3Var;
        this.d = new e5(g3Var.e(), this.f108c.d());
        x0 x0Var = new x0(this.f108c.f(), new a());
        this.a = x0Var;
        x0Var.a(this.f108c.a(), this.f108c.b(), this.f108c.c());
        this.a.a(this.f108c.g());
    }

    public void a(byte[] bArr, String str) {
        u4.a("CommEncryptRsaAes", "setPubKey version " + str);
        this.d.a(bArr, str);
    }

    @Override // c.t.m.g.h3
    public byte[] a(byte[] bArr, boolean z) {
        return a(bArr, i4.a(16), z);
    }

    /* JADX INFO: compiled from: TML */
    public class a implements x0.c {
        public a() {
        }

        @Override // c.t.m.g.x0.c
        public void a(byte[] bArr, String str) {
            u4.a("CommEncryptRsaAes", "onPublicKeyChanged");
            f3.this.a(bArr, str);
            d3 d3Var = f3.this.b;
            if (d3Var != null) {
                d3Var.a();
            }
        }

        @Override // c.t.m.g.x0.c
        public void a() {
            u4.c("CommEncryptRsaAes", "onPublicKeyUpdateFailed");
        }
    }

    @Override // c.t.m.g.h3
    public byte[] a(byte[] bArr, byte[] bArr2) {
        return this.d.a(bArr, bArr2);
    }

    @Override // c.t.m.g.h3
    public byte[] a(byte[] bArr, byte[] bArr2, boolean z) {
        return this.d.a(bArr, bArr2, z);
    }
}
