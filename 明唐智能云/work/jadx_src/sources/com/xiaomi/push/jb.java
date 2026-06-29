package com.xiaomi.push;

import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import kotlin.UByte;

/* JADX INFO: loaded from: classes2.dex */
public class jb extends jf {
    private static final jk a = new jk();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected int f1263a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected boolean f1264a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f1265a;
    protected boolean b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private byte[] f1266b;
    protected boolean c;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private byte[] f1267c;
    private byte[] d;
    private byte[] e;
    private byte[] f;
    private byte[] g;
    private byte[] h;

    public static class a implements jh {
        protected int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        protected boolean f1268a;
        protected boolean b;

        public a() {
            this(false, true);
        }

        public a(boolean z, boolean z2) {
            this(z, z2, 0);
        }

        public a(boolean z, boolean z2, int i) {
            this.f1268a = false;
            this.b = true;
            this.f1268a = z;
            this.b = z2;
            this.a = i;
        }

        @Override // com.xiaomi.push.jh
        public jf a(jp jpVar) {
            jb jbVar = new jb(jpVar, this.f1268a, this.b);
            int i = this.a;
            if (i != 0) {
                jbVar.b(i);
            }
            return jbVar;
        }
    }

    public jb(jp jpVar, boolean z, boolean z2) {
        super(jpVar);
        this.f1264a = false;
        this.b = true;
        this.c = false;
        this.f1265a = new byte[1];
        this.f1266b = new byte[2];
        this.f1267c = new byte[4];
        this.d = new byte[8];
        this.e = new byte[1];
        this.f = new byte[2];
        this.g = new byte[4];
        this.h = new byte[8];
        this.f1264a = z;
        this.b = z2;
    }

    private int a(byte[] bArr, int i, int i2) throws iz {
        c(i2);
        return this.a.b(bArr, i, i2);
    }

    @Override // com.xiaomi.push.jf
    public byte a() throws iz {
        if (this.a.b() < 1) {
            a(this.e, 0, 1);
            return this.e[0];
        }
        byte b = this.a.mo763a()[this.a.a()];
        this.a.a(1);
        return b;
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public double mo748a() {
        return Double.longBitsToDouble(mo750a());
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public int mo749a() throws iz {
        byte[] bArrMo763a = this.g;
        int iA = 0;
        if (this.a.b() >= 4) {
            bArrMo763a = this.a.mo763a();
            iA = this.a.a();
            this.a.a(4);
        } else {
            a(this.g, 0, 4);
        }
        return (bArrMo763a[iA + 3] & UByte.MAX_VALUE) | ((bArrMo763a[iA] & UByte.MAX_VALUE) << 24) | ((bArrMo763a[iA + 1] & UByte.MAX_VALUE) << 16) | ((bArrMo763a[iA + 2] & UByte.MAX_VALUE) << 8);
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long mo750a() throws iz {
        byte[] bArrMo763a = this.h;
        int iA = 0;
        if (this.a.b() >= 8) {
            bArrMo763a = this.a.mo763a();
            iA = this.a.a();
            this.a.a(8);
        } else {
            a(this.h, 0, 8);
        }
        return ((long) (bArrMo763a[iA + 7] & UByte.MAX_VALUE)) | (((long) (bArrMo763a[iA] & UByte.MAX_VALUE)) << 56) | (((long) (bArrMo763a[iA + 1] & UByte.MAX_VALUE)) << 48) | (((long) (bArrMo763a[iA + 2] & UByte.MAX_VALUE)) << 40) | (((long) (bArrMo763a[iA + 3] & UByte.MAX_VALUE)) << 32) | (((long) (bArrMo763a[iA + 4] & UByte.MAX_VALUE)) << 24) | (((long) (bArrMo763a[iA + 5] & UByte.MAX_VALUE)) << 16) | (((long) (bArrMo763a[iA + 6] & UByte.MAX_VALUE)) << 8);
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public jc mo751a() throws iz {
        byte bA = a();
        return new jc("", bA, bA == 0 ? (short) 0 : mo758a());
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public jd mo752a() {
        return new jd(a(), mo749a());
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public je mo753a() {
        return new je(a(), a(), mo749a());
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public jj mo754a() {
        return new jj(a(), mo749a());
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public jk mo755a() {
        return a;
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String mo756a() throws iz {
        int iMo749a = mo749a();
        if (this.a.b() < iMo749a) {
            return a(iMo749a);
        }
        try {
            String str = new String(this.a.mo763a(), this.a.a(), iMo749a, "UTF-8");
            this.a.a(iMo749a);
            return str;
        } catch (UnsupportedEncodingException unused) {
            throw new iz("JVM DOES NOT SUPPORT UTF-8");
        }
    }

    public String a(int i) throws iz {
        try {
            c(i);
            byte[] bArr = new byte[i];
            this.a.b(bArr, 0, i);
            return new String(bArr, "UTF-8");
        } catch (UnsupportedEncodingException unused) {
            throw new iz("JVM DOES NOT SUPPORT UTF-8");
        }
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public ByteBuffer mo757a() throws iz {
        int iMo749a = mo749a();
        c(iMo749a);
        if (this.a.b() >= iMo749a) {
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(this.a.mo763a(), this.a.a(), iMo749a);
            this.a.a(iMo749a);
            return byteBufferWrap;
        }
        byte[] bArr = new byte[iMo749a];
        this.a.b(bArr, 0, iMo749a);
        return ByteBuffer.wrap(bArr);
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public short mo758a() throws iz {
        byte[] bArrMo763a = this.f;
        int iA = 0;
        if (this.a.b() >= 2) {
            bArrMo763a = this.a.mo763a();
            iA = this.a.a();
            this.a.a(2);
        } else {
            a(this.f, 0, 2);
        }
        return (short) ((bArrMo763a[iA + 1] & UByte.MAX_VALUE) | ((bArrMo763a[iA] & UByte.MAX_VALUE) << 8));
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo759a() {
    }

    @Override // com.xiaomi.push.jf
    public void a(byte b) {
        this.f1265a[0] = b;
        this.a.mo762a(this.f1265a, 0, 1);
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo760a(int i) {
        byte[] bArr = this.f1267c;
        bArr[0] = (byte) ((i >> 24) & 255);
        bArr[1] = (byte) ((i >> 16) & 255);
        bArr[2] = (byte) ((i >> 8) & 255);
        bArr[3] = (byte) (i & 255);
        this.a.mo762a(this.f1267c, 0, 4);
    }

    @Override // com.xiaomi.push.jf
    public void a(long j) {
        byte[] bArr = this.d;
        bArr[0] = (byte) ((j >> 56) & 255);
        bArr[1] = (byte) ((j >> 48) & 255);
        bArr[2] = (byte) ((j >> 40) & 255);
        bArr[3] = (byte) ((j >> 32) & 255);
        bArr[4] = (byte) ((j >> 24) & 255);
        bArr[5] = (byte) ((j >> 16) & 255);
        bArr[6] = (byte) ((j >> 8) & 255);
        bArr[7] = (byte) (j & 255);
        this.a.mo762a(this.d, 0, 8);
    }

    @Override // com.xiaomi.push.jf
    public void a(jc jcVar) {
        a(jcVar.a);
        a(jcVar.f1270a);
    }

    @Override // com.xiaomi.push.jf
    public void a(jd jdVar) {
        a(jdVar.a);
        mo760a(jdVar.f1271a);
    }

    @Override // com.xiaomi.push.jf
    public void a(je jeVar) {
        a(jeVar.a);
        a(jeVar.b);
        mo760a(jeVar.f1272a);
    }

    @Override // com.xiaomi.push.jf
    public void a(jk jkVar) {
    }

    @Override // com.xiaomi.push.jf
    public void a(String str) throws iz {
        try {
            byte[] bytes = str.getBytes("UTF-8");
            mo760a(bytes.length);
            this.a.mo762a(bytes, 0, bytes.length);
        } catch (UnsupportedEncodingException unused) {
            throw new iz("JVM DOES NOT SUPPORT UTF-8");
        }
    }

    @Override // com.xiaomi.push.jf
    public void a(ByteBuffer byteBuffer) {
        int iLimit = (byteBuffer.limit() - byteBuffer.position()) - byteBuffer.arrayOffset();
        mo760a(iLimit);
        this.a.mo762a(byteBuffer.array(), byteBuffer.position() + byteBuffer.arrayOffset(), iLimit);
    }

    @Override // com.xiaomi.push.jf
    public void a(short s) {
        byte[] bArr = this.f1266b;
        bArr[0] = (byte) ((s >> 8) & 255);
        bArr[1] = (byte) (s & 255);
        this.a.mo762a(this.f1266b, 0, 2);
    }

    @Override // com.xiaomi.push.jf
    public void a(boolean z) {
        a(z ? (byte) 1 : (byte) 0);
    }

    @Override // com.xiaomi.push.jf
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean mo761a() {
        return a() == 1;
    }

    @Override // com.xiaomi.push.jf
    public void b() {
    }

    public void b(int i) {
        this.f1263a = i;
        this.c = true;
    }

    @Override // com.xiaomi.push.jf
    public void c() {
        a((byte) 0);
    }

    protected void c(int i) throws iz {
        if (i < 0) {
            throw new iz("Negative length: " + i);
        }
        if (this.c) {
            int i2 = this.f1263a - i;
            this.f1263a = i2;
            if (i2 >= 0) {
                return;
            }
            throw new iz("Message length exceeded: " + i);
        }
    }

    @Override // com.xiaomi.push.jf
    public void d() {
    }

    @Override // com.xiaomi.push.jf
    public void e() {
    }

    @Override // com.xiaomi.push.jf
    public void f() {
    }

    @Override // com.xiaomi.push.jf
    public void g() {
    }

    @Override // com.xiaomi.push.jf
    public void h() {
    }

    @Override // com.xiaomi.push.jf
    public void i() {
    }

    @Override // com.xiaomi.push.jf
    public void j() {
    }
}
