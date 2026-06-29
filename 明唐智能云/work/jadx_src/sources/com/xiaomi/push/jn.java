package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class jn extends jp {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ix f1275a;

    public jn(int i) {
        this.f1275a = new ix(i);
    }

    @Override // com.xiaomi.push.jp
    public int a(byte[] bArr, int i, int i2) {
        byte[] bArrM739a = this.f1275a.m739a();
        if (i2 > this.f1275a.a() - this.a) {
            i2 = this.f1275a.a() - this.a;
        }
        if (i2 > 0) {
            System.arraycopy(bArrM739a, this.a, bArr, i, i2);
            this.a += i2;
        }
        return i2;
    }

    @Override // com.xiaomi.push.jp
    /* JADX INFO: renamed from: a */
    public void mo762a(byte[] bArr, int i, int i2) {
        this.f1275a.write(bArr, i, i2);
    }

    public int a_() {
        return this.f1275a.size();
    }
}
