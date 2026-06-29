package io.dcloud.p043ep;

import com.taobao.weex.performance.WXInstanceApm;
import java.io.UnsupportedEncodingException;
import java.util.Locale;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: renamed from: io.dcloud.ep.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2080a {
    /* JADX INFO: renamed from: a */
    private static IvParameterSpec m5858a(String password) {
        byte[] bytes;
        if (password == null) {
            password = "";
        }
        StringBuffer stringBuffer = new StringBuffer(16);
        stringBuffer.append(password);
        while (stringBuffer.length() < 16) {
            stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        }
        if (stringBuffer.length() > 16) {
            stringBuffer.setLength(16);
        }
        try {
            bytes = stringBuffer.toString().getBytes("UTF-8");
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            bytes = null;
        }
        return new IvParameterSpec(bytes);
    }

    /* JADX INFO: renamed from: b */
    public static byte[] m5860b(String inputString) {
        if (inputString == null || inputString.length() < 2) {
            return new byte[0];
        }
        String lowerCase = inputString.toLowerCase(Locale.ENGLISH);
        int length = lowerCase.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) (Integer.parseInt(lowerCase.substring(i2, i2 + 2), 16) & 255);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: a */
    public static byte[] m5859a(byte[] content, String password, String iv) {
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(password.getBytes(), "AES");
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, secretKeySpec, m5858a(iv));
            return cipher.doFinal(content);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m5856a(String content, String password, String iv) {
        byte[] bArrM5860b;
        try {
            bArrM5860b = m5860b(content);
        } catch (Exception e) {
            e.printStackTrace();
            bArrM5860b = null;
        }
        byte[] bArrM5859a = m5859a(bArrM5860b, password, iv);
        if (bArrM5859a == null) {
            return null;
        }
        try {
            return new String(bArrM5859a, "UTF-8");
        } catch (UnsupportedEncodingException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m5857a(byte[] b) {
        StringBuffer stringBuffer = new StringBuffer(b.length * 2);
        for (byte b2 : b) {
            String hexString = Integer.toHexString(b2 & 255);
            if (hexString.length() == 1) {
                stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            }
            stringBuffer.append(hexString);
        }
        return stringBuffer.toString().toUpperCase();
    }
}
