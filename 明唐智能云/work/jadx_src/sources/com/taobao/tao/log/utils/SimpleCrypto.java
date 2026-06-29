package com.taobao.tao.log.utils;

import com.taobao.android.tlog.protocol.utils.Base64;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleCrypto {
    public static String encrypt(String str, String str2) {
        String strSubstring = HashUtils.hash(str2, MessageDigestAlgorithms.MD5).substring(0, 16);
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(strSubstring.getBytes(), "AES");
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(1, secretKeySpec, new IvParameterSpec(strSubstring.getBytes()));
            return Base64.encodeBase64String(cipher.doFinal(str.toString().getBytes("UTF-8")));
        } catch (Exception unused) {
            return Base64.encodeBase64String("I'm wrong!".getBytes());
        }
    }

    public static String decrypt(String str, String str2) {
        String strSubstring = HashUtils.hash(str2, MessageDigestAlgorithms.MD5).substring(0, 16);
        SecretKeySpec secretKeySpec = new SecretKeySpec(strSubstring.getBytes(), "AES");
        try {
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
            cipher.init(2, secretKeySpec, new IvParameterSpec(strSubstring.getBytes()));
            return new String(cipher.doFinal(Base64.decode(str)), "UTF-8");
        } catch (Exception unused) {
            return null;
        }
    }
}
