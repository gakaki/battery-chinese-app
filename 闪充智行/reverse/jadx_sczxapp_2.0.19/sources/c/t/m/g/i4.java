package c.t.m.g;

import java.util.Random;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i4 {
    public static final Random a = new Random();

    public static byte[] a(int i) {
        byte[] bArr = new byte[i];
        a.nextBytes(bArr);
        return bArr;
    }
}
