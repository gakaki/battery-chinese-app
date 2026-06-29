package com.amap.api.col.s;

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
public final class ek extends eo {
    private Context a;
    private String b;
    private dm e;
    private Object[] f;

    public ek(Context context, eo eoVar, dm dmVar, String str, Object... objArr) {
        super(eoVar);
        this.a = context;
        this.b = str;
        this.e = dmVar;
        this.f = objArr;
    }

    @Override // com.amap.api.col.s.eo
    protected final byte[] a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        String strA = ci.a(bArr);
        if (TextUtils.isEmpty(strA)) {
            return null;
        }
        return ci.a("{\"pinfo\":\"" + ci.a(this.e.b(ci.a(b()))) + "\",\"els\":[" + strA + "]}");
    }

    private String b() {
        try {
            return String.format(ci.c(this.b), this.f);
        } catch (Throwable th) {
            th.printStackTrace();
            df.c(th, "ofm", "gpj");
            return "";
        }
    }
}
