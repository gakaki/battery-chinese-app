package com.mtxny.ibms.util;

import java.util.Arrays;
import java.util.List;
import kotlin.UByte;

/* JADX INFO: loaded from: classes2.dex */
public class BitOperator {
    final int WORD = 2;

    public byte integerTo1Byte(int i) {
        return (byte) (i & 255);
    }

    public byte[] integerTo1Bytes(int i) {
        return new byte[]{(byte) (i & 255)};
    }

    public int oneByteToInteger(byte b) {
        return b & UByte.MAX_VALUE;
    }

    public static byte[] numToByteArray(long j, int i) {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = (byte) ((j >> (((i - i2) - 1) * 8)) & 255);
        }
        return bArr;
    }

    public static int msgHeaderGetBodyLength(byte[] bArr) {
        return Integer.parseInt((ByteUtil.byteToBit(bArr[0]) + ByteUtil.byteToBit(bArr[1])).substring(6), 2);
    }

    public int byteToInteger(byte[] bArr) {
        if (bArr.length == 1) {
            return oneByteToInteger(bArr[0]);
        }
        if (bArr.length == 2) {
            return twoBytesToInteger(bArr);
        }
        if (bArr.length == 3) {
            return threeBytesToInteger(bArr);
        }
        if (bArr.length == 4) {
            return fourBytesToInteger(bArr);
        }
        return fourBytesToInteger(bArr);
    }

    public int twoBytesToInteger(byte[] bArr) {
        return ((bArr[0] & UByte.MAX_VALUE) << 8) + (bArr[1] & UByte.MAX_VALUE);
    }

    public int threeBytesToInteger(byte[] bArr) {
        return ((bArr[0] & UByte.MAX_VALUE) << 16) + ((bArr[1] & UByte.MAX_VALUE) << 8) + (bArr[2] & UByte.MAX_VALUE);
    }

    public int fourBytesToInteger(byte[] bArr) {
        return ((bArr[0] & UByte.MAX_VALUE) << 24) + ((bArr[1] & UByte.MAX_VALUE) << 16) + ((bArr[2] & UByte.MAX_VALUE) << 8) + (bArr[3] & UByte.MAX_VALUE);
    }

    public long fourBytesToLong(byte[] bArr) throws Exception {
        return (((long) (bArr[0] & UByte.MAX_VALUE)) << 24) + ((long) ((bArr[1] & UByte.MAX_VALUE) << 16)) + ((long) ((bArr[2] & UByte.MAX_VALUE) << 8)) + ((long) (bArr[3] & UByte.MAX_VALUE));
    }

    public long bytes2Long(byte[] bArr) {
        int i;
        int length = bArr.length;
        long j = 0;
        for (int i2 = 0; i2 < length; i2++) {
            int i3 = ((length - 1) - i2) * 8;
            if (i3 == 0) {
                i = bArr[i2] & UByte.MAX_VALUE;
            } else {
                i = (bArr[i2] & UByte.MAX_VALUE) << i3;
            }
            j += (long) i;
        }
        return j;
    }

    public byte[] longToBytes(long j) {
        return longToBytes(j, 8);
    }

    public byte[] longToBytes(long j, int i) {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            if (((i - 1) - i2) * 8 == 0) {
                bArr[i2] = (byte) (((long) bArr[i2]) + (j & 255));
            } else {
                bArr[i2] = (byte) (((long) bArr[i2]) + ((j >>> r2) & 255));
            }
        }
        return bArr;
    }

    public int[] getIntIPValue(String str) throws Exception {
        String[] strArrSplit = str.split("[.]");
        return new int[]{Integer.parseInt(strArrSplit[0]), Integer.parseInt(strArrSplit[1]), Integer.parseInt(strArrSplit[2]), Integer.parseInt(strArrSplit[3])};
    }

    public String getStringIPValue(byte[] bArr) throws Exception {
        return oneByteToInteger(bArr[0]) + "." + oneByteToInteger(bArr[1]) + "." + oneByteToInteger(bArr[2]) + "." + oneByteToInteger(bArr[3]);
    }

    public byte[] concatAll(byte[] bArr, byte[]... bArr2) {
        int length = bArr.length;
        for (byte[] bArr3 : bArr2) {
            if (bArr3 != null) {
                length += bArr3.length;
            }
        }
        byte[] bArrCopyOf = Arrays.copyOf(bArr, length);
        int length2 = bArr.length;
        for (byte[] bArr4 : bArr2) {
            if (bArr4 != null) {
                System.arraycopy(bArr4, 0, bArrCopyOf, length2, bArr4.length);
                length2 += bArr4.length;
            }
        }
        return bArrCopyOf;
    }

    public byte[] concatAll(List<byte[]> list) {
        int length = 0;
        for (byte[] bArr : list) {
            if (bArr != null) {
                length += bArr.length;
            }
        }
        byte[] bArr2 = new byte[length];
        int length2 = 0;
        for (byte[] bArr3 : list) {
            if (bArr3 != null) {
                System.arraycopy(bArr3, 0, bArr2, length2, bArr3.length);
                length2 += bArr3.length;
            }
        }
        return bArr2;
    }

    public float byte2Float(byte[] bArr) {
        return Float.intBitsToFloat(((bArr[3] & UByte.MAX_VALUE) << 24) + ((bArr[2] & UByte.MAX_VALUE) << 16) + ((bArr[1] & UByte.MAX_VALUE) << 8) + (bArr[0] & UByte.MAX_VALUE));
    }

    public float byteBE2Float(byte[] bArr) {
        return Float.intBitsToFloat((int) (((long) (16777215 & ((int) (((long) (65535 & ((int) (((long) (bArr[0] & UByte.MAX_VALUE)) | (((long) bArr[1]) << 8))))) | (((long) bArr[2]) << 16))))) | (((long) bArr[3]) << 24)));
    }

    public int getCheckSum4JT808(byte[] bArr, int i, int i2) {
        if (i >= 0 && i2 <= bArr.length) {
            int i3 = 0;
            while (i < i2) {
                i3 ^= bArr[i];
                i++;
            }
            return i3;
        }
        throw new ArrayIndexOutOfBoundsException("getCheckSum4JT808 error : index out of bounds(start=" + i + ",end=" + i2 + ",bytes length=" + bArr.length + ")");
    }

    public int getBitRange(int i, int i2, int i3) {
        if (i2 < 0) {
            throw new IndexOutOfBoundsException("min index is 0,but start = " + i2);
        }
        if (i3 < 32) {
            return (i << (32 - (i3 + 1))) >>> (32 - ((i3 - i2) + 1));
        }
        throw new IndexOutOfBoundsException("max index is 31,but end = " + i3);
    }

    public int getBitAt(int i, int i2) {
        if (i2 < 0) {
            throw new IndexOutOfBoundsException("min index is 0,but " + i2);
        }
        if (i2 < 32) {
            return (i & (1 << i2)) >> i2;
        }
        throw new IndexOutOfBoundsException("max index is 31,but " + i2);
    }

    public int getBitAtS(int i, int i2) {
        return Integer.parseInt(Integer.toBinaryString(i).charAt(i2) + "");
    }

    public byte[] splitBytes(byte[] bArr, int i, int i2) {
        byte[] bArr2 = new byte[(i2 - i) + 1];
        for (int i3 = i; i3 <= i2; i3++) {
            bArr2[i3 - i] = bArr[i3];
        }
        return bArr2;
    }
}
