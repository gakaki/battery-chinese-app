package com.amap.api.col.p1093sl;

import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lu */
/* JADX INFO: compiled from: UpdateDataStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0810lu {

    /* JADX INFO: renamed from: c */
    AbstractC0810lu f2251c;

    /* JADX INFO: renamed from: d */
    byte[] f2252d = null;

    /* JADX INFO: renamed from: a */
    protected abstract byte[] mo3218a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException;

    /* JADX INFO: renamed from: b */
    public void mo3219b(byte[] bArr) {
    }

    AbstractC0810lu() {
    }

    AbstractC0810lu(AbstractC0810lu abstractC0810lu) {
        this.f2251c = abstractC0810lu;
    }

    /* JADX INFO: renamed from: a */
    public final byte[] m3222a() throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        byte[] bArrMo3218a = mo3218a(this.f2252d);
        AbstractC0810lu abstractC0810lu = this.f2251c;
        if (abstractC0810lu == null) {
            return bArrMo3218a;
        }
        abstractC0810lu.f2252d = bArrMo3218a;
        return abstractC0810lu.m3222a();
    }
}
