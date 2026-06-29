package io.dcloud.p058h.p065b;

import com.facebook.cache.disk.DefaultDiskStorage;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.JSUtil;
import java.io.BufferedWriter;
import java.io.Closeable;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* JADX INFO: renamed from: io.dcloud.h.b.a */
/* JADX INFO: loaded from: classes2.dex */
public final class C2479a implements Closeable {

    /* JADX INFO: renamed from: a */
    static final Pattern f6352a = Pattern.compile("[a-z0-9_-]{1,64}");

    /* JADX INFO: renamed from: b */
    private static final OutputStream f6353b = new b();

    /* JADX INFO: renamed from: c */
    private final File f6354c;

    /* JADX INFO: renamed from: d */
    private final File f6355d;

    /* JADX INFO: renamed from: e */
    private final File f6356e;

    /* JADX INFO: renamed from: f */
    private final File f6357f;

    /* JADX INFO: renamed from: g */
    private final int f6358g;

    /* JADX INFO: renamed from: h */
    private long f6359h;

    /* JADX INFO: renamed from: i */
    private final int f6360i;

    /* JADX INFO: renamed from: k */
    private Writer f6362k;

    /* JADX INFO: renamed from: m */
    private int f6364m;

    /* JADX INFO: renamed from: j */
    private long f6361j = 0;

    /* JADX INFO: renamed from: l */
    private final LinkedHashMap<String, d> f6363l = new LinkedHashMap<>(0, 0.75f, true);

    /* JADX INFO: renamed from: n */
    private long f6365n = 0;

    /* JADX INFO: renamed from: o */
    final ThreadPoolExecutor f6366o = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue());

    /* JADX INFO: renamed from: p */
    private final Callable<Void> f6367p = new a();

    /* JADX INFO: renamed from: io.dcloud.h.b.a$a */
    class a implements Callable<Void> {
        a() {
        }

        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void call() throws Exception {
            synchronized (C2479a.this) {
                if (C2479a.this.f6362k == null) {
                    return null;
                }
                C2479a.this.m6582h();
                if (C2479a.this.m6575d()) {
                    C2479a.this.m6581g();
                    C2479a.this.f6364m = 0;
                }
                return null;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.b.a$b */
    class b extends OutputStream {
        b() {
        }

        @Override // java.io.OutputStream
        public void write(int i) throws IOException {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.b.a$c */
    public final class c {

        /* JADX INFO: renamed from: a */
        private final d f6369a;

        /* JADX INFO: renamed from: b */
        private final boolean[] f6370b;

        /* JADX INFO: renamed from: c */
        private boolean f6371c;

        /* JADX INFO: renamed from: d */
        private boolean f6372d;

        /* synthetic */ c(C2479a c2479a, d dVar, a aVar) {
            this(dVar);
        }

        /* JADX INFO: renamed from: io.dcloud.h.b.a$c$a */
        private class a extends FilterOutputStream {
            /* synthetic */ a(c cVar, OutputStream outputStream, a aVar) {
                this(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
                try {
                    ((FilterOutputStream) this).out.close();
                } catch (IOException unused) {
                    c.this.f6371c = true;
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
            public void flush() {
                try {
                    ((FilterOutputStream) this).out.flush();
                } catch (IOException unused) {
                    c.this.f6371c = true;
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public void write(int i) {
                try {
                    ((FilterOutputStream) this).out.write(i);
                } catch (IOException unused) {
                    c.this.f6371c = true;
                }
            }

            private a(OutputStream outputStream) {
                super(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public void write(byte[] bArr, int i, int i2) {
                try {
                    ((FilterOutputStream) this).out.write(bArr, i, i2);
                } catch (IOException unused) {
                    c.this.f6371c = true;
                }
            }
        }

        private c(d dVar) {
            this.f6369a = dVar;
            this.f6370b = dVar.f6377c ? null : new boolean[C2479a.this.f6360i];
        }

        /* JADX INFO: renamed from: a */
        public OutputStream m6591a(int i) throws IOException {
            FileOutputStream fileOutputStream;
            a aVar;
            synchronized (C2479a.this) {
                if (this.f6369a.f6378d == this) {
                    if (!this.f6369a.f6377c) {
                        this.f6370b[i] = true;
                    }
                    File fileM6607b = this.f6369a.m6607b(i);
                    try {
                        fileOutputStream = new FileOutputStream(fileM6607b);
                    } catch (FileNotFoundException unused) {
                        C2479a.this.f6354c.mkdirs();
                        try {
                            fileOutputStream = new FileOutputStream(fileM6607b);
                        } catch (FileNotFoundException unused2) {
                            return C2479a.f6353b;
                        }
                    }
                    aVar = new a(this, fileOutputStream, null);
                } else {
                    throw new IllegalStateException();
                }
            }
            return aVar;
        }

        /* JADX INFO: renamed from: b */
        public void m6593b() throws IOException {
            if (this.f6371c) {
                C2479a.this.m6565a(this, false);
                C2479a.this.m6586d(this.f6369a.f6375a);
            } else {
                C2479a.this.m6565a(this, true);
            }
            this.f6372d = true;
        }

        /* JADX INFO: renamed from: a */
        public void m6592a() throws IOException {
            C2479a.this.m6565a(this, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.b.a$d */
    private final class d {

        /* JADX INFO: renamed from: a */
        private final String f6375a;

        /* JADX INFO: renamed from: b */
        private final long[] f6376b;

        /* JADX INFO: renamed from: c */
        private boolean f6377c;

        /* JADX INFO: renamed from: d */
        private c f6378d;

        /* JADX INFO: renamed from: e */
        private long f6379e;

        /* synthetic */ d(C2479a c2479a, String str, a aVar) {
            this(str);
        }

        private d(String str) {
            this.f6375a = str;
            this.f6376b = new long[C2479a.this.f6360i];
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: b */
        public void m6601b(String[] strArr) throws IOException {
            if (strArr.length != C2479a.this.f6360i) {
                throw m6596a(strArr);
            }
            for (int i = 0; i < strArr.length; i++) {
                try {
                    this.f6376b[i] = Long.parseLong(strArr[i]);
                } catch (NumberFormatException unused) {
                    throw m6596a(strArr);
                }
            }
        }

        /* JADX INFO: renamed from: a */
        public String m6606a() throws IOException {
            StringBuilder sb = new StringBuilder();
            for (long j : this.f6376b) {
                sb.append(' ');
                sb.append(j);
            }
            return sb.toString();
        }

        /* JADX INFO: renamed from: a */
        private IOException m6596a(String[] strArr) throws IOException {
            throw new IOException("unexpected journal line: " + Arrays.toString(strArr));
        }

        /* JADX INFO: renamed from: a */
        public File m6605a(int i) {
            return new File(C2479a.this.f6354c, this.f6375a + Operators.DOT_STR + i);
        }

        /* JADX INFO: renamed from: b */
        public File m6607b(int i) {
            return new File(C2479a.this.f6354c, this.f6375a + Operators.DOT_STR + i + DefaultDiskStorage.FileType.TEMP);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.b.a$e */
    public final class e implements Closeable {

        /* JADX INFO: renamed from: a */
        private final String f6381a;

        /* JADX INFO: renamed from: b */
        private final long f6382b;

        /* JADX INFO: renamed from: c */
        private final InputStream[] f6383c;

        /* JADX INFO: renamed from: d */
        private final long[] f6384d;

        /* synthetic */ e(C2479a c2479a, String str, long j, InputStream[] inputStreamArr, long[] jArr, a aVar) {
            this(str, j, inputStreamArr, jArr);
        }

        /* JADX INFO: renamed from: a */
        public InputStream m6608a(int i) {
            return this.f6383c[i];
        }

        /* JADX INFO: renamed from: b */
        public String m6609b(int i) throws IOException {
            return C2479a.m6569b(m6608a(i));
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            for (InputStream inputStream : this.f6383c) {
                C2481c.m6614a(inputStream);
            }
        }

        private e(String str, long j, InputStream[] inputStreamArr, long[] jArr) {
            this.f6381a = str;
            this.f6382b = j;
            this.f6383c = inputStreamArr;
            this.f6384d = jArr;
        }
    }

    private C2479a(File file, int i, int i2, long j) {
        this.f6354c = file;
        this.f6358g = i;
        this.f6355d = new File(file, "journal");
        this.f6356e = new File(file, "journal.tmp");
        this.f6357f = new File(file, "journal.bkp");
        this.f6360i = i2;
        this.f6359h = j;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        if (this.f6362k == null) {
            return;
        }
        for (d dVar : new ArrayList(this.f6363l.values())) {
            if (dVar.f6378d != null) {
                dVar.f6378d.m6592a();
            }
        }
        m6582h();
        this.f6362k.close();
        this.f6362k = null;
    }

    public synchronized void flush() throws IOException {
        m6570b();
        m6582h();
        this.f6362k.flush();
    }

    /* JADX INFO: renamed from: c */
    private void m6573c(String str) throws IOException {
        String strSubstring;
        int iIndexOf = str.indexOf(32);
        if (iIndexOf == -1) {
            throw new IOException("unexpected journal line: " + str);
        }
        int i = iIndexOf + 1;
        int iIndexOf2 = str.indexOf(32, i);
        if (iIndexOf2 == -1) {
            strSubstring = str.substring(i);
            if (iIndexOf == 6 && str.startsWith("REMOVE")) {
                this.f6363l.remove(strSubstring);
                return;
            }
        } else {
            strSubstring = str.substring(i, iIndexOf2);
        }
        d dVar = this.f6363l.get(strSubstring);
        a aVar = null;
        if (dVar == null) {
            dVar = new d(this, strSubstring, aVar);
            this.f6363l.put(strSubstring, dVar);
        }
        if (iIndexOf2 != -1 && iIndexOf == 5 && str.startsWith("CLEAN")) {
            String[] strArrSplit = str.substring(iIndexOf2 + 1).split(Operators.SPACE_STR);
            dVar.f6377c = true;
            dVar.f6378d = null;
            dVar.m6601b(strArrSplit);
            return;
        }
        if (iIndexOf2 == -1 && iIndexOf == 5 && str.startsWith("DIRTY")) {
            dVar.f6378d = new c(this, dVar, aVar);
        } else {
            if (iIndexOf2 == -1 && iIndexOf == 4 && str.startsWith("READ")) {
                return;
            }
            throw new IOException("unexpected journal line: " + str);
        }
    }

    /* JADX INFO: renamed from: e */
    private void m6576e() throws IOException {
        m6567a(this.f6356e);
        Iterator<d> it = this.f6363l.values().iterator();
        while (it.hasNext()) {
            d next = it.next();
            int i = 0;
            if (next.f6378d == null) {
                while (i < this.f6360i) {
                    this.f6361j += next.f6376b[i];
                    i++;
                }
            } else {
                next.f6378d = null;
                while (i < this.f6360i) {
                    m6567a(next.m6605a(i));
                    m6567a(next.m6607b(i));
                    i++;
                }
                it.remove();
            }
        }
    }

    /* JADX INFO: renamed from: f */
    private void m6579f() throws IOException {
        C2480b c2480b = new C2480b(new FileInputStream(this.f6355d), C2481c.f6392a);
        try {
            String strM6612b = c2480b.m6612b();
            String strM6612b2 = c2480b.m6612b();
            String strM6612b3 = c2480b.m6612b();
            String strM6612b4 = c2480b.m6612b();
            String strM6612b5 = c2480b.m6612b();
            if (!"libcore.io.DiskLruCache".equals(strM6612b) || !"1".equals(strM6612b2) || !Integer.toString(this.f6358g).equals(strM6612b3) || !Integer.toString(this.f6360i).equals(strM6612b4) || !"".equals(strM6612b5)) {
                throw new IOException("unexpected journal header: [" + strM6612b + ", " + strM6612b2 + ", " + strM6612b4 + ", " + strM6612b5 + Operators.ARRAY_END_STR);
            }
            int i = 0;
            while (true) {
                try {
                    m6573c(c2480b.m6612b());
                    i++;
                } catch (EOFException unused) {
                    this.f6364m = i - this.f6363l.size();
                    C2481c.m6614a(c2480b);
                    return;
                }
            }
        } catch (Throwable th) {
            C2481c.m6614a(c2480b);
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public synchronized void m6581g() throws IOException {
        Writer writer = this.f6362k;
        if (writer != null) {
            writer.close();
        }
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.f6356e), C2481c.f6392a));
        try {
            bufferedWriter.write("libcore.io.DiskLruCache");
            bufferedWriter.write("\n");
            bufferedWriter.write("1");
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.f6358g));
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.f6360i));
            bufferedWriter.write("\n");
            bufferedWriter.write("\n");
            for (d dVar : this.f6363l.values()) {
                if (dVar.f6378d != null) {
                    bufferedWriter.write("DIRTY " + dVar.f6375a + '\n');
                } else {
                    bufferedWriter.write("CLEAN " + dVar.f6375a + dVar.m6606a() + '\n');
                }
            }
            bufferedWriter.close();
            if (this.f6355d.exists()) {
                m6568a(this.f6355d, this.f6357f, true);
            }
            m6568a(this.f6356e, this.f6355d, false);
            this.f6357f.delete();
            this.f6362k = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.f6355d, true), C2481c.f6392a));
        } catch (Throwable th) {
            bufferedWriter.close();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: h */
    public void m6582h() throws IOException {
        while (this.f6361j > this.f6359h) {
            m6586d(this.f6363l.entrySet().iterator().next().getKey());
        }
    }

    /* JADX INFO: renamed from: b */
    public synchronized e m6584b(String str) throws IOException {
        InputStream inputStream;
        m6570b();
        m6577e(str);
        d dVar = this.f6363l.get(str);
        if (dVar == null) {
            return null;
        }
        if (!dVar.f6377c) {
            return null;
        }
        InputStream[] inputStreamArr = new InputStream[this.f6360i];
        for (int i = 0; i < this.f6360i; i++) {
            try {
                inputStreamArr[i] = new FileInputStream(dVar.m6605a(i));
            } catch (FileNotFoundException unused) {
                for (int i2 = 0; i2 < this.f6360i && (inputStream = inputStreamArr[i2]) != null; i2++) {
                    C2481c.m6614a(inputStream);
                }
                return null;
            }
        }
        this.f6364m++;
        this.f6362k.append((CharSequence) ("READ " + str + '\n'));
        if (m6575d()) {
            this.f6366o.submit(this.f6367p);
        }
        return new e(this, str, dVar.f6379e, inputStreamArr, dVar.f6376b, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public boolean m6575d() {
        int i = this.f6364m;
        return i >= 2000 && i >= this.f6363l.size();
    }

    /* JADX INFO: renamed from: d */
    public synchronized boolean m6586d(String str) throws IOException {
        m6570b();
        m6577e(str);
        d dVar = this.f6363l.get(str);
        if (dVar != null && dVar.f6378d == null) {
            for (int i = 0; i < this.f6360i; i++) {
                File fileM6605a = dVar.m6605a(i);
                if (fileM6605a.exists() && !fileM6605a.delete()) {
                    throw new IOException("failed to delete " + fileM6605a);
                }
                this.f6361j -= dVar.f6376b[i];
                dVar.f6376b[i] = 0;
            }
            this.f6364m++;
            this.f6362k.append((CharSequence) ("REMOVE " + str + '\n'));
            this.f6363l.remove(str);
            if (m6575d()) {
                this.f6366o.submit(this.f6367p);
            }
            return true;
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static C2479a m6561a(File file, int i, int i2, long j) throws IOException {
        if (j <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        if (i2 > 0) {
            File file2 = new File(file, "journal.bkp");
            if (file2.exists()) {
                File file3 = new File(file, "journal");
                if (file3.exists()) {
                    file2.delete();
                } else {
                    m6568a(file2, file3, false);
                }
            }
            C2479a c2479a = new C2479a(file, i, i2, j);
            if (c2479a.f6355d.exists()) {
                try {
                    c2479a.m6579f();
                    c2479a.m6576e();
                    c2479a.f6362k = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(c2479a.f6355d, true), C2481c.f6392a));
                    return c2479a;
                } catch (IOException e2) {
                    System.out.println("DiskLruCache " + file + " is corrupt: " + e2.getMessage() + ", removing");
                    c2479a.m6585c();
                }
            }
            file.mkdirs();
            C2479a c2479a2 = new C2479a(file, i, i2, j);
            c2479a2.m6581g();
            return c2479a2;
        }
        throw new IllegalArgumentException("valueCount <= 0");
    }

    /* JADX INFO: renamed from: e */
    private void m6577e(String str) {
        if (f6352a.matcher(str).matches()) {
            return;
        }
        throw new IllegalArgumentException("keys must match regex [a-z0-9_-]{1,64}: \"" + str + JSUtil.QUOTE);
    }

    /* JADX INFO: renamed from: c */
    public void m6585c() throws IOException {
        close();
        C2481c.m6615a(this.f6354c);
    }

    /* JADX INFO: renamed from: b */
    private void m6570b() {
        if (this.f6362k == null) {
            throw new IllegalStateException("cache is closed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static String m6569b(InputStream inputStream) throws IOException {
        return C2481c.m6613a((Reader) new InputStreamReader(inputStream, C2481c.f6393b));
    }

    /* JADX INFO: renamed from: a */
    private static void m6567a(File file) throws IOException {
        if (file.exists() && !file.delete()) {
            throw new IOException();
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m6568a(File file, File file2, boolean z) throws IOException {
        if (z) {
            m6567a(file2);
        }
        if (!file.renameTo(file2)) {
            throw new IOException();
        }
    }

    /* JADX INFO: renamed from: a */
    public c m6583a(String str) throws IOException {
        return m6560a(str, -1L);
    }

    /* JADX INFO: renamed from: a */
    private synchronized c m6560a(String str, long j) throws IOException {
        m6570b();
        m6577e(str);
        d dVar = this.f6363l.get(str);
        a aVar = null;
        if (j != -1 && (dVar == null || dVar.f6379e != j)) {
            return null;
        }
        if (dVar != null) {
            if (dVar.f6378d != null) {
                return null;
            }
        } else {
            dVar = new d(this, str, aVar);
            this.f6363l.put(str, dVar);
        }
        c cVar = new c(this, dVar, aVar);
        dVar.f6378d = cVar;
        this.f6362k.write("DIRTY " + str + '\n');
        this.f6362k.flush();
        return cVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public synchronized void m6565a(c cVar, boolean z) throws IOException {
        d dVar = cVar.f6369a;
        if (dVar.f6378d == cVar) {
            if (z && !dVar.f6377c) {
                for (int i = 0; i < this.f6360i; i++) {
                    if (cVar.f6370b[i]) {
                        if (!dVar.m6607b(i).exists()) {
                            cVar.m6592a();
                            return;
                        }
                    } else {
                        cVar.m6592a();
                        throw new IllegalStateException("Newly created entry didn't create value for index " + i);
                    }
                }
            }
            for (int i2 = 0; i2 < this.f6360i; i2++) {
                File fileM6607b = dVar.m6607b(i2);
                if (z) {
                    if (fileM6607b.exists()) {
                        File fileM6605a = dVar.m6605a(i2);
                        fileM6607b.renameTo(fileM6605a);
                        long j = dVar.f6376b[i2];
                        long length = fileM6605a.length();
                        dVar.f6376b[i2] = length;
                        this.f6361j = (this.f6361j - j) + length;
                    }
                } else {
                    m6567a(fileM6607b);
                }
            }
            this.f6364m++;
            dVar.f6378d = null;
            if (!(dVar.f6377c | z)) {
                this.f6363l.remove(dVar.f6375a);
                this.f6362k.write("REMOVE " + dVar.f6375a + '\n');
            } else {
                dVar.f6377c = true;
                this.f6362k.write("CLEAN " + dVar.f6375a + dVar.m6606a() + '\n');
                if (z) {
                    long j2 = this.f6365n;
                    this.f6365n = 1 + j2;
                    dVar.f6379e = j2;
                }
            }
            this.f6362k.flush();
            if (this.f6361j > this.f6359h || m6575d()) {
                this.f6366o.submit(this.f6367p);
            }
            return;
        }
        throw new IllegalStateException();
    }
}
