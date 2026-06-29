package com.amap.api.col.p1093sl;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kt */
/* JADX INFO: compiled from: StrictLineReader.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0782kt implements Closeable {

    /* JADX INFO: renamed from: a */
    public static final Charset f2021a = Charset.forName("US-ASCII");

    /* JADX INFO: renamed from: b */
    private final InputStream f2022b;

    /* JADX INFO: renamed from: c */
    private final Charset f2023c;

    /* JADX INFO: renamed from: d */
    private byte[] f2024d;

    /* JADX INFO: renamed from: e */
    private int f2025e;

    /* JADX INFO: renamed from: f */
    private int f2026f;

    public C0782kt(InputStream inputStream, Charset charset) {
        this(inputStream, charset, (byte) 0);
    }

    private C0782kt(InputStream inputStream, Charset charset, byte b) {
        if (inputStream == null || charset == null) {
            throw null;
        }
        if (!charset.equals(f2021a)) {
            throw new IllegalArgumentException("Unsupported encoding");
        }
        this.f2022b = inputStream;
        this.f2023c = charset;
        this.f2024d = new byte[8192];
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        synchronized (this.f2022b) {
            if (this.f2024d != null) {
                this.f2024d = null;
                this.f2022b.close();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x002b  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final String m3053a() throws IOException {
        int i;
        byte[] bArr;
        int i2;
        synchronized (this.f2022b) {
            if (this.f2024d == null) {
                throw new IOException("LineReader is closed");
            }
            if (this.f2025e >= this.f2026f) {
                m3052b();
            }
            for (int i3 = this.f2025e; i3 != this.f2026f; i3++) {
                byte[] bArr2 = this.f2024d;
                if (bArr2[i3] == 10) {
                    int i4 = this.f2025e;
                    if (i3 != i4) {
                        i2 = i3 - 1;
                        if (bArr2[i2] != 13) {
                            i2 = i3;
                        }
                    }
                    String str = new String(bArr2, i4, i2 - i4, this.f2023c.name());
                    this.f2025e = i3 + 1;
                    return str;
                }
            }
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((this.f2026f - this.f2025e) + 80) { // from class: com.amap.api.col.3sl.kt.1
                @Override // java.io.ByteArrayOutputStream
                public final String toString() {
                    try {
                        return new String(this.buf, 0, (this.count <= 0 || this.buf[this.count + (-1)] != 13) ? this.count : this.count - 1, C0782kt.this.f2023c.name());
                    } catch (UnsupportedEncodingException e) {
                        throw new AssertionError(e);
                    }
                }
            };
            loop1: while (true) {
                byte[] bArr3 = this.f2024d;
                int i5 = this.f2025e;
                byteArrayOutputStream.write(bArr3, i5, this.f2026f - i5);
                this.f2026f = -1;
                m3052b();
                i = this.f2025e;
                while (i != this.f2026f) {
                    bArr = this.f2024d;
                    if (bArr[i] == 10) {
                        break loop1;
                    }
                    i++;
                }
            }
            int i6 = this.f2025e;
            if (i != i6) {
                byteArrayOutputStream.write(bArr, i6, i - i6);
            }
            this.f2025e = i + 1;
            return byteArrayOutputStream.toString();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m3052b() throws IOException {
        InputStream inputStream = this.f2022b;
        byte[] bArr = this.f2024d;
        int i = inputStream.read(bArr, 0, bArr.length);
        if (i == -1) {
            throw new EOFException();
        }
        this.f2025e = 0;
        this.f2026f = i;
    }
}
