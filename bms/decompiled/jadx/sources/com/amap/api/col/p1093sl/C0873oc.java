package com.amap.api.col.p1093sl;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.CharBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.CharsetEncoder;
import java.nio.charset.CoderResult;
import java.util.Arrays;

/* JADX INFO: renamed from: com.amap.api.col.3sl.oc */
/* JADX INFO: compiled from: FlatBufferBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public class C0873oc {

    /* JADX INFO: renamed from: c */
    static final Charset f2664c = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: p */
    static final /* synthetic */ boolean f2665p = true;

    /* JADX INFO: renamed from: a */
    ByteBuffer f2666a;

    /* JADX INFO: renamed from: b */
    int f2667b;

    /* JADX INFO: renamed from: d */
    int f2668d;

    /* JADX INFO: renamed from: e */
    int[] f2669e;

    /* JADX INFO: renamed from: f */
    int f2670f;

    /* JADX INFO: renamed from: g */
    boolean f2671g;

    /* JADX INFO: renamed from: h */
    boolean f2672h;

    /* JADX INFO: renamed from: i */
    int f2673i;

    /* JADX INFO: renamed from: j */
    int[] f2674j;

    /* JADX INFO: renamed from: k */
    int f2675k;

    /* JADX INFO: renamed from: l */
    int f2676l;

    /* JADX INFO: renamed from: m */
    boolean f2677m;

    /* JADX INFO: renamed from: n */
    CharsetEncoder f2678n;

    /* JADX INFO: renamed from: o */
    ByteBuffer f2679o;

    private C0873oc() {
        this.f2668d = 1;
        this.f2669e = null;
        this.f2670f = 0;
        this.f2671g = false;
        this.f2672h = false;
        this.f2674j = new int[16];
        this.f2675k = 0;
        this.f2676l = 0;
        this.f2677m = false;
        this.f2678n = f2664c.newEncoder();
        this.f2667b = 1024;
        this.f2666a = m3615d(1024);
    }

    public C0873oc(ByteBuffer byteBuffer) {
        this.f2668d = 1;
        this.f2669e = null;
        this.f2670f = 0;
        this.f2671g = false;
        this.f2672h = false;
        this.f2674j = new int[16];
        this.f2675k = 0;
        this.f2676l = 0;
        this.f2677m = false;
        this.f2678n = f2664c.newEncoder();
        m3624a(byteBuffer);
    }

    /* JADX INFO: renamed from: a */
    public final C0873oc m3624a(ByteBuffer byteBuffer) {
        this.f2666a = byteBuffer;
        byteBuffer.clear();
        this.f2666a.order(ByteOrder.LITTLE_ENDIAN);
        this.f2668d = 1;
        this.f2667b = this.f2666a.capacity();
        this.f2670f = 0;
        this.f2671g = false;
        this.f2672h = false;
        this.f2673i = 0;
        this.f2675k = 0;
        this.f2676l = 0;
        return this;
    }

    /* JADX INFO: renamed from: d */
    private static ByteBuffer m3615d(int i) {
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
        return byteBufferAllocate;
    }

    /* JADX INFO: renamed from: b */
    private static ByteBuffer m3606b(ByteBuffer byteBuffer) {
        int iCapacity = byteBuffer.capacity();
        if (((-1073741824) & iCapacity) != 0) {
            throw new AssertionError("FlatBuffers: cannot grow buffer beyond 2 gigabytes.");
        }
        int i = iCapacity << 1;
        byteBuffer.position(0);
        ByteBuffer byteBufferM3615d = m3615d(i);
        byteBufferM3615d.position(i - iCapacity);
        byteBufferM3615d.put(byteBuffer);
        return byteBufferM3615d;
    }

    /* JADX INFO: renamed from: d */
    private int m3614d() {
        return this.f2666a.capacity() - this.f2667b;
    }

    /* JADX INFO: renamed from: e */
    private void m3618e(int i) {
        for (int i2 = 0; i2 < i; i2++) {
            ByteBuffer byteBuffer = this.f2666a;
            int i3 = this.f2667b - 1;
            this.f2667b = i3;
            byteBuffer.put(i3, (byte) 0);
        }
    }

    /* JADX INFO: renamed from: c */
    private void m3612c(int i, int i2) {
        if (i > this.f2668d) {
            this.f2668d = i;
        }
        int iCapacity = ((((this.f2666a.capacity() - this.f2667b) + i2) ^ (-1)) + 1) & (i - 1);
        while (this.f2667b < iCapacity + i + i2) {
            int iCapacity2 = this.f2666a.capacity();
            ByteBuffer byteBufferM3606b = m3606b(this.f2666a);
            this.f2666a = byteBufferM3606b;
            this.f2667b += byteBufferM3606b.capacity() - iCapacity2;
        }
        m3618e(iCapacity);
    }

    /* JADX INFO: renamed from: b */
    private void m3610b(boolean z) {
        ByteBuffer byteBuffer = this.f2666a;
        int i = this.f2667b - 1;
        this.f2667b = i;
        byteBuffer.put(i, z ? (byte) 1 : (byte) 0);
    }

    /* JADX INFO: renamed from: b */
    private void m3607b(byte b) {
        ByteBuffer byteBuffer = this.f2666a;
        int i = this.f2667b - 1;
        this.f2667b = i;
        byteBuffer.put(i, b);
    }

    /* JADX INFO: renamed from: a */
    private void m3605a(short s) {
        ByteBuffer byteBuffer = this.f2666a;
        int i = this.f2667b - 2;
        this.f2667b = i;
        byteBuffer.putShort(i, s);
    }

    /* JADX INFO: renamed from: f */
    private void m3620f(int i) {
        ByteBuffer byteBuffer = this.f2666a;
        int i2 = this.f2667b - 4;
        this.f2667b = i2;
        byteBuffer.putInt(i2, i);
    }

    /* JADX INFO: renamed from: a */
    private void m3604a(long j) {
        ByteBuffer byteBuffer = this.f2666a;
        int i = this.f2667b - 8;
        this.f2667b = i;
        byteBuffer.putLong(i, j);
    }

    /* JADX INFO: renamed from: c */
    private void m3613c(boolean z) {
        m3612c(1, 0);
        m3610b(z);
    }

    /* JADX INFO: renamed from: a */
    public final void m3625a(byte b) {
        m3612c(1, 0);
        m3607b(b);
    }

    /* JADX INFO: renamed from: b */
    private void m3609b(short s) {
        m3612c(2, 0);
        m3605a(s);
    }

    /* JADX INFO: renamed from: g */
    private void m3621g(int i) {
        m3612c(4, 0);
        m3620f(i);
    }

    /* JADX INFO: renamed from: b */
    private void m3608b(long j) {
        m3612c(8, 0);
        m3604a(j);
    }

    /* JADX INFO: renamed from: a */
    public final void m3626a(int i) {
        m3612c(4, 0);
        if (!f2665p && i > m3614d()) {
            throw new AssertionError();
        }
        m3620f((m3614d() - i) + 4);
    }

    /* JADX INFO: renamed from: a */
    public final void m3629a(int i, int i2, int i3) {
        m3619f();
        this.f2676l = i2;
        int i4 = i * i2;
        m3612c(4, i4);
        m3612c(i3, i4);
        this.f2671g = true;
    }

    /* JADX INFO: renamed from: a */
    public final int m3623a() {
        if (!this.f2671g) {
            throw new AssertionError("FlatBuffers: endVector called without startVector");
        }
        this.f2671g = false;
        m3620f(this.f2676l);
        return m3614d();
    }

    /* JADX INFO: renamed from: a */
    public int mo3352a(CharSequence charSequence) {
        int length = (int) (charSequence.length() * this.f2678n.maxBytesPerChar());
        ByteBuffer byteBuffer = this.f2679o;
        if (byteBuffer == null || byteBuffer.capacity() < length) {
            this.f2679o = ByteBuffer.allocate(Math.max(128, length));
        }
        this.f2679o.clear();
        CoderResult coderResultEncode = this.f2678n.encode(charSequence instanceof CharBuffer ? (CharBuffer) charSequence : CharBuffer.wrap(charSequence), this.f2679o, true);
        if (coderResultEncode.isError()) {
            try {
                coderResultEncode.throwException();
            } catch (CharacterCodingException e) {
                throw new Error(e);
            }
        }
        this.f2679o.flip();
        return m3611c(this.f2679o);
    }

    /* JADX INFO: renamed from: c */
    private int m3611c(ByteBuffer byteBuffer) {
        int iRemaining = byteBuffer.remaining();
        m3625a((byte) 0);
        m3629a(1, iRemaining, 1);
        ByteBuffer byteBuffer2 = this.f2666a;
        int i = this.f2667b - iRemaining;
        this.f2667b = i;
        byteBuffer2.position(i);
        this.f2666a.put(byteBuffer);
        return m3623a();
    }

    /* JADX INFO: renamed from: e */
    private void m3617e() {
        if (!this.f2672h) {
            throw new AssertionError("FlatBuffers: you can only access the serialized buffer after it has been finished by FlatBufferBuilder.finish().");
        }
    }

    /* JADX INFO: renamed from: f */
    private void m3619f() {
        if (this.f2671g) {
            throw new AssertionError("FlatBuffers: object serialization must not be nested.");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m3634b(int i) {
        m3619f();
        int[] iArr = this.f2669e;
        if (iArr == null || iArr.length < i) {
            this.f2669e = new int[i];
        }
        this.f2670f = i;
        Arrays.fill(this.f2669e, 0, i, 0);
        this.f2671g = true;
        this.f2673i = m3614d();
    }

    /* JADX INFO: renamed from: a */
    public final void m3632a(boolean z) {
        if (this.f2677m || z) {
            m3613c(z);
            m3622h(0);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3627a(int i, byte b) {
        if (this.f2677m || b != 0) {
            m3625a(b);
            m3622h(i);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3631a(int i, short s) {
        if (this.f2677m || s != 0) {
            m3609b(s);
            m3622h(i);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3628a(int i, int i2) {
        if (this.f2677m || i2 != 0) {
            m3621g(i2);
            m3622h(i);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3630a(int i, long j) {
        if (this.f2677m || j != 0) {
            m3608b(j);
            m3622h(i);
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m3635b(int i, int i2) {
        if (this.f2677m || i2 != 0) {
            m3626a(i2);
            m3622h(i);
        }
    }

    /* JADX INFO: renamed from: h */
    private void m3622h(int i) {
        this.f2669e[i] = m3614d();
    }

    /* JADX INFO: renamed from: b */
    public final int m3633b() {
        int i;
        int i2;
        if (this.f2669e == null || !this.f2671g) {
            throw new AssertionError("FlatBuffers: endObject called without startObject");
        }
        m3621g(0);
        int iM3614d = m3614d();
        for (int i3 = this.f2670f - 1; i3 >= 0; i3--) {
            int i4 = this.f2669e[i3];
            m3609b((short) (i4 != 0 ? iM3614d - i4 : 0));
        }
        m3609b((short) (iM3614d - this.f2673i));
        m3609b((short) ((this.f2670f + 2) * 2));
        int i5 = 0;
        loop1: while (true) {
            if (i5 >= this.f2675k) {
                i = 0;
                break;
            }
            int iCapacity = this.f2666a.capacity() - this.f2674j[i5];
            int i6 = this.f2667b;
            short s = this.f2666a.getShort(iCapacity);
            if (s == this.f2666a.getShort(i6)) {
                while (i2 < s) {
                    i2 = this.f2666a.getShort(iCapacity + i2) == this.f2666a.getShort(i6 + i2) ? i2 + 2 : 2;
                }
                i = this.f2674j[i5];
                break loop1;
            }
            i5++;
        }
        if (i != 0) {
            int iCapacity2 = this.f2666a.capacity() - iM3614d;
            this.f2667b = iCapacity2;
            this.f2666a.putInt(iCapacity2, i - iM3614d);
        } else {
            int i7 = this.f2675k;
            int[] iArr = this.f2674j;
            if (i7 == iArr.length) {
                this.f2674j = Arrays.copyOf(iArr, i7 * 2);
            }
            int[] iArr2 = this.f2674j;
            int i8 = this.f2675k;
            this.f2675k = i8 + 1;
            iArr2[i8] = m3614d();
            ByteBuffer byteBuffer = this.f2666a;
            byteBuffer.putInt(byteBuffer.capacity() - iM3614d, m3614d() - iM3614d);
        }
        this.f2671g = false;
        return iM3614d;
    }

    /* JADX INFO: renamed from: c */
    public final void m3636c(int i) {
        m3612c(this.f2668d, 4);
        m3626a(i);
        this.f2666a.position(this.f2667b);
        this.f2672h = true;
    }

    /* JADX INFO: renamed from: d */
    private byte[] m3616d(int i, int i2) {
        m3617e();
        byte[] bArr = new byte[i2];
        this.f2666a.position(i);
        this.f2666a.get(bArr);
        return bArr;
    }

    /* JADX INFO: renamed from: c */
    public final byte[] m3637c() {
        return m3616d(this.f2667b, this.f2666a.capacity() - this.f2667b);
    }
}
