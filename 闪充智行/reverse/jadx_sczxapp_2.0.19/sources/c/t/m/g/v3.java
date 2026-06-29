package c.t.m.g;

import com.taobao.weex.performance.WXInstanceApm;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class v3 {
    public static byte[] a(int i) {
        return new byte[]{(byte) (i >>> 24), (byte) (i >>> 16), (byte) (i >>> 8), (byte) i};
    }

    public static String a(byte[] bArr, String str) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            String hexString = Integer.toHexString(b & 255);
            if (hexString.length() != 2) {
                hexString = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT + hexString;
            }
            sb.append(hexString);
            sb.append(str);
        }
        return sb.toString();
    }
}
