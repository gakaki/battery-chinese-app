package com.amap.api.col.p1093sl;

import com.facebook.cache.disk.DefaultDiskStorage;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.JSUtil;
import io.dcloud.feature.p053gg.dcloud.ADSim;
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
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Pattern;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ks */
/* JADX INFO: compiled from: DiskLruCache.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0781ks implements Closeable {

    /* JADX INFO: renamed from: a */
    static final Pattern f1982a = Pattern.compile("[a-z0-9_-]{1,120}");

    /* JADX INFO: renamed from: b */
    public static final Charset f1983b = Charset.forName("US-ASCII");

    /* JADX INFO: renamed from: c */
    static final Charset f1984c = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: d */
    static ThreadPoolExecutor f1985d;

    /* JADX INFO: renamed from: r */
    private static final ThreadFactory f1986r;

    /* JADX INFO: renamed from: t */
    private static final OutputStream f1987t;

    /* JADX INFO: renamed from: e */
    private final File f1988e;

    /* JADX INFO: renamed from: f */
    private final File f1989f;

    /* JADX INFO: renamed from: g */
    private final File f1990g;

    /* JADX INFO: renamed from: h */
    private final File f1991h;

    /* JADX INFO: renamed from: j */
    private long f1993j;

    /* JADX INFO: renamed from: m */
    private Writer f1996m;

    /* JADX INFO: renamed from: p */
    private int f1999p;

    /* JADX INFO: renamed from: l */
    private long f1995l = 0;

    /* JADX INFO: renamed from: n */
    private int f1997n = 1000;

    /* JADX INFO: renamed from: o */
    private final LinkedHashMap<String, c> f1998o = new LinkedHashMap<>(0, 0.75f, true);

    /* JADX INFO: renamed from: q */
    private long f2000q = 0;

    /* JADX INFO: renamed from: s */
    private final Callable<Void> f2001s = new Callable<Void>() { // from class: com.amap.api.col.3sl.ks.2
        /* JADX INFO: Access modifiers changed from: private */
        @Override // java.util.concurrent.Callable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void call() throws Exception {
            synchronized (C0781ks.this) {
                if (C0781ks.this.f1996m == null) {
                    return null;
                }
                C0781ks.this.m3022l();
                if (C0781ks.this.m3020j()) {
                    C0781ks.this.m3019i();
                    C0781ks.m3011e(C0781ks.this);
                }
                return null;
            }
        }
    };

    /* JADX INFO: renamed from: i */
    private final int f1992i = 1;

    /* JADX INFO: renamed from: k */
    private final int f1994k = 1;

    /* JADX INFO: renamed from: a */
    public final void m3024a(int i) {
        if (i < 10) {
            i = 10;
        } else if (i > 10000) {
            i = ADSim.INTISPLSH;
        }
        this.f1997n = i;
    }

    /* JADX INFO: renamed from: b */
    public final File m3026b() {
        return this.f1988e;
    }

    /* JADX INFO: renamed from: e */
    static /* synthetic */ int m3011e(C0781ks c0781ks) {
        c0781ks.f1999p = 0;
        return 0;
    }

    static {
        ThreadFactory threadFactory = new ThreadFactory() { // from class: com.amap.api.col.3sl.ks.1

            /* JADX INFO: renamed from: a */
            private final AtomicInteger f2002a = new AtomicInteger(1);

            @Override // java.util.concurrent.ThreadFactory
            public final Thread newThread(Runnable runnable) {
                return new Thread(runnable, "disklrucache#" + this.f2002a.getAndIncrement());
            }
        };
        f1986r = threadFactory;
        f1985d = new ThreadPoolExecutor(0, 1, 60L, TimeUnit.SECONDS, new LinkedBlockingQueue(), threadFactory);
        f1987t = new OutputStream() { // from class: com.amap.api.col.3sl.ks.3
            @Override // java.io.OutputStream
            public final void write(int i) throws IOException {
            }
        };
    }

    /* JADX INFO: renamed from: a */
    public static void m3000a() {
        ThreadPoolExecutor threadPoolExecutor = f1985d;
        if (threadPoolExecutor == null || threadPoolExecutor.isShutdown()) {
            return;
        }
        f1985d.shutdown();
    }

    /* JADX INFO: renamed from: f */
    private static ThreadPoolExecutor m3015f() {
        try {
            ThreadPoolExecutor threadPoolExecutor = f1985d;
            if (threadPoolExecutor == null || threadPoolExecutor.isShutdown()) {
                f1985d = new ThreadPoolExecutor(0, 1, 60L, TimeUnit.SECONDS, new LinkedBlockingQueue(256), f1986r);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return f1985d;
    }

    private C0781ks(File file, long j) {
        this.f1988e = file;
        this.f1989f = new File(file, "journal");
        this.f1990g = new File(file, "journal.tmp");
        this.f1991h = new File(file, "journal.bkp");
        this.f1993j = j;
    }

    /* JADX INFO: renamed from: a */
    public static C0781ks m2998a(File file, long j) throws IOException {
        if (j <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        File file2 = new File(file, "journal.bkp");
        if (file2.exists()) {
            File file3 = new File(file, "journal");
            if (file3.exists()) {
                file2.delete();
            } else {
                m3005a(file2, file3, false);
            }
        }
        C0781ks c0781ks = new C0781ks(file, j);
        if (c0781ks.f1989f.exists()) {
            try {
                c0781ks.m3017g();
                c0781ks.m3018h();
                c0781ks.f1996m = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(c0781ks.f1989f, true), f1983b));
                return c0781ks;
            } catch (Throwable unused) {
                c0781ks.m3029d();
            }
        }
        file.mkdirs();
        C0781ks c0781ks2 = new C0781ks(file, j);
        c0781ks2.m3019i();
        return c0781ks2;
    }

    /* JADX INFO: renamed from: g */
    private void m3017g() throws IOException {
        String strM3053a;
        String strSubstring;
        C0782kt c0782kt = new C0782kt(new FileInputStream(this.f1989f), f1983b);
        try {
            String strM3053a2 = c0782kt.m3053a();
            String strM3053a3 = c0782kt.m3053a();
            String strM3053a4 = c0782kt.m3053a();
            String strM3053a5 = c0782kt.m3053a();
            String strM3053a6 = c0782kt.m3053a();
            if (!"libcore.io.DiskLruCache".equals(strM3053a2) || !"1".equals(strM3053a3) || !Integer.toString(this.f1992i).equals(strM3053a4) || !Integer.toString(this.f1994k).equals(strM3053a5) || !"".equals(strM3053a6)) {
                throw new IOException("unexpected journal header: [" + strM3053a2 + ", " + strM3053a3 + ", " + strM3053a5 + ", " + strM3053a6 + Operators.ARRAY_END_STR);
            }
            byte b2 = 0;
            int i = 0;
            while (true) {
                try {
                    strM3053a = c0782kt.m3053a();
                    int iIndexOf = strM3053a.indexOf(32);
                    if (iIndexOf == -1) {
                        throw new IOException("unexpected journal line: ".concat(String.valueOf(strM3053a)));
                    }
                    int i2 = iIndexOf + 1;
                    int iIndexOf2 = strM3053a.indexOf(32, i2);
                    if (iIndexOf2 == -1) {
                        strSubstring = strM3053a.substring(i2);
                        if (iIndexOf == 6 && strM3053a.startsWith("REMOVE")) {
                            this.f1998o.remove(strSubstring);
                        }
                        i++;
                    } else {
                        strSubstring = strM3053a.substring(i2, iIndexOf2);
                    }
                    c cVar = this.f1998o.get(strSubstring);
                    if (cVar == null) {
                        cVar = new c(this, strSubstring, b2);
                        this.f1998o.put(strSubstring, cVar);
                    }
                    if (iIndexOf2 != -1 && iIndexOf == 5 && strM3053a.startsWith("CLEAN")) {
                        String[] strArrSplit = strM3053a.substring(iIndexOf2 + 1).split(Operators.SPACE_STR);
                        c.m3042a(cVar);
                        cVar.f2019e = null;
                        c.m3041a(cVar, strArrSplit);
                    } else if (iIndexOf2 == -1 && iIndexOf == 5 && strM3053a.startsWith("DIRTY")) {
                        cVar.f2019e = new a(this, cVar, b2);
                    } else if (iIndexOf2 != -1 || iIndexOf != 4 || !strM3053a.startsWith("READ")) {
                        break;
                    }
                    i++;
                } catch (EOFException unused) {
                    this.f1999p = i - this.f1998o.size();
                    m3003a(c0782kt);
                    return;
                }
            }
            throw new IOException("unexpected journal line: ".concat(String.valueOf(strM3053a)));
        } catch (Throwable th) {
            m3003a(c0782kt);
            throw th;
        }
    }

    /* JADX INFO: renamed from: h */
    private void m3018h() throws IOException {
        m3004a(this.f1990g);
        Iterator<c> it = this.f1998o.values().iterator();
        while (it.hasNext()) {
            c next = it.next();
            int i = 0;
            if (next.f2019e == null) {
                while (i < this.f1994k) {
                    this.f1995l += next.f2017c[i];
                    i++;
                }
            } else {
                next.f2019e = null;
                while (i < this.f1994k) {
                    m3004a(next.m3048a(i));
                    m3004a(next.m3050b(i));
                    i++;
                }
                it.remove();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: i */
    public synchronized void m3019i() throws IOException {
        Writer writer = this.f1996m;
        if (writer != null) {
            writer.close();
        }
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.f1990g), f1983b));
        try {
            bufferedWriter.write("libcore.io.DiskLruCache");
            bufferedWriter.write("\n");
            bufferedWriter.write("1");
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.f1992i));
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.f1994k));
            bufferedWriter.write("\n");
            bufferedWriter.write("\n");
            for (c cVar : this.f1998o.values()) {
                if (cVar.f2019e != null) {
                    bufferedWriter.write("DIRTY " + cVar.f2016b + '\n');
                } else {
                    bufferedWriter.write("CLEAN " + cVar.f2016b + cVar.m3049a() + '\n');
                }
            }
            bufferedWriter.close();
            if (this.f1989f.exists()) {
                m3005a(this.f1989f, this.f1991h, true);
            }
            m3005a(this.f1990g, this.f1989f, false);
            this.f1991h.delete();
            this.f1996m = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.f1989f, true), f1983b));
        } catch (Throwable th) {
            bufferedWriter.close();
            throw th;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3004a(File file) throws IOException {
        if (file.exists() && !file.delete()) {
            throw new IOException();
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3005a(File file, File file2, boolean z) throws IOException {
        if (z) {
            m3004a(file2);
        }
        if (!file.renameTo(file2)) {
            throw new IOException();
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized b m3023a(String str) throws IOException {
        InputStream inputStream;
        m3021k();
        m3013e(str);
        c cVar = this.f1998o.get(str);
        if (cVar == null) {
            return null;
        }
        if (!cVar.f2018d) {
            return null;
        }
        InputStream[] inputStreamArr = new InputStream[this.f1994k];
        for (int i = 0; i < this.f1994k; i++) {
            try {
                inputStreamArr[i] = new FileInputStream(cVar.m3048a(i));
            } catch (FileNotFoundException unused) {
                for (int i2 = 0; i2 < this.f1994k && (inputStream = inputStreamArr[i2]) != null; i2++) {
                    m3003a(inputStream);
                }
                return null;
            }
        }
        this.f1999p++;
        this.f1996m.append((CharSequence) ("READ " + str + '\n'));
        if (m3020j()) {
            m3015f().submit(this.f2001s);
        }
        return new b(this, str, cVar.f2020f, inputStreamArr, cVar.f2017c, (byte) 0);
    }

    /* JADX INFO: renamed from: b */
    public final a m3025b(String str) throws IOException {
        return m3009d(str);
    }

    /* JADX INFO: renamed from: d */
    private synchronized a m3009d(String str) throws IOException {
        m3021k();
        m3013e(str);
        c cVar = this.f1998o.get(str);
        byte b2 = 0;
        if (cVar == null) {
            cVar = new c(this, str, b2);
            this.f1998o.put(str, cVar);
        } else if (cVar.f2019e != null) {
            return null;
        }
        a aVar = new a(this, cVar, b2);
        cVar.f2019e = aVar;
        this.f1996m.write("DIRTY " + str + '\n');
        this.f1996m.flush();
        return aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public synchronized void m3001a(a aVar, boolean z) throws IOException {
        c cVar = aVar.f2005b;
        if (cVar.f2019e != aVar) {
            throw new IllegalStateException();
        }
        if (z && !cVar.f2018d) {
            for (int i = 0; i < this.f1994k; i++) {
                if (!aVar.f2006c[i]) {
                    aVar.m3036c();
                    throw new IllegalStateException("Newly created entry didn't create value for index ".concat(String.valueOf(i)));
                }
                if (!cVar.m3050b(i).exists()) {
                    aVar.m3036c();
                    return;
                }
            }
        }
        for (int i2 = 0; i2 < this.f1994k; i2++) {
            File fileM3050b = cVar.m3050b(i2);
            if (z) {
                if (fileM3050b.exists()) {
                    File fileM3048a = cVar.m3048a(i2);
                    fileM3050b.renameTo(fileM3048a);
                    long j = cVar.f2017c[i2];
                    long length = fileM3048a.length();
                    cVar.f2017c[i2] = length;
                    this.f1995l = (this.f1995l - j) + length;
                }
            } else {
                m3004a(fileM3050b);
            }
        }
        this.f1999p++;
        cVar.f2019e = null;
        if (cVar.f2018d | z) {
            c.m3042a(cVar);
            this.f1996m.write("CLEAN " + cVar.f2016b + cVar.m3049a() + '\n');
            if (z) {
                long j2 = this.f2000q;
                this.f2000q = 1 + j2;
                cVar.f2020f = j2;
            }
        } else {
            this.f1998o.remove(cVar.f2016b);
            this.f1996m.write("REMOVE " + cVar.f2016b + '\n');
        }
        this.f1996m.flush();
        if (this.f1995l > this.f1993j || m3020j()) {
            m3015f().submit(this.f2001s);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public boolean m3020j() {
        int i = this.f1999p;
        return i >= 2000 && i >= this.f1998o.size();
    }

    /* JADX INFO: renamed from: c */
    public final synchronized boolean m3028c(String str) throws IOException {
        m3021k();
        m3013e(str);
        c cVar = this.f1998o.get(str);
        if (cVar != null && cVar.f2019e == null) {
            for (int i = 0; i < this.f1994k; i++) {
                File fileM3048a = cVar.m3048a(i);
                if (fileM3048a.exists() && !fileM3048a.delete()) {
                    throw new IOException("failed to delete ".concat(String.valueOf(fileM3048a)));
                }
                this.f1995l -= cVar.f2017c[i];
                cVar.f2017c[i] = 0;
            }
            this.f1999p++;
            this.f1996m.append((CharSequence) ("REMOVE " + str + '\n'));
            this.f1998o.remove(str);
            if (m3020j()) {
                m3015f().submit(this.f2001s);
            }
            return true;
        }
        return false;
    }

    /* JADX INFO: renamed from: k */
    private void m3021k() {
        if (this.f1996m == null) {
            throw new IllegalStateException("cache is closed");
        }
    }

    /* JADX INFO: renamed from: c */
    public final synchronized void m3027c() throws IOException {
        m3021k();
        m3022l();
        this.f1996m.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() throws IOException {
        if (this.f1996m == null) {
            return;
        }
        for (c cVar : new ArrayList(this.f1998o.values())) {
            if (cVar.f2019e != null) {
                cVar.f2019e.m3036c();
            }
        }
        m3022l();
        this.f1996m.close();
        this.f1996m = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: l */
    public void m3022l() throws IOException {
        while (true) {
            if (this.f1995l <= this.f1993j && this.f1998o.size() <= this.f1997n) {
                return;
            } else {
                m3028c(this.f1998o.entrySet().iterator().next().getKey());
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m3029d() throws IOException {
        close();
        m3007b(this.f1988e);
    }

    /* JADX INFO: renamed from: e */
    private static void m3013e(String str) {
        if (f1982a.matcher(str).matches()) {
            return;
        }
        throw new IllegalArgumentException("keys must match regex [a-z0-9_-]{1,120}: \"" + str + JSUtil.QUOTE);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ks$b */
    /* JADX INFO: compiled from: DiskLruCache.java */
    public final class b implements Closeable {

        /* JADX INFO: renamed from: b */
        private final String f2011b;

        /* JADX INFO: renamed from: c */
        private final long f2012c;

        /* JADX INFO: renamed from: d */
        private final InputStream[] f2013d;

        /* JADX INFO: renamed from: e */
        private final long[] f2014e;

        /* synthetic */ b(C0781ks c0781ks, String str, long j, InputStream[] inputStreamArr, long[] jArr, byte b) {
            this(str, j, inputStreamArr, jArr);
        }

        private b(String str, long j, InputStream[] inputStreamArr, long[] jArr) {
            this.f2011b = str;
            this.f2012c = j;
            this.f2013d = inputStreamArr;
            this.f2014e = jArr;
        }

        /* JADX INFO: renamed from: a */
        public final InputStream m3037a() {
            return this.f2013d[0];
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            for (InputStream inputStream : this.f2013d) {
                C0781ks.m3003a(inputStream);
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ks$a */
    /* JADX INFO: compiled from: DiskLruCache.java */
    public final class a {

        /* JADX INFO: renamed from: b */
        private final c f2005b;

        /* JADX INFO: renamed from: c */
        private final boolean[] f2006c;

        /* JADX INFO: renamed from: d */
        private boolean f2007d;

        /* JADX INFO: renamed from: e */
        private boolean f2008e;

        /* synthetic */ a(C0781ks c0781ks, c cVar, byte b) {
            this(cVar);
        }

        /* JADX INFO: renamed from: c */
        static /* synthetic */ boolean m3033c(a aVar) {
            aVar.f2007d = true;
            return true;
        }

        private a(c cVar) {
            this.f2005b = cVar;
            this.f2006c = cVar.f2018d ? null : new boolean[C0781ks.this.f1994k];
        }

        /* JADX INFO: renamed from: a */
        public final OutputStream m3034a() throws IOException {
            FileOutputStream fileOutputStream;
            C3461a c3461a;
            if (C0781ks.this.f1994k <= 0) {
                throw new IllegalArgumentException("Expected index 0 to be greater than 0 and less than the maximum value count of " + C0781ks.this.f1994k);
            }
            synchronized (C0781ks.this) {
                if (this.f2005b.f2019e != this) {
                    throw new IllegalStateException();
                }
                byte b = 0;
                if (!this.f2005b.f2018d) {
                    this.f2006c[0] = true;
                }
                File fileM3050b = this.f2005b.m3050b(0);
                try {
                    fileOutputStream = new FileOutputStream(fileM3050b);
                } catch (FileNotFoundException unused) {
                    C0781ks.this.f1988e.mkdirs();
                    try {
                        fileOutputStream = new FileOutputStream(fileM3050b);
                    } catch (FileNotFoundException unused2) {
                        return C0781ks.f1987t;
                    }
                }
                c3461a = new C3461a(this, fileOutputStream, b);
            }
            return c3461a;
        }

        /* JADX INFO: renamed from: b */
        public final void m3035b() throws IOException {
            if (this.f2007d) {
                C0781ks.this.m3001a(this, false);
                C0781ks.this.m3028c(this.f2005b.f2016b);
            } else {
                C0781ks.this.m3001a(this, true);
            }
            this.f2008e = true;
        }

        /* JADX INFO: renamed from: c */
        public final void m3036c() throws IOException {
            C0781ks.this.m3001a(this, false);
        }

        /* JADX INFO: renamed from: com.amap.api.col.3sl.ks$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: DiskLruCache.java */
        private class C3461a extends FilterOutputStream {
            /* synthetic */ C3461a(a aVar, OutputStream outputStream, byte b) {
                this(outputStream);
            }

            private C3461a(OutputStream outputStream) {
                super(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public final void write(int i) {
                try {
                    this.out.write(i);
                } catch (IOException unused) {
                    a.m3033c(a.this);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public final void write(byte[] bArr, int i, int i2) {
                try {
                    this.out.write(bArr, i, i2);
                } catch (IOException unused) {
                    a.m3033c(a.this);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public final void close() {
                try {
                    this.out.close();
                } catch (IOException unused) {
                    a.m3033c(a.this);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
            public final void flush() {
                try {
                    this.out.flush();
                } catch (IOException unused) {
                    a.m3033c(a.this);
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m3007b(File file) throws IOException {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            throw new IOException("not a readable directory: ".concat(String.valueOf(file)));
        }
        for (File file2 : fileArrListFiles) {
            if (file2.isDirectory()) {
                m3007b(file2);
            }
            if (!file2.delete()) {
                throw new IOException("failed to delete file: ".concat(String.valueOf(file2)));
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m3003a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ks$c */
    /* JADX INFO: compiled from: DiskLruCache.java */
    private final class c {

        /* JADX INFO: renamed from: b */
        private final String f2016b;

        /* JADX INFO: renamed from: c */
        private final long[] f2017c;

        /* JADX INFO: renamed from: d */
        private boolean f2018d;

        /* JADX INFO: renamed from: e */
        private a f2019e;

        /* JADX INFO: renamed from: f */
        private long f2020f;

        /* synthetic */ c(C0781ks c0781ks, String str, byte b) {
            this(str);
        }

        /* JADX INFO: renamed from: a */
        static /* synthetic */ boolean m3042a(c cVar) {
            cVar.f2018d = true;
            return true;
        }

        private c(String str) {
            this.f2016b = str;
            this.f2017c = new long[C0781ks.this.f1994k];
        }

        /* JADX INFO: renamed from: a */
        public final String m3049a() throws IOException {
            StringBuilder sb = new StringBuilder();
            for (long j : this.f2017c) {
                sb.append(' ');
                sb.append(j);
            }
            return sb.toString();
        }

        /* JADX INFO: renamed from: a */
        private static IOException m3040a(String[] strArr) throws IOException {
            throw new IOException("unexpected journal line: " + Arrays.toString(strArr));
        }

        /* JADX INFO: renamed from: a */
        public final File m3048a(int i) {
            return new File(C0781ks.this.f1988e, this.f2016b + Operators.DOT_STR + i);
        }

        /* JADX INFO: renamed from: b */
        public final File m3050b(int i) {
            return new File(C0781ks.this.f1988e, this.f2016b + Operators.DOT_STR + i + DefaultDiskStorage.FileType.TEMP);
        }

        /* JADX INFO: renamed from: a */
        static /* synthetic */ void m3041a(c cVar, String[] strArr) throws IOException {
            if (strArr.length != C0781ks.this.f1994k) {
                throw m3040a(strArr);
            }
            for (int i = 0; i < strArr.length; i++) {
                try {
                    cVar.f2017c[i] = Long.parseLong(strArr[i]);
                } catch (NumberFormatException unused) {
                    throw m3040a(strArr);
                }
            }
        }
    }
}
