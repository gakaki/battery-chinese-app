package c.t.m.g;

import c.t.m.g.z1;
import java.io.File;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d2 extends r4 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z1 f96c;
    public final File d;
    public final byte[] e;
    public final String f;

    /* JADX INFO: compiled from: TML */
    public class a implements u2 {
        public final /* synthetic */ boolean[] a;
        public final /* synthetic */ StringBuilder b;

        public a(boolean[] zArr, StringBuilder sb) {
            this.a = zArr;
            this.b = sb;
        }

        @Override // c.t.m.g.u2
        public void a(String str) {
            this.a[0] = false;
            this.b.append(str);
            d2.this.f96c.a(d2.this.e, false, str);
        }

        @Override // c.t.m.g.u2
        public void b(String str) {
            this.a[0] = d2.this.f96c.a(str);
            this.b.append(str);
            d2.this.f96c.a(d2.this.e, true, str);
        }
    }

    public d2(z1 z1Var, File file, byte[] bArr, String str) {
        this.f96c = z1Var;
        this.d = file;
        this.e = bArr;
        this.f = str;
    }

    @Override // c.t.m.g.r4
    public void c() {
        try {
            d();
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a(this.f, "UploadTask: runInnerSync error.", th);
            }
        }
    }

    public boolean d() {
        if (b5.a(this.e)) {
            return true;
        }
        File file = this.d;
        String name = file == null ? "null" : file.getName();
        if (e2.a()) {
            e2.a(this.f, "UploadTask: startUpload : " + name + ", " + this.e.length + ", " + this.f96c.t());
        }
        boolean[] zArr = {true};
        long jCurrentTimeMillis = System.currentTimeMillis();
        StringBuilder sb = new StringBuilder();
        this.f96c.d().a(this.f96c.t(), this.e, new a(zArr, sb));
        boolean z = zArr[0];
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        if (e2.a()) {
            e2.a(this.f, "UploadTask: uploadFlag=" + z + ", cost=" + (jCurrentTimeMillis2 - jCurrentTimeMillis) + "ms, retMsg=" + ((Object) sb));
        }
        if (z) {
            File file2 = this.d;
            if (file2 != null) {
                boolean zA = k4.a(file2);
                if (e2.a()) {
                    e2.a(this.f, "UploadTask: deleteFlag=" + zA + ", fileName=" + name);
                }
            }
        } else {
            e();
        }
        b2.a(this.f96c, this.d, this.e, z);
        return z;
    }

    public final void e() {
        String strA;
        if (this.f96c.s() == z1.b.OnLine && this.f96c.y() && this.d == null) {
            strA = a2.a(this.f96c);
            k4.a(new File(this.f96c.a(), strA), this.e, false);
        } else {
            strA = "ignored";
        }
        if (e2.a()) {
            String str = this.f;
            StringBuilder sb = new StringBuilder("UploadTask: writeToFileAfterFailed: writeFileName=");
            sb.append(strA);
            sb.append(", lenBytes=");
            sb.append(this.e.length);
            sb.append(", isFile=");
            sb.append(this.d != null);
            e2.a(str, sb.toString());
        }
    }
}
