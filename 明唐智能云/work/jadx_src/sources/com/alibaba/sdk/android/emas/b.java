package com.alibaba.sdk.android.emas;

import android.os.Build;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Log;
import com.alibaba.sdk.android.tbrest.utils.LogUtil;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.UnrecoverableKeyException;
import java.security.cert.CertificateException;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.KeyGenerator;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.ShortBufferException;
import javax.crypto.spec.GCMParameterSpec;

/* JADX INFO: compiled from: AesGcmCipher.java */
/* JADX INFO: loaded from: classes.dex */
class b {
    private static final b a = new b();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private KeyStore f184a;
    private boolean b;

    private b() {
        this.b = true;
        try {
            m88a();
            if (Build.VERSION.SDK_INT >= 23) {
                a(m87a());
            }
        } catch (Throwable unused) {
            this.b = false;
        }
    }

    public static b a() {
        return a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private void m88a() {
        try {
            KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
            this.f184a = keyStore;
            keyStore.load(null);
        } catch (IOException | KeyStoreException | NoSuchAlgorithmException | CertificateException e) {
            LogUtil.e(Log.getStackTraceString(e));
            this.b = false;
        }
    }

    private void a(Key key) {
        try {
            if (this.f184a.containsAlias("emas_rest_key")) {
                return;
            }
            this.f184a.setKeyEntry("emas_rest_key", key, null, null);
        } catch (KeyStoreException e) {
            LogUtil.e(Log.getStackTraceString(e));
            this.b = false;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private Key m87a() {
        try {
            if (Build.VERSION.SDK_INT < 23) {
                return null;
            }
            KeyGenParameterSpec.Builder builder = new KeyGenParameterSpec.Builder("emas_rest_key", 3);
            builder.setKeySize(256);
            builder.setBlockModes("GCM");
            builder.setEncryptionPaddings("NoPadding");
            if (Build.VERSION.SDK_INT >= 28) {
                builder.setUnlockedDeviceRequired(true);
            }
            KeyGenerator keyGenerator = KeyGenerator.getInstance("AES");
            keyGenerator.init(builder.build());
            return keyGenerator.generateKey();
        } catch (InvalidAlgorithmParameterException | NoSuchAlgorithmException e) {
            LogUtil.e(Log.getStackTraceString(e));
            this.b = false;
            return null;
        }
    }

    byte[] a(byte[] bArr) {
        if (!this.b) {
            return null;
        }
        try {
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(1, this.f184a.getKey("emas_rest_key", null));
            byte[] iv = cipher.getIV();
            byte[] bArr2 = new byte[cipher.getOutputSize(bArr.length) + 12];
            System.arraycopy(iv, 0, bArr2, 0, 12);
            cipher.doFinal(bArr, 0, bArr.length, bArr2, 12);
            return bArr2;
        } catch (InvalidKeyException | KeyStoreException | NoSuchAlgorithmException | UnrecoverableKeyException | BadPaddingException | IllegalBlockSizeException | NoSuchPaddingException | ShortBufferException e) {
            LogUtil.e(Log.getStackTraceString(e));
            return null;
        }
    }

    byte[] b(byte[] bArr) {
        if (!this.b) {
            return null;
        }
        try {
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(2, this.f184a.getKey("emas_rest_key", null), new GCMParameterSpec(128, bArr, 0, 12));
            byte[] bArr2 = new byte[cipher.getOutputSize(bArr.length - 12)];
            cipher.doFinal(bArr, 12, bArr.length - 12, bArr2, 0);
            return bArr2;
        } catch (InvalidAlgorithmParameterException | InvalidKeyException | KeyStoreException | NoSuchAlgorithmException | UnrecoverableKeyException | BadPaddingException | IllegalBlockSizeException | NoSuchPaddingException | ShortBufferException e) {
            LogUtil.e(Log.getStackTraceString(e));
            return null;
        }
    }
}
