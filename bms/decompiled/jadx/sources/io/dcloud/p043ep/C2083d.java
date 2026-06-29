package io.dcloud.p043ep;

import android.util.Base64;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.feature.p045cf.C2114R;
import java.io.ByteArrayOutputStream;
import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.X509EncodedKeySpec;
import javax.crypto.Cipher;

/* JADX INFO: renamed from: io.dcloud.ep.d */
/* JADX INFO: loaded from: classes2.dex */
public final class C2083d {

    /* JADX INFO: renamed from: a */
    private static String f5584a = "RSA";

    /* JADX INFO: renamed from: a */
    public static byte[] m5874a(byte[] encryptedData, PublicKey privateKey) {
        try {
            Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
            cipher.init(2, privateKey);
            int blockSize = cipher.getBlockSize();
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(encryptedData.length);
            int i = 0;
            while (true) {
                int i2 = i * blockSize;
                if (encryptedData.length - i2 <= 0) {
                    return byteArrayOutputStream.toByteArray();
                }
                byteArrayOutputStream.write(cipher.doFinal(encryptedData, i2, blockSize));
                i++;
            }
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static PublicKey m5873a(String publicKeyStr) throws Exception {
        try {
            return (RSAPublicKey) KeyFactory.getInstance(f5584a).generatePublic(new X509EncodedKeySpec(Base64.decode(publicKeyStr, 0)));
        } catch (NullPointerException unused) {
            throw new Exception(DCLoudApplicationImpl.self().getContext().getString(C2114R.string.dcloud_feature_confusion_exception_no_key_input));
        } catch (NoSuchAlgorithmException unused2) {
            throw new Exception(DCLoudApplicationImpl.self().getContext().getString(C2114R.string.dcloud_feature_confusion_exception_no_algorithm));
        } catch (InvalidKeySpecException unused3) {
            throw new Exception(DCLoudApplicationImpl.self().getContext().getString(C2114R.string.dcloud_feature_confusion_exception_invalid_key));
        }
    }
}
