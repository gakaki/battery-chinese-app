package com.mtxny.ibms.util;

import com.umeng.analytics.pro.bz;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class BCD8421Operater {
    /* JADX WARN: Removed duplicated region for block: B:6:0x0008  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static byte ascII2Bcd(byte r3) {
        /*
            r0 = 48
            if (r3 < r0) goto Lb
            r1 = 57
            if (r3 > r1) goto Lb
        L8:
            int r3 = r3 - r0
        L9:
            byte r3 = (byte) r3
            return r3
        Lb:
            r1 = 65
            if (r3 < r1) goto L17
            r2 = 70
            if (r3 > r2) goto L17
        L13:
            int r3 = r3 - r1
            int r3 = r3 + 10
            goto L9
        L17:
            r1 = 97
            if (r3 < r1) goto L8
            r2 = 102(0x66, float:1.43E-43)
            if (r3 > r2) goto L8
            goto L13
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mtxny.ibms.util.BCD8421Operater.ascII2Bcd(byte):byte");
    }

    public static byte[] numToByteArray(long j, int i) {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = (byte) ((j >> (((i - i2) - 1) * 8)) & 255);
        }
        return bArr;
    }

    public static String bcd2String(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (int i = 0; i < bArr.length; i++) {
            sb.append((bArr[i] & 240) >>> 4);
            sb.append(bArr[i] & bz.m);
        }
        return sb.toString().substring(0, 1).equalsIgnoreCase(MessageService.MSG_DB_READY_REPORT) ? sb.toString().substring(1) : sb.toString();
    }

    public static byte[] string2Bcd(String str) {
        if ((str.length() & 1) == 1) {
            str = MessageService.MSG_DB_READY_REPORT + str;
        }
        int length = str.length() / 2;
        byte[] bArr = new byte[length];
        byte[] bytes = str.getBytes();
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) (ascII2Bcd(bytes[i2 + 1]) | (ascII2Bcd(bytes[i2]) << 4));
        }
        return bArr;
    }
}
