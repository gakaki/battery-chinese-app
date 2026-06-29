package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0785kw;
import com.amap.api.col.p1093sl.C0728it;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.d */
/* JADX INFO: compiled from: LocationRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1075d extends AbstractC0785kw {

    /* JADX INFO: renamed from: d */
    Map<String, String> f4264d;

    /* JADX INFO: renamed from: e */
    String f4265e;

    /* JADX INFO: renamed from: f */
    String f4266f;

    /* JADX INFO: renamed from: g */
    byte[] f4267g;

    /* JADX INFO: renamed from: h */
    byte[] f4268h;

    /* JADX INFO: renamed from: i */
    boolean f4269i;

    /* JADX INFO: renamed from: j */
    String f4270j;

    /* JADX INFO: renamed from: k */
    Map<String, String> f4271k;

    /* JADX INFO: renamed from: p */
    boolean f4272p;

    /* JADX INFO: renamed from: q */
    private String f4273q;

    /* JADX INFO: renamed from: a */
    public final void m4536a(String str) {
        this.f4270j = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m4537a(Map<String, String> map) {
        this.f4271k = map;
    }

    /* JADX INFO: renamed from: a */
    public final void m4538a(boolean z) {
        this.f4269i = z;
    }

    /* JADX INFO: renamed from: b */
    public final void m4539b(String str) {
        this.f4265e = str;
    }

    /* JADX INFO: renamed from: b */
    public final void m4540b(Map<String, String> map) {
        this.f4264d = map;
    }

    /* JADX INFO: renamed from: b */
    public final void m4541b(boolean z) {
        this.f4272p = z;
    }

    /* JADX INFO: renamed from: c */
    public final void m4543c(String str) {
        this.f4266f = str;
    }

    /* JADX INFO: renamed from: c */
    public final void m4544c(byte[] bArr) {
        this.f4267g = bArr;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw
    /* JADX INFO: renamed from: c */
    public final byte[] mo2470c() {
        return this.f4267g;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw
    /* JADX INFO: renamed from: d */
    public final byte[] mo2471d() {
        return this.f4268h;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw
    /* JADX INFO: renamed from: f */
    public final boolean mo3071f() {
        return this.f4269i;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw
    /* JADX INFO: renamed from: g */
    public final String mo3072g() {
        return this.f4270j;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPDNSName() {
        return this.f4273q;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0723io, com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return this.f4266f;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw, com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getParams() {
        return this.f4271k;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final Map<String, String> getRequestHead() {
        return this.f4264d;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getSDKName() {
        return "loc";
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return this.f4265e;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0785kw
    /* JADX INFO: renamed from: h */
    protected final boolean mo3073h() {
        return this.f4272p;
    }

    /* JADX INFO: renamed from: b */
    public final void m4542b(byte[] bArr) {
        ByteArrayOutputStream byteArrayOutputStream = null;
        try {
            ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
            if (bArr != null) {
                try {
                    byteArrayOutputStream2.write(m3066a(bArr));
                    byteArrayOutputStream2.write(bArr);
                } catch (Throwable th) {
                    th = th;
                    byteArrayOutputStream = byteArrayOutputStream2;
                    try {
                        th.printStackTrace();
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                                return;
                            } catch (IOException e) {
                                e.printStackTrace();
                                return;
                            }
                        }
                        return;
                    } catch (Throwable th2) {
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        throw th2;
                    }
                }
            }
            this.f4268h = byteArrayOutputStream2.toByteArray();
            try {
                byteArrayOutputStream2.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    public C1075d(Context context, C0728it c0728it) {
        super(context, c0728it);
        this.f4264d = null;
        this.f4273q = "";
        this.f4265e = "";
        this.f4266f = "";
        this.f4267g = null;
        this.f4268h = null;
        this.f4269i = false;
        this.f4270j = null;
        this.f4271k = null;
        this.f4272p = false;
    }

    /* JADX INFO: renamed from: d */
    public final void m4545d(String str) {
        if (TextUtils.isEmpty(str)) {
            this.f4273q = "";
        } else {
            this.f4273q = str;
        }
    }
}
