package com.amap.api.col.p0003l;

import android.content.Context;
import android.text.TextUtils;
import java.io.IOException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: compiled from: HeaderAddStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class iq extends iu {
    private Context a;
    private String b;
    private hp e;
    private Object[] f;

    public iq(Context context, iu iuVar, hp hpVar, String str, Object... objArr) {
        super(iuVar);
        this.a = context;
        this.b = str;
        this.e = hpVar;
        this.f = objArr;
    }

    @Override // com.amap.api.col.p0003l.iu
    protected final byte[] a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        String strA = fv.a(bArr);
        if (TextUtils.isEmpty(strA)) {
            return null;
        }
        return fv.a("{\"pinfo\":\"" + fv.a(this.e.b(fv.a(b()))) + "\",\"els\":[" + strA + "]}");
    }

    private String b() {
        try {
            return String.format(fv.c(this.b), this.f);
        } catch (Throwable th) {
            th.printStackTrace();
            gy.b(th, "ofm", "gpj");
            return "";
        }
    }
}
