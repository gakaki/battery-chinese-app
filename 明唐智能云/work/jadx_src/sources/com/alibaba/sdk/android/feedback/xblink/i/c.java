package com.alibaba.sdk.android.feedback.xblink.i;

import kotlin.UByte;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static String a = "0123456789ABCDEF";

    public static String a(byte[] bArr) {
        StringBuilder sb = new StringBuilder("");
        if (bArr == null || bArr.length <= 0) {
            return null;
        }
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & UByte.MAX_VALUE);
            if (hexString.length() < 2) {
                sb.append(0);
            }
            sb.append(hexString);
        }
        return sb.toString();
    }
}
