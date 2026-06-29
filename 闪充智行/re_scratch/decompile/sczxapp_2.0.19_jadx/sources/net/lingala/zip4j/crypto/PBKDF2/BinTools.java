package net.lingala.zip4j.crypto.PBKDF2;

import com.taobao.weex.performance.WXInstanceApm;

/* JADX INFO: loaded from: classes3.dex */
class BinTools {
    public static final String hex = "0123456789ABCDEF";

    BinTools() {
    }

    public static String bin2hex(byte[] bArr) {
        if (bArr == null) {
            return "";
        }
        StringBuffer stringBuffer = new StringBuffer(bArr.length * 2);
        for (byte b : bArr) {
            int i = (b + 256) % 256;
            stringBuffer.append(hex.charAt((i / 16) & 15));
            stringBuffer.append(hex.charAt((i % 16) & 15));
        }
        return stringBuffer.toString();
    }

    public static byte[] hex2bin(String str) {
        if (str == null) {
            str = "";
        } else if (str.length() % 2 != 0) {
            str = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT + str;
        }
        byte[] bArr = new byte[str.length() / 2];
        int i = 0;
        int i2 = 0;
        while (i < str.length()) {
            int i3 = i + 1;
            char cCharAt = str.charAt(i);
            i += 2;
            bArr[i2] = (byte) ((hex2bin(cCharAt) * 16) + hex2bin(str.charAt(i3)));
            i2++;
        }
        return bArr;
    }

    public static int hex2bin(char c2) {
        if (c2 >= '0' && c2 <= '9') {
            return c2 - '0';
        }
        if (c2 >= 'A' && c2 <= 'F') {
            return c2 - '7';
        }
        if (c2 >= 'a' && c2 <= 'f') {
            return c2 - 'W';
        }
        throw new IllegalArgumentException("Input string may only contain hex digits, but found '" + c2 + "'");
    }
}
