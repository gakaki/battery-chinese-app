package c.t.m.g;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.spec.X509EncodedKeySpec;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g4 {
    public final byte[] a = new byte[0];
    public PublicKey b;

    public static String a(String str) {
        if (str.contains("-----")) {
            str = str.split("-----")[2];
        }
        return str.replaceAll("\n", "");
    }

    public void a(byte[] bArr) {
        synchronized (this.a) {
            try {
                this.b = KeyFactory.getInstance(com.alipay.sdk.m.p.d.a).generatePublic(new X509EncodedKeySpec(bArr));
            } finally {
            }
        }
    }

    public void a(ByteArrayOutputStream byteArrayOutputStream, byte[] bArr) {
        a(byteArrayOutputStream, bArr, 0, bArr.length);
    }

    public void a(ByteArrayOutputStream byteArrayOutputStream, byte[] bArr, int i, int i2) {
        synchronized (this.a) {
            try {
                Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
                cipher.init(1, this.b);
                a(byteArrayOutputStream, cipher, bArr, i, i2, 117);
            } finally {
            }
        }
    }

    public final void a(ByteArrayOutputStream byteArrayOutputStream, Cipher cipher, byte[] bArr, int i, int i2, int i3) throws BadPaddingException, IllegalBlockSizeException, IOException {
        synchronized (this.a) {
            while (i2 > 0) {
                int iMin = Math.min(i2, i3);
                byteArrayOutputStream.write(cipher.doFinal(bArr, i, iMin));
                i += iMin;
                i2 -= iMin;
            }
        }
    }
}
