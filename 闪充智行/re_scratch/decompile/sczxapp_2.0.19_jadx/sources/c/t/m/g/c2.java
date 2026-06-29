package c.t.m.g;

import c.t.m.g.y4;
import com.taobao.weex.el.parse.Operators;
import java.io.File;
import java.util.Comparator;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class c2 extends r4 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z1 f89c;
    public final boolean d;
    public final String e;
    public long f;
    public long g;
    public long h;

    /* JADX INFO: compiled from: TML */
    public class a implements Comparator<File> {
        public a(c2 c2Var) {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(File file, File file2) {
            long jLastModified = file.lastModified() - file2.lastModified();
            if (jLastModified > 0) {
                return -1;
            }
            return jLastModified < 0 ? 1 : 0;
        }
    }

    public c2(z1 z1Var, boolean z, String str) {
        this.f89c = z1Var;
        this.d = z;
        this.e = str;
    }

    public final void a(y4.a aVar) {
        y4.a aVar2;
        y4.a aVarC = aVar;
        if (this.d) {
            this.h = Long.MAX_VALUE;
            this.g = Long.MAX_VALUE;
            this.f = Long.MAX_VALUE;
            aVar2 = aVar;
        } else {
            if (aVar == null) {
                aVarC = y4.c();
            }
            if (aVarC == y4.a.NETWORK_NONE) {
                this.h = 0L;
                this.g = 0L;
                this.f = 0L;
                aVar2 = aVarC;
            } else {
                char c2 = aVarC == y4.a.NETWORK_MOBILE ? (char) 0 : (char) 1;
                this.f = this.f89c.p()[c2];
                this.g = this.f89c.q()[c2];
                this.h = this.f89c.r();
                aVar2 = aVarC;
            }
        }
        if (e2.a()) {
            String str = this.e;
            StringBuilder sb = new StringBuilder("UploadLocalDirTask: updateMaxUploadSize: forceUpload=");
            sb.append(this.d);
            sb.append(", netStatus=");
            Object obj = aVar2;
            if (aVar2 == null) {
                obj = "null";
            }
            sb.append(obj);
            sb.append(", maxUploadSize[Once, 1Day, 1Month]=[");
            sb.append(this.f);
            sb.append(", ");
            sb.append(this.g);
            sb.append(", ");
            sb.append(this.h);
            sb.append(Operators.ARRAY_END_STR);
            e2.a(str, sb.toString());
        }
    }

    @Override // c.t.m.g.r4
    public void c() {
        try {
            d();
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a(this.e, "UploadLocalDirTask: runInnerSync error.", th);
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:118:0x034f, code lost:
    
        r6 = r17;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void d() {
        /*
            Method dump skipped, instruction units count: 866
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.c2.d():void");
    }
}
