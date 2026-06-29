package io.dcloud.common.util;

import java.io.IOException;
import java.io.InputStream;
import kotlin.jvm.internal.ByteCompanionObject;

/* JADX INFO: loaded from: classes2.dex */
public class Md5 {
    public static final int BUFFERSIZE = 51200;
    static final byte[] PADDING = {ByteCompanionObject.MIN_VALUE, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    static final int S11 = 7;
    static final int S12 = 12;
    static final int S13 = 17;
    static final int S14 = 22;
    static final int S21 = 5;
    static final int S22 = 9;
    static final int S23 = 14;
    static final int S24 = 20;
    static final int S31 = 4;
    static final int S32 = 11;
    static final int S33 = 16;
    static final int S34 = 23;
    static final int S41 = 6;
    static final int S42 = 10;
    static final int S43 = 15;
    static final int S44 = 21;
    public String digestHexStr;
    private long[] state = new long[4];
    private long[] count = new long[2];
    private byte[] buffer = new byte[64];
    private byte[] digest = new byte[16];

    public Md5() {
        md5Init();
    }

    private void Decode(long[] jArr, byte[] bArr, int i) {
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3 += 4) {
            jArr[i2] = b2iu(bArr[i3]) | (b2iu(bArr[i3 + 1]) << 8) | (b2iu(bArr[i3 + 2]) << 16) | (b2iu(bArr[i3 + 3]) << 24);
            i2++;
        }
    }

    private void Encode(byte[] bArr, long[] jArr, int i) {
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3 += 4) {
            long j = jArr[i2];
            bArr[i3] = (byte) (j & 255);
            bArr[i3 + 1] = (byte) ((j >>> 8) & 255);
            bArr[i3 + 2] = (byte) ((j >>> 16) & 255);
            bArr[i3 + 3] = (byte) ((j >>> 24) & 255);
            i2++;
        }
    }

    /* JADX INFO: renamed from: F */
    private long m5602F(long j, long j2, long j3) {
        return ((j ^ (-1)) & j3) | (j2 & j);
    }

    /* JADX INFO: renamed from: FF */
    private long m5603FF(long j, long j2, long j3, long j4, long j5, long j6, long j7) {
        int iM5602F = (int) (m5602F(j2, j3, j4) + j5 + j7 + j);
        return ((long) ((iM5602F >>> ((int) (32 - j6))) | (iM5602F << ((int) j6)))) + j2;
    }

    /* JADX INFO: renamed from: G */
    private long m5604G(long j, long j2, long j3) {
        return (j & j3) | (j2 & (j3 ^ (-1)));
    }

    /* JADX INFO: renamed from: GG */
    private long m5605GG(long j, long j2, long j3, long j4, long j5, long j6, long j7) {
        int iM5604G = (int) (m5604G(j2, j3, j4) + j5 + j7 + j);
        return ((long) ((iM5604G >>> ((int) (32 - j6))) | (iM5604G << ((int) j6)))) + j2;
    }

    /* JADX INFO: renamed from: H */
    private long m5606H(long j, long j2, long j3) {
        return (j ^ j2) ^ j3;
    }

    /* JADX INFO: renamed from: HH */
    private long m5607HH(long j, long j2, long j3, long j4, long j5, long j6, long j7) {
        int iM5606H = (int) (m5606H(j2, j3, j4) + j5 + j7 + j);
        return ((long) ((iM5606H >>> ((int) (32 - j6))) | (iM5606H << ((int) j6)))) + j2;
    }

    /* JADX INFO: renamed from: I */
    private long m5608I(long j, long j2, long j3) {
        return (j | (j3 ^ (-1))) ^ j2;
    }

    /* JADX INFO: renamed from: II */
    private long m5609II(long j, long j2, long j3, long j4, long j5, long j6, long j7) {
        int iM5608I = (int) (m5608I(j2, j3, j4) + j5 + j7 + j);
        return ((long) ((iM5608I >>> ((int) (32 - j6))) | (iM5608I << ((int) j6)))) + j2;
    }

    public static long b2iu(byte b) {
        int i = b;
        if (b < 0) {
            i = b & 255;
        }
        return i;
    }

    private void md5Init() {
        long[] jArr = this.count;
        jArr[0] = 0;
        jArr[1] = 0;
        long[] jArr2 = this.state;
        jArr2[0] = 1732584193;
        jArr2[1] = 4023233417L;
        jArr2[2] = 2562383102L;
        jArr2[3] = 271733878;
    }

    private void md5Memcpy(byte[] bArr, byte[] bArr2, int i, int i2, int i3) {
        for (int i4 = 0; i4 < i3; i4++) {
            bArr[i + i4] = bArr2[i2 + i4];
        }
    }

    private void md5Transform(byte[] bArr) {
        long[] jArr = this.state;
        long j = jArr[0];
        long j2 = jArr[1];
        long j3 = jArr[2];
        long j4 = jArr[3];
        long[] jArr2 = new long[16];
        Decode(jArr2, bArr, 64);
        long jM5603FF = m5603FF(j, j2, j3, j4, jArr2[0], 7L, 3614090360L);
        long jM5603FF2 = m5603FF(j4, jM5603FF, j2, j3, jArr2[1], 12L, 3905402710L);
        long jM5603FF3 = m5603FF(j3, jM5603FF2, jM5603FF, j2, jArr2[2], 17L, 606105819L);
        long jM5603FF4 = m5603FF(j2, jM5603FF3, jM5603FF2, jM5603FF, jArr2[3], 22L, 3250441966L);
        long jM5603FF5 = m5603FF(jM5603FF, jM5603FF4, jM5603FF3, jM5603FF2, jArr2[4], 7L, 4118548399L);
        long jM5603FF6 = m5603FF(jM5603FF2, jM5603FF5, jM5603FF4, jM5603FF3, jArr2[5], 12L, 1200080426L);
        long jM5603FF7 = m5603FF(jM5603FF3, jM5603FF6, jM5603FF5, jM5603FF4, jArr2[6], 17L, 2821735955L);
        long jM5603FF8 = m5603FF(jM5603FF4, jM5603FF7, jM5603FF6, jM5603FF5, jArr2[7], 22L, 4249261313L);
        long jM5603FF9 = m5603FF(jM5603FF5, jM5603FF8, jM5603FF7, jM5603FF6, jArr2[8], 7L, 1770035416L);
        long jM5603FF10 = m5603FF(jM5603FF6, jM5603FF9, jM5603FF8, jM5603FF7, jArr2[9], 12L, 2336552879L);
        long jM5603FF11 = m5603FF(jM5603FF7, jM5603FF10, jM5603FF9, jM5603FF8, jArr2[10], 17L, 4294925233L);
        long jM5603FF12 = m5603FF(jM5603FF8, jM5603FF11, jM5603FF10, jM5603FF9, jArr2[11], 22L, 2304563134L);
        long jM5603FF13 = m5603FF(jM5603FF9, jM5603FF12, jM5603FF11, jM5603FF10, jArr2[12], 7L, 1804603682L);
        long jM5603FF14 = m5603FF(jM5603FF10, jM5603FF13, jM5603FF12, jM5603FF11, jArr2[13], 12L, 4254626195L);
        long jM5603FF15 = m5603FF(jM5603FF11, jM5603FF14, jM5603FF13, jM5603FF12, jArr2[14], 17L, 2792965006L);
        long jM5603FF16 = m5603FF(jM5603FF12, jM5603FF15, jM5603FF14, jM5603FF13, jArr2[15], 22L, 1236535329L);
        long jM5605GG = m5605GG(jM5603FF13, jM5603FF16, jM5603FF15, jM5603FF14, jArr2[1], 5L, 4129170786L);
        long jM5605GG2 = m5605GG(jM5603FF14, jM5605GG, jM5603FF16, jM5603FF15, jArr2[6], 9L, 3225465664L);
        long jM5605GG3 = m5605GG(jM5603FF15, jM5605GG2, jM5605GG, jM5603FF16, jArr2[11], 14L, 643717713L);
        long jM5605GG4 = m5605GG(jM5603FF16, jM5605GG3, jM5605GG2, jM5605GG, jArr2[0], 20L, 3921069994L);
        long jM5605GG5 = m5605GG(jM5605GG, jM5605GG4, jM5605GG3, jM5605GG2, jArr2[5], 5L, 3593408605L);
        long jM5605GG6 = m5605GG(jM5605GG2, jM5605GG5, jM5605GG4, jM5605GG3, jArr2[10], 9L, 38016083L);
        long jM5605GG7 = m5605GG(jM5605GG3, jM5605GG6, jM5605GG5, jM5605GG4, jArr2[15], 14L, 3634488961L);
        long jM5605GG8 = m5605GG(jM5605GG4, jM5605GG7, jM5605GG6, jM5605GG5, jArr2[4], 20L, 3889429448L);
        long jM5605GG9 = m5605GG(jM5605GG5, jM5605GG8, jM5605GG7, jM5605GG6, jArr2[9], 5L, 568446438L);
        long jM5605GG10 = m5605GG(jM5605GG6, jM5605GG9, jM5605GG8, jM5605GG7, jArr2[14], 9L, 3275163606L);
        long jM5605GG11 = m5605GG(jM5605GG7, jM5605GG10, jM5605GG9, jM5605GG8, jArr2[3], 14L, 4107603335L);
        long jM5605GG12 = m5605GG(jM5605GG8, jM5605GG11, jM5605GG10, jM5605GG9, jArr2[8], 20L, 1163531501L);
        long jM5605GG13 = m5605GG(jM5605GG9, jM5605GG12, jM5605GG11, jM5605GG10, jArr2[13], 5L, 2850285829L);
        long jM5605GG14 = m5605GG(jM5605GG10, jM5605GG13, jM5605GG12, jM5605GG11, jArr2[2], 9L, 4243563512L);
        long jM5605GG15 = m5605GG(jM5605GG11, jM5605GG14, jM5605GG13, jM5605GG12, jArr2[7], 14L, 1735328473L);
        long jM5605GG16 = m5605GG(jM5605GG12, jM5605GG15, jM5605GG14, jM5605GG13, jArr2[12], 20L, 2368359562L);
        long jM5607HH = m5607HH(jM5605GG13, jM5605GG16, jM5605GG15, jM5605GG14, jArr2[5], 4L, 4294588738L);
        long jM5607HH2 = m5607HH(jM5605GG14, jM5607HH, jM5605GG16, jM5605GG15, jArr2[8], 11L, 2272392833L);
        long jM5607HH3 = m5607HH(jM5605GG15, jM5607HH2, jM5607HH, jM5605GG16, jArr2[11], 16L, 1839030562L);
        long jM5607HH4 = m5607HH(jM5605GG16, jM5607HH3, jM5607HH2, jM5607HH, jArr2[14], 23L, 4259657740L);
        long jM5607HH5 = m5607HH(jM5607HH, jM5607HH4, jM5607HH3, jM5607HH2, jArr2[1], 4L, 2763975236L);
        long jM5607HH6 = m5607HH(jM5607HH2, jM5607HH5, jM5607HH4, jM5607HH3, jArr2[4], 11L, 1272893353L);
        long jM5607HH7 = m5607HH(jM5607HH3, jM5607HH6, jM5607HH5, jM5607HH4, jArr2[7], 16L, 4139469664L);
        long jM5607HH8 = m5607HH(jM5607HH4, jM5607HH7, jM5607HH6, jM5607HH5, jArr2[10], 23L, 3200236656L);
        long jM5607HH9 = m5607HH(jM5607HH5, jM5607HH8, jM5607HH7, jM5607HH6, jArr2[13], 4L, 681279174L);
        long jM5607HH10 = m5607HH(jM5607HH6, jM5607HH9, jM5607HH8, jM5607HH7, jArr2[0], 11L, 3936430074L);
        long jM5607HH11 = m5607HH(jM5607HH7, jM5607HH10, jM5607HH9, jM5607HH8, jArr2[3], 16L, 3572445317L);
        long jM5607HH12 = m5607HH(jM5607HH8, jM5607HH11, jM5607HH10, jM5607HH9, jArr2[6], 23L, 76029189L);
        long jM5607HH13 = m5607HH(jM5607HH9, jM5607HH12, jM5607HH11, jM5607HH10, jArr2[9], 4L, 3654602809L);
        long jM5607HH14 = m5607HH(jM5607HH10, jM5607HH13, jM5607HH12, jM5607HH11, jArr2[12], 11L, 3873151461L);
        long jM5607HH15 = m5607HH(jM5607HH11, jM5607HH14, jM5607HH13, jM5607HH12, jArr2[15], 16L, 530742520L);
        long jM5607HH16 = m5607HH(jM5607HH12, jM5607HH15, jM5607HH14, jM5607HH13, jArr2[2], 23L, 3299628645L);
        long jM5609II = m5609II(jM5607HH13, jM5607HH16, jM5607HH15, jM5607HH14, jArr2[0], 6L, 4096336452L);
        long jM5609II2 = m5609II(jM5607HH14, jM5609II, jM5607HH16, jM5607HH15, jArr2[7], 10L, 1126891415L);
        long jM5609II3 = m5609II(jM5607HH15, jM5609II2, jM5609II, jM5607HH16, jArr2[14], 15L, 2878612391L);
        long jM5609II4 = m5609II(jM5607HH16, jM5609II3, jM5609II2, jM5609II, jArr2[5], 21L, 4237533241L);
        long jM5609II5 = m5609II(jM5609II, jM5609II4, jM5609II3, jM5609II2, jArr2[12], 6L, 1700485571L);
        long jM5609II6 = m5609II(jM5609II2, jM5609II5, jM5609II4, jM5609II3, jArr2[3], 10L, 2399980690L);
        long jM5609II7 = m5609II(jM5609II3, jM5609II6, jM5609II5, jM5609II4, jArr2[10], 15L, 4293915773L);
        long jM5609II8 = m5609II(jM5609II4, jM5609II7, jM5609II6, jM5609II5, jArr2[1], 21L, 2240044497L);
        long jM5609II9 = m5609II(jM5609II5, jM5609II8, jM5609II7, jM5609II6, jArr2[8], 6L, 1873313359L);
        long jM5609II10 = m5609II(jM5609II6, jM5609II9, jM5609II8, jM5609II7, jArr2[15], 10L, 4264355552L);
        long jM5609II11 = m5609II(jM5609II7, jM5609II10, jM5609II9, jM5609II8, jArr2[6], 15L, 2734768916L);
        long jM5609II12 = m5609II(jM5609II8, jM5609II11, jM5609II10, jM5609II9, jArr2[13], 21L, 1309151649L);
        long jM5609II13 = m5609II(jM5609II9, jM5609II12, jM5609II11, jM5609II10, jArr2[4], 6L, 4149444226L);
        long jM5609II14 = m5609II(jM5609II10, jM5609II13, jM5609II12, jM5609II11, jArr2[11], 10L, 3174756917L);
        long jM5609II15 = m5609II(jM5609II11, jM5609II14, jM5609II13, jM5609II12, jArr2[2], 15L, 718787259L);
        long jM5609II16 = m5609II(jM5609II12, jM5609II15, jM5609II14, jM5609II13, jArr2[9], 21L, 3951481745L);
        long[] jArr3 = this.state;
        jArr3[0] = jArr3[0] + jM5609II13;
        jArr3[1] = jArr3[1] + jM5609II16;
        jArr3[2] = jArr3[2] + jM5609II15;
        jArr3[3] = jArr3[3] + jM5609II14;
    }

    public byte[] getMD5ofBytes(String str) {
        md5Init();
        byte[] bytes = str.getBytes();
        md5Update(bytes, bytes.length);
        md5Final();
        return this.digest;
    }

    public String getMD5ofStr(String str) {
        md5Init();
        md5Update(str.getBytes(), str.length());
        md5Final();
        this.digestHexStr = "";
        for (int i = 0; i < 16; i++) {
            this.digestHexStr += byteHEX(this.digest[i]);
        }
        return this.digestHexStr;
    }

    public byte[] getMD5ofStream(InputStream inputStream) {
        md5Init();
        byte[] bArr = new byte[BUFFERSIZE];
        while (true) {
            try {
                int i = inputStream.read(bArr, 0, BUFFERSIZE);
                if (i == -1) {
                    md5Final();
                    return this.digest;
                }
                md5Update(bArr, i);
            } catch (IOException e) {
                e.printStackTrace();
                return null;
            }
        }
    }

    private void md5Update(byte[] bArr, int i) {
        int i2;
        byte[] bArr2 = new byte[64];
        long[] jArr = this.count;
        long j = jArr[0];
        int i3 = ((int) (j >>> 3)) & 63;
        long j2 = i << 3;
        long j3 = j + j2;
        jArr[0] = j3;
        if (j3 < j2) {
            jArr[1] = jArr[1] + 1;
        }
        jArr[1] = jArr[1] + ((long) (i >>> 29));
        int i4 = 64 - i3;
        if (i >= i4) {
            md5Memcpy(this.buffer, bArr, i3, 0, i4);
            md5Transform(this.buffer);
            while (i4 + 63 < i) {
                md5Memcpy(bArr2, bArr, 0, i4, 64);
                md5Transform(bArr2);
                i4 += 64;
            }
            i2 = i4;
            i3 = 0;
        } else {
            i2 = 0;
        }
        md5Memcpy(this.buffer, bArr, i3, i2, i - i2);
    }

    public static String byteHEX(byte b) {
        char[] cArr = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
        return new String(new char[]{cArr[(b >>> 4) & 15], cArr[b & 15]});
    }

    private void md5Final() {
        byte[] bArr = new byte[8];
        Encode(bArr, this.count, 8);
        int i = ((int) (this.count[0] >>> 3)) & 63;
        md5Update(PADDING, i < 56 ? 56 - i : 120 - i);
        md5Update(bArr, 8);
        Encode(this.digest, this.state, 16);
    }
}
