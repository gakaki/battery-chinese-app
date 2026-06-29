package com.amap.api.col.p1093sl;

import com.taobao.weex.performance.WXInstanceApm;
import java.text.SimpleDateFormat;

/* JADX INFO: renamed from: com.amap.api.col.3sl.oa */
/* JADX INFO: compiled from: DataTypeUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0871oa {

    /* JADX INFO: renamed from: a */
    private static SimpleDateFormat f2662a;

    /* JADX INFO: renamed from: b */
    private static String f2663b;

    /* JADX INFO: renamed from: a */
    public static byte[] m3602a(long j) {
        byte[] bArr = new byte[6];
        for (int i = 0; i < 6; i++) {
            bArr[i] = (byte) ((j >> ((5 - i) * 8)) & 255);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static String m3601a(byte[] bArr, String str) {
        StringBuilder sb = new StringBuilder();
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        for (int i = 0; i < bArr.length; i++) {
            String hexString = Integer.toHexString(bArr[i] & 255);
            if (hexString.length() < 2) {
                sb.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            }
            sb.append(hexString);
            if (str.length() > 0 && i < bArr.length - 1) {
                sb.append(str);
            }
        }
        return sb.toString();
    }
}
