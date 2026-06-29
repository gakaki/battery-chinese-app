package c.t.m.g;

import java.io.ByteArrayOutputStream;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e5 {
    public g4 a = new g4();
    public String b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f103c;
    public String d;

    public e5(String str, String str2) {
        this.f103c = str;
        this.d = str2;
        a();
    }

    public void a() {
        a(s3.a(this.d), this.f103c);
    }

    public void a(byte[] bArr, String str) {
        if (str.length() == 4 && !b5.a(bArr)) {
            this.b = str;
            this.a.a(bArr);
        } else {
            a();
        }
    }

    public byte[] a(byte[] bArr, byte[] bArr2) {
        return a(bArr, bArr2, false);
    }

    public byte[] a(byte[] bArr, byte[] bArr2, boolean z) {
        if (b5.a(bArr)) {
            return r3.a;
        }
        if (z) {
            bArr = y3.a(bArr);
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        a(byteArrayOutputStream, bArr, bArr2);
        return byteArrayOutputStream.toByteArray();
    }

    public void a(ByteArrayOutputStream byteArrayOutputStream, byte[] bArr, byte[] bArr2) {
        if (bArr2.length <= 64) {
            try {
                if (b5.a(bArr)) {
                    return;
                }
                byteArrayOutputStream.write(this.b.getBytes("UTF-8"));
                this.a.a(byteArrayOutputStream, bArr2);
                byteArrayOutputStream.write(e4.b(bArr, bArr2, bArr2));
                return;
            } catch (Throwable th) {
                u4.a("RsaAes", "encrypt error.", th);
                return;
            }
        }
        throw new IllegalArgumentException("pwdAesBytes only support length [16/32/64].");
    }
}
