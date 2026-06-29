package c.t.m.g;

import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r2 {
    public final byte[] a;
    public File b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public FileOutputStream f172c;
    public BufferedOutputStream d;
    public StringBuilder e;
    public s2 f;
    public String g;
    public int h;
    public boolean i;
    public long j;
    public String k;
    public boolean l;
    public boolean m;
    public int n;
    public int o;

    /* JADX INFO: compiled from: TML */
    public class a extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f173c;

        public a(String str) {
            this.f173c = str;
        }

        @Override // c.t.m.g.r4
        public void c() {
            try {
                StringBuilder sb = new StringBuilder();
                String str = this.f173c;
                sb.append(str.substring(0, str.length() - r2.this.k.length()));
                sb.append(".gzip");
                y3.a(new File(this.f173c), new File(sb.toString()), true);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    public r2(File file) throws IOException {
        this(file, 5120);
    }

    public File b() {
        File file;
        synchronized (this.a) {
            file = this.b;
        }
        return file;
    }

    public final void c() {
        File file = new File(this.g + "_" + this.n + this.k);
        while (file.exists()) {
            this.n++;
            file = new File(this.g + "_" + this.n + this.k);
        }
        boolean zRenameTo = this.b.renameTo(file);
        if (u4.a()) {
            u4.a("FileWriterWrapper", "rename " + this.b.getName() + " to " + file.getName() + ": " + zRenameTo);
        }
        String absolutePath = file.getAbsolutePath();
        if (this.m && !b5.a(absolutePath)) {
            if (u4.a()) {
                u4.a("FileWriterWrapper", "compress file: " + absolutePath);
            }
            h5.a(new a(absolutePath));
        }
        this.n++;
    }

    public r2(File file, int i) throws IOException {
        this.a = new byte[0];
        this.g = "";
        this.h = 0;
        this.i = false;
        this.j = Long.MAX_VALUE;
        this.k = "";
        this.l = false;
        this.m = false;
        this.n = 1;
        this.o = 0;
        a(file, i);
    }

    public final void a(File file, int i) throws IOException {
        this.b = file;
        File parentFile = file == null ? null : file.getParentFile();
        if ((parentFile == null || !parentFile.exists()) && !parentFile.mkdirs()) {
            return;
        }
        this.g = file.getAbsolutePath();
        this.h = i;
        if (u4.a()) {
            u4.a("FileWriterWrapper", "create file:" + file.getAbsolutePath() + ",bufSize:" + i);
        }
        this.e = new StringBuilder(i);
        this.f172c = new FileOutputStream(file, true);
        this.d = new BufferedOutputStream(this.f172c, 5120);
    }

    public void a(String str) throws IOException {
        synchronized (this.a) {
            StringBuilder sb = this.e;
            if (sb != null) {
                sb.append(str);
                if (this.e.length() >= this.h) {
                    a(this.e.toString().getBytes("UTF-8"));
                    this.e.setLength(0);
                }
            }
        }
    }

    public void a(byte[] bArr) throws IOException {
        synchronized (this.a) {
            if (this.d == null) {
                return;
            }
            s2 s2Var = this.f;
            this.d.write(s2Var == null ? bArr : s2Var.a(bArr));
            if (this.i) {
                int length = this.o + bArr.length;
                this.o = length;
                if (length >= 5120) {
                    this.o = 0;
                    File fileB = b();
                    if ((fileB == null ? 0L : fileB.length()) >= this.j) {
                        this.d.close();
                        this.f172c.close();
                        c();
                        a(new File(this.g), this.h);
                    }
                }
            }
        }
    }

    public void a() throws IOException {
        synchronized (this.a) {
            if (this.d == null) {
                return;
            }
            a(this.e.toString().getBytes("UTF-8"));
            this.e.setLength(0);
            if (u4.a()) {
                u4.a("FileWriterWrapper", this.b.getAbsolutePath() + " close(). length=" + this.b.length());
            }
            this.d.close();
            this.f172c.close();
            if (this.i && this.l) {
                c();
            }
            this.n = 1;
            this.d = null;
            this.f172c = null;
        }
    }

    public void a(s2 s2Var) {
        synchronized (this.a) {
            this.f = s2Var;
        }
    }
}
