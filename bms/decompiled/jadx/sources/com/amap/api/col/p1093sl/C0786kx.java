package com.amap.api.col.p1093sl;

import com.amap.api.col.p1093sl.AbstractC0792lc;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kx */
/* JADX INFO: compiled from: DownloadManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0786kx {

    /* JADX INFO: renamed from: a */
    private C0788kz f2039a;

    /* JADX INFO: renamed from: b */
    private AbstractC0792lc f2040b;

    /* JADX INFO: renamed from: c */
    private long f2041c;

    /* JADX INFO: renamed from: d */
    private long f2042d;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kx$a */
    /* JADX INFO: compiled from: DownloadManager.java */
    public interface a {
        void onDownload(byte[] bArr, long j);

        void onException(Throwable th);

        void onFinish();

        void onStop();
    }

    public C0786kx(AbstractC0792lc abstractC0792lc) {
        this(abstractC0792lc, (byte) 0);
    }

    private C0786kx(AbstractC0792lc abstractC0792lc, byte b) {
        this(abstractC0792lc, 0L, -1L, false);
    }

    public C0786kx(AbstractC0792lc abstractC0792lc, long j, long j2, boolean z) {
        this.f2040b = abstractC0792lc;
        this.f2041c = j;
        this.f2042d = j2;
        abstractC0792lc.setHttpProtocol(z ? AbstractC0792lc.c.HTTPS : AbstractC0792lc.c.HTTP);
        this.f2040b.setDegradeAbility(AbstractC0792lc.a.SINGLE);
    }

    /* JADX INFO: renamed from: a */
    public final void m3075a(a aVar) {
        try {
            C0788kz c0788kz = new C0788kz();
            this.f2039a = c0788kz;
            c0788kz.m3118b(this.f2042d);
            this.f2039a.m3115a(this.f2041c);
            C0784kv.m3055a();
            if (C0784kv.m3060b(this.f2040b)) {
                this.f2040b.setDegradeType(AbstractC0792lc.b.NEVER_GRADE);
                this.f2039a.m3116a(this.f2040b, aVar);
            } else {
                this.f2040b.setDegradeType(AbstractC0792lc.b.DEGRADE_ONLY);
                this.f2039a.m3116a(this.f2040b, aVar);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3074a() {
        C0788kz c0788kz = this.f2039a;
        if (c0788kz != null) {
            c0788kz.m3114a();
        }
    }
}
