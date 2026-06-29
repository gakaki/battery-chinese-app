package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0786kx;
import com.facebook.cache.disk.DefaultDiskStorage;
import java.io.File;
import java.io.RandomAccessFile;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.v */
/* JADX INFO: compiled from: AuthTaskDownload.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0881v implements C0786kx.a {

    /* JADX INFO: renamed from: a */
    a f2723a;

    /* JADX INFO: renamed from: b */
    private final Context f2724b;

    /* JADX INFO: renamed from: c */
    private RandomAccessFile f2725c;

    /* JADX INFO: renamed from: d */
    private C0794le f2726d;

    /* JADX INFO: renamed from: e */
    private String f2727e;

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onStop() {
    }

    public C0881v(Context context, a aVar) {
        this.f2724b = context.getApplicationContext();
        this.f2723a = aVar;
        this.f2726d = new C0794le(new b(aVar));
        this.f2727e = aVar.m3677c();
    }

    /* JADX INFO: renamed from: a */
    public final void m3673a() {
        C0794le c0794le;
        if (C0495ac.f174a == null || C0725iq.m2596a(C0495ac.f174a, C0598dy.m1529a()).f1681a == C0725iq.c.SuccessCode) {
            try {
                if (!m3672b() || (c0794le = this.f2726d) == null) {
                    return;
                }
                c0794le.m3075a(this);
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AuthTaskDownload", "startDownload()");
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private boolean m3672b() {
        c cVarM3679e = this.f2723a.m3679e();
        return (cVarM3679e != null && cVarM3679e.m3682c() && C0588do.m1452a(this.f2724b, cVarM3679e.m3680a(), cVarM3679e.m3681b(), "").equalsIgnoreCase(this.f2723a.m3676b())) ? false : true;
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onDownload(byte[] bArr, long j) {
        try {
            if (this.f2725c == null) {
                File file = new File(this.f2727e);
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                this.f2725c = new RandomAccessFile(file, "rw");
            }
            this.f2725c.seek(j);
            this.f2725c.write(bArr);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AuthTaskDownload", "onDownload()");
        }
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onFinish() {
        RandomAccessFile randomAccessFile;
        try {
            randomAccessFile = this.f2725c;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AuthTaskDownload", "onFinish()");
        }
        if (randomAccessFile == null) {
            return;
        }
        try {
            randomAccessFile.close();
        } catch (Throwable th2) {
            C0759jx.m2895c(th2, "AuthTaskDownload", "onFinish3");
        }
        String strM3676b = this.f2723a.m3676b();
        String strM2588a = C0724ip.m2588a(this.f2727e);
        if (strM2588a != null && strM3676b.equalsIgnoreCase(strM2588a)) {
            String strM3678d = this.f2723a.m3678d();
            try {
                C0536bq c0536bq = new C0536bq();
                File file = new File(this.f2727e);
                c0536bq.m1160a(file, new File(strM3678d), -1L, C0542bw.m1195a(file), null);
                c cVarM3679e = this.f2723a.m3679e();
                if (cVarM3679e != null && cVarM3679e.m3682c()) {
                    C0588do.m1453a(this.f2724b, cVarM3679e.m3680a(), cVarM3679e.m3681b(), (Object) strM2588a);
                }
                new File(this.f2727e).delete();
                return;
            } catch (Throwable th3) {
                C0759jx.m2895c(th3, "AuthTaskDownload", "onFinish1");
                return;
            }
        }
        try {
            new File(this.f2727e).delete();
            return;
        } catch (Throwable th4) {
            C0759jx.m2895c(th4, "AuthTaskDownload", "onFinish");
            return;
        }
        C0759jx.m2895c(th, "AuthTaskDownload", "onFinish()");
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onException(Throwable th) {
        try {
            RandomAccessFile randomAccessFile = this.f2725c;
            if (randomAccessFile == null) {
                return;
            }
            randomAccessFile.close();
        } catch (Throwable th2) {
            C0759jx.m2895c(th2, "AuthTaskDownload", "onException()");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.v$c */
    /* JADX INFO: compiled from: AuthTaskDownload.java */
    static class c {

        /* JADX INFO: renamed from: a */
        protected String f2735a;

        /* JADX INFO: renamed from: b */
        protected String f2736b;

        /* JADX INFO: renamed from: a */
        public final String m3680a() {
            return this.f2735a;
        }

        /* JADX INFO: renamed from: b */
        public final String m3681b() {
            return this.f2736b;
        }

        public c(String str, String str2) {
            this.f2735a = str;
            this.f2736b = str2;
        }

        /* JADX INFO: renamed from: c */
        public final boolean m3682c() {
            return (TextUtils.isEmpty(this.f2735a) || TextUtils.isEmpty(this.f2736b)) ? false : true;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.v$a */
    /* JADX INFO: compiled from: AuthTaskDownload.java */
    static class a {

        /* JADX INFO: renamed from: a */
        protected String f2728a;

        /* JADX INFO: renamed from: b */
        protected String f2729b;

        /* JADX INFO: renamed from: c */
        protected String f2730c;

        /* JADX INFO: renamed from: d */
        protected String f2731d;

        /* JADX INFO: renamed from: e */
        protected String f2732e;

        /* JADX INFO: renamed from: f */
        protected c f2733f;

        /* JADX INFO: renamed from: a */
        public final String m3674a() {
            return this.f2728a;
        }

        /* JADX INFO: renamed from: a */
        public final void m3675a(c cVar) {
            this.f2733f = cVar;
        }

        /* JADX INFO: renamed from: b */
        public final String m3676b() {
            return this.f2729b;
        }

        /* JADX INFO: renamed from: c */
        public final String m3677c() {
            return this.f2731d;
        }

        /* JADX INFO: renamed from: d */
        public final String m3678d() {
            return this.f2732e;
        }

        /* JADX INFO: renamed from: e */
        public final c m3679e() {
            return this.f2733f;
        }

        public a(String str, String str2, String str3, String str4) {
            this.f2728a = str;
            this.f2729b = str2;
            this.f2730c = str3;
            this.f2731d = str4 + DefaultDiskStorage.FileType.TEMP;
            this.f2732e = str4;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.v$d */
    /* JADX INFO: compiled from: AuthTaskDownload.java */
    static class d extends a {
        public d(String str, String str2, String str3, String str4) {
            super(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: a */
        public final void m3683a(String str, String str2) {
            m3675a(new c(str, str2));
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.v$b */
    /* JADX INFO: compiled from: AuthTaskDownload.java */
    static class b extends AbstractC0576dc {

        /* JADX INFO: renamed from: a */
        private final a f2734a;

        @Override // com.amap.api.col.p1093sl.AbstractC0576dc, com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getParams() {
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getRequestHead() {
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final boolean isSupportIPV6() {
            return false;
        }

        b(a aVar) {
            this.f2734a = aVar;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            a aVar = this.f2734a;
            if (aVar != null) {
                return aVar.m3674a();
            }
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getIPV6URL() {
            return getURL();
        }
    }
}
