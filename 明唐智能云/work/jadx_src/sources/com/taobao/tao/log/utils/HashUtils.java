package com.taobao.tao.log.utils;

import com.umeng.analytics.pro.bz;
import java.security.MessageDigest;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: loaded from: classes2.dex */
public class HashUtils {
    private static final char[] HEX = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    public static final int MD5_BIT16 = 1;
    public static final int MD5_BIT32 = 0;

    public static String hash(String str, String str2) {
        if (str != null) {
            try {
                MessageDigest messageDigest = MessageDigest.getInstance(str2);
                messageDigest.update(str.getBytes());
                return convertToHex(messageDigest.digest());
            } catch (Exception unused) {
            }
        }
        return "";
    }

    public static String convertToHex(byte[] bArr) {
        int length = bArr.length;
        StringBuilder sb = new StringBuilder(length * 2);
        for (int i = 0; i < length; i++) {
            sb.append(HEX[(bArr[i] >> 4) & 15]);
            sb.append(HEX[bArr[i] & bz.m]);
        }
        return sb.toString();
    }

    public static String md5(String str, int i) {
        if (i == 0) {
            return hash(str, MessageDigestAlgorithms.MD5);
        }
        if (i == 1) {
            String strHash = hash(str, MessageDigestAlgorithms.MD5);
            if (strHash.length() == 32) {
                return strHash.substring(8, 24);
            }
        }
        return "";
    }
}
