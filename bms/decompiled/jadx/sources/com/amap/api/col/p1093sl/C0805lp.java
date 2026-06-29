package com.amap.api.col.p1093sl;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lp */
/* JADX INFO: compiled from: EncryptRsaDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0805lp extends AbstractC0810lu {

    /* JADX INFO: renamed from: a */
    private AbstractC0777ko f2241a;

    public C0805lp() {
        this.f2241a = new C0779kq();
    }

    public C0805lp(AbstractC0810lu abstractC0810lu) {
        super(abstractC0810lu);
        this.f2241a = new C0779kq();
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        return this.f2241a.m2995b(bArr);
    }
}
