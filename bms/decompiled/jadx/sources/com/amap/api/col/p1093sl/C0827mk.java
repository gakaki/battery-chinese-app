package com.amap.api.col.p1093sl;

import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.mk */
/* JADX INFO: compiled from: UploadBufferBuilder.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0827mk extends AbstractC0824mh {

    /* JADX INFO: renamed from: b */
    private static C0827mk f2515b = new C0827mk();

    /* JADX INFO: renamed from: a */
    private static String m3353a(String str) {
        return str == null ? "" : str;
    }

    /* JADX INFO: renamed from: b */
    public static C0827mk m3354b() {
        return f2515b;
    }

    private C0827mk() {
        super(5120);
    }

    /* JADX INFO: renamed from: a */
    public final byte[] m3355a(byte[] bArr, byte[] bArr2, List<? extends C0831mo> list) {
        if (list == null) {
            return null;
        }
        try {
            int size = list.size();
            if (size <= 0 || bArr == null) {
                return null;
            }
            m3345a();
            int iM3385a = C0834mr.m3385a((C0873oc) this.f2513a, bArr);
            int[] iArr = new int[size];
            for (int i = 0; i < size; i++) {
                C0831mo c0831mo = list.get(i);
                iArr[i] = C0839mw.m3421a(this.f2513a, (byte) c0831mo.m3375a(), C0839mw.m3422a(this.f2513a, c0831mo.m3376b()));
            }
            this.f2513a.m3636c(C0834mr.m3384a(this.f2513a, iM3385a, bArr2 != null ? C0834mr.m3388b(this.f2513a, bArr2) : 0, C0834mr.m3386a(this.f2513a, iArr)));
            return this.f2513a.m3637c();
        } catch (Throwable th) {
            C0865nv.m3591a(th);
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    public final byte[] m3356c() {
        super.m3345a();
        try {
            this.f2513a.m3636c(C0864nu.m3577a(this.f2513a, C0863nt.m3543a(), this.f2513a.mo3352a(C0863nt.m3555f()), this.f2513a.mo3352a(C0863nt.m3549c()), (byte) C0863nt.m3569m(), this.f2513a.mo3352a(C0863nt.m3561i()), this.f2513a.mo3352a(C0863nt.m3559h()), this.f2513a.mo3352a(m3353a(C0863nt.m3557g())), this.f2513a.mo3352a(m3353a(C0863nt.m3563j())), C0862ns.m3539a(C0863nt.m3571n()), this.f2513a.mo3352a(C0863nt.m3567l()), this.f2513a.mo3352a(C0863nt.m3565k()), this.f2513a.mo3352a(C0863nt.m3551d()), this.f2513a.mo3352a(C0863nt.m3553e())));
            return this.f2513a.m3637c();
        } catch (Exception e) {
            C0865nv.m3591a(e);
            return null;
        }
    }
}
