package com.amap.api.col.p1093sl;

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

/* JADX INFO: renamed from: com.amap.api.col.3sl.lq */
/* JADX INFO: compiled from: HeaderAddStrategy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0806lq extends AbstractC0810lu {

    /* JADX INFO: renamed from: a */
    private Context f2242a;

    /* JADX INFO: renamed from: b */
    private String f2243b;

    /* JADX INFO: renamed from: e */
    private AbstractC0777ko f2244e;

    /* JADX INFO: renamed from: f */
    private Object[] f2245f;

    public C0806lq(Context context, AbstractC0810lu abstractC0810lu, AbstractC0777ko abstractC0777ko, String str, Object... objArr) {
        super(abstractC0810lu);
        this.f2242a = context;
        this.f2243b = str;
        this.f2244e = abstractC0777ko;
        this.f2245f = objArr;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0810lu
    /* JADX INFO: renamed from: a */
    protected final byte[] mo3218a(byte[] bArr) throws BadPaddingException, NoSuchPaddingException, InvalidKeySpecException, IllegalBlockSizeException, NoSuchAlgorithmException, IOException, InvalidKeyException, CertificateException {
        String strM2657a = C0729iu.m2657a(bArr);
        if (TextUtils.isEmpty(strM2657a)) {
            return null;
        }
        return C0729iu.m2664a("{\"pinfo\":\"" + C0729iu.m2657a(this.f2244e.m2995b(C0729iu.m2664a(m3220b()))) + "\",\"els\":[" + strM2657a + "]}");
    }

    /* JADX INFO: renamed from: b */
    private String m3220b() {
        try {
            return String.format(C0729iu.m2670c(this.f2243b), this.f2245f);
        } catch (Throwable th) {
            th.printStackTrace();
            C0759jx.m2895c(th, "ofm", "gpj");
            return "";
        }
    }
}
