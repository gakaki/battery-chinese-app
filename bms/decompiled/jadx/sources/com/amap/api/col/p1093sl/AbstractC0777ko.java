package com.amap.api.col.p1093sl;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ko */
/* JADX INFO: compiled from: EncryptProcessor.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0777ko {

    /* JADX INFO: renamed from: a */
    AbstractC0777ko f1980a;

    /* JADX INFO: renamed from: a */
    protected abstract byte[] mo2994a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException;

    AbstractC0777ko() {
    }

    AbstractC0777ko(AbstractC0777ko abstractC0777ko) {
        this.f1980a = abstractC0777ko;
    }

    /* JADX INFO: renamed from: b */
    public final byte[] m2995b(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        AbstractC0777ko abstractC0777ko = this.f1980a;
        if (abstractC0777ko != null) {
            bArr = abstractC0777ko.m2995b(bArr);
        }
        return mo2994a(bArr);
    }
}
