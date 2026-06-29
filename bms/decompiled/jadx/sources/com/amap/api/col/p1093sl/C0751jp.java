package com.amap.api.col.p1093sl;

import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.X509EncodedKeySpec;
import javax.crypto.Cipher;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jp */
/* JADX INFO: compiled from: RSAUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0751jp {
    /* JADX INFO: renamed from: a */
    public static byte[] m2837a(byte[] bArr, PublicKey publicKey) {
        try {
            Cipher cipher = Cipher.getInstance(C0729iu.m2670c("CUlNBL0VDQi9QS0NTMVBhZGRpbmc"));
            cipher.init(1, publicKey);
            return cipher.doFinal(bArr);
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static PublicKey m2836a(String str) throws Exception {
        try {
            return KeyFactory.getInstance(C0729iu.m2670c("EUlNB")).generatePublic(new X509EncodedKeySpec(C0747jl.m2821a(str)));
        } catch (NullPointerException unused) {
            throw new Exception("公钥数据为空");
        } catch (NoSuchAlgorithmException unused2) {
            throw new Exception("无此算法");
        } catch (InvalidKeySpecException unused3) {
            throw new Exception("公钥非法");
        }
    }
}
