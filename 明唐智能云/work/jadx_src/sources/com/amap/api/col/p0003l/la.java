package com.amap.api.col.p0003l;

import java.text.SimpleDateFormat;
import kotlin.UByte;
import org.android.agoo.message.MessageService;

/* JADX INFO: compiled from: DataTypeUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class la {
    private static SimpleDateFormat a;
    private static String b;

    public static byte[] a(long j) {
        byte[] bArr = new byte[6];
        for (int i = 0; i < 6; i++) {
            bArr[i] = (byte) ((j >> (((6 - i) - 1) * 8)) & 255);
        }
        return bArr;
    }

    public static String a(byte[] bArr, String str) {
        StringBuilder sb = new StringBuilder();
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        for (int i = 0; i < bArr.length; i++) {
            String hexString = Integer.toHexString(bArr[i] & UByte.MAX_VALUE);
            if (hexString.length() < 2) {
                sb.append(MessageService.MSG_DB_READY_REPORT);
            }
            sb.append(hexString);
            if (str.length() > 0 && i < bArr.length - 1) {
                sb.append(str);
            }
        }
        return sb.toString();
    }
}
