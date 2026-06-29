package com.amap.api.col.p1093sl;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kq */
/* JADX INFO: compiled from: RSAAESEncryptProcessor.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0779kq extends AbstractC0777ko {
    public C0779kq() {
    }

    public C0779kq(AbstractC0777ko abstractC0777ko) {
        super(abstractC0777ko);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0777ko
    /* JADX INFO: renamed from: a */
    protected final byte[] mo2994a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        return C0721im.m2564a(bArr);
    }
}
