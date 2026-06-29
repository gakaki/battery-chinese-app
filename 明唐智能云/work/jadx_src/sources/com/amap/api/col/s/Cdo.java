package com.amap.api.col.s;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.s.do, reason: invalid class name */
/* JADX INFO: compiled from: RSAAESEncryptProcessor.java */
/* JADX INFO: loaded from: classes.dex */
public final class Cdo extends dm {
    public Cdo() {
    }

    public Cdo(dm dmVar) {
        super(dmVar);
    }

    @Override // com.amap.api.col.s.dm
    protected final byte[] a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        return cb.a(bArr);
    }
}
