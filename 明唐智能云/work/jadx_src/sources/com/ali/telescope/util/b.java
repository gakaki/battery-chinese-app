package com.ali.telescope.util;

/* JADX INFO: compiled from: ByteUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static byte[] a(int i) {
        return new byte[]{(byte) i, (byte) (i >> 8), (byte) (i >> 16), (byte) (i >> 24)};
    }

    public static byte[] a(long j) {
        return new byte[]{(byte) j, (byte) (j >> 8), (byte) (j >> 16), (byte) (j >> 24), (byte) (j >> 32), (byte) (j >> 40), (byte) (j >> 48), (byte) (j >> 56)};
    }

    public static byte[] a(short s) {
        return new byte[]{(byte) s, (byte) (s >> 8)};
    }

    public static byte[] a(double d) {
        long jDoubleToRawLongBits = Double.doubleToRawLongBits(d);
        return new byte[]{(byte) (jDoubleToRawLongBits & 255), (byte) ((jDoubleToRawLongBits >> 8) & 255), (byte) ((jDoubleToRawLongBits >> 16) & 255), (byte) ((jDoubleToRawLongBits >> 24) & 255), (byte) ((jDoubleToRawLongBits >> 32) & 255), (byte) ((jDoubleToRawLongBits >> 40) & 255), (byte) ((jDoubleToRawLongBits >> 48) & 255), (byte) ((jDoubleToRawLongBits >> 56) & 255)};
    }

    public static byte[] a(byte[]... bArr) {
        int length = 0;
        for (byte[] bArr2 : bArr) {
            length += bArr2.length;
        }
        byte[] bArr3 = new byte[length];
        int length2 = 0;
        for (int i = 0; i < bArr.length; i++) {
            System.arraycopy(bArr[i], 0, bArr3, length2, bArr[i].length);
            length2 += bArr[i].length;
        }
        return bArr3;
    }

    public static int a(byte[] bArr, byte[] bArr2, int i) {
        System.arraycopy(bArr2, 0, bArr, i, bArr2.length);
        return bArr2.length;
    }
}
