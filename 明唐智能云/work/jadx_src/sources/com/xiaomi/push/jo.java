package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public final class jo extends jp {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f1276a;
    private int b;

    @Override // com.xiaomi.push.jp
    public int a() {
        return this.a;
    }

    @Override // com.xiaomi.push.jp
    public int a(byte[] bArr, int i, int i2) {
        int iB = b();
        if (i2 > iB) {
            i2 = iB;
        }
        if (i2 > 0) {
            System.arraycopy(this.f1276a, this.a, bArr, i, i2);
            a(i2);
        }
        return i2;
    }

    @Override // com.xiaomi.push.jp
    public void a(int i) {
        this.a += i;
    }

    public void a(byte[] bArr) {
        b(bArr, 0, bArr.length);
    }

    @Override // com.xiaomi.push.jp
    /* JADX INFO: renamed from: a */
    public void mo762a(byte[] bArr, int i, int i2) {
        throw new UnsupportedOperationException("No writing allowed!");
    }

    @Override // com.xiaomi.push.jp
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] mo763a() {
        return this.f1276a;
    }

    @Override // com.xiaomi.push.jp
    public int b() {
        return this.b - this.a;
    }

    public void b(byte[] bArr, int i, int i2) {
        this.f1276a = bArr;
        this.a = i;
        this.b = i + i2;
    }
}
