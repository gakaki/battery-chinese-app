package io.dcloud.p058h.p065b;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;

/* JADX INFO: renamed from: io.dcloud.h.b.b */
/* JADX INFO: loaded from: classes2.dex */
class C2480b implements Closeable {

    /* JADX INFO: renamed from: a */
    private final InputStream f6386a;

    /* JADX INFO: renamed from: b */
    private final Charset f6387b;

    /* JADX INFO: renamed from: c */
    private byte[] f6388c;

    /* JADX INFO: renamed from: d */
    private int f6389d;

    /* JADX INFO: renamed from: e */
    private int f6390e;

    /* JADX INFO: renamed from: io.dcloud.h.b.b$a */
    class a extends ByteArrayOutputStream {
        a(int i) {
            super(i);
        }

        @Override // java.io.ByteArrayOutputStream
        public String toString() {
            int i = ((ByteArrayOutputStream) this).count;
            if (i > 0) {
                int i2 = i - 1;
                if (((ByteArrayOutputStream) this).buf[i2] == 13) {
                    i = i2;
                }
            }
            try {
                return new String(((ByteArrayOutputStream) this).buf, 0, i, C2480b.this.f6387b.name());
            } catch (UnsupportedEncodingException e) {
                throw new AssertionError(e);
            }
        }
    }

    public C2480b(InputStream inputStream, Charset charset) {
        this(inputStream, 8192, charset);
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x002b  */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String m6612b() throws IOException {
        int i;
        byte[] bArr;
        int i2;
        synchronized (this.f6386a) {
            if (this.f6388c == null) {
                throw new IOException("LineReader is closed");
            }
            if (this.f6389d >= this.f6390e) {
                m6611a();
            }
            for (int i3 = this.f6389d; i3 != this.f6390e; i3++) {
                byte[] bArr2 = this.f6388c;
                if (bArr2[i3] == 10) {
                    int i4 = this.f6389d;
                    if (i3 != i4) {
                        i2 = i3 - 1;
                        if (bArr2[i2] != 13) {
                            i2 = i3;
                        }
                    }
                    String str = new String(bArr2, i4, i2 - i4, this.f6387b.name());
                    this.f6389d = i3 + 1;
                    return str;
                }
            }
            a aVar = new a((this.f6390e - this.f6389d) + 80);
            loop1: while (true) {
                byte[] bArr3 = this.f6388c;
                int i5 = this.f6389d;
                aVar.write(bArr3, i5, this.f6390e - i5);
                this.f6390e = -1;
                m6611a();
                i = this.f6389d;
                while (i != this.f6390e) {
                    bArr = this.f6388c;
                    if (bArr[i] == 10) {
                        break loop1;
                    }
                    i++;
                }
            }
            int i6 = this.f6389d;
            if (i != i6) {
                aVar.write(bArr, i6, i - i6);
            }
            this.f6389d = i + 1;
            return aVar.toString();
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        synchronized (this.f6386a) {
            if (this.f6388c != null) {
                this.f6388c = null;
                this.f6386a.close();
            }
        }
    }

    public C2480b(InputStream inputStream, int i, Charset charset) {
        if (inputStream == null || charset == null) {
            throw null;
        }
        if (i < 0) {
            throw new IllegalArgumentException("capacity <= 0");
        }
        if (!charset.equals(C2481c.f6392a)) {
            throw new IllegalArgumentException("Unsupported encoding");
        }
        this.f6386a = inputStream;
        this.f6387b = charset;
        this.f6388c = new byte[i];
    }

    /* JADX INFO: renamed from: a */
    private void m6611a() throws IOException {
        InputStream inputStream = this.f6386a;
        byte[] bArr = this.f6388c;
        int i = inputStream.read(bArr, 0, bArr.length);
        if (i == -1) {
            throw new EOFException();
        }
        this.f6389d = 0;
        this.f6390e = i;
    }
}
