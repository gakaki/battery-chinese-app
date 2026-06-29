package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0786kx;
import com.amap.api.col.p1093sl.InterfaceC0545bz;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.MapsInitializer;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import io.dcloud.common.constant.AbsoluteConst;
import java.io.File;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bt */
/* JADX INFO: compiled from: NetFileFetch.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0539bt implements C0786kx.a {

    /* JADX INFO: renamed from: a */
    C0540bu f452a;

    /* JADX INFO: renamed from: d */
    long f455d;

    /* JADX INFO: renamed from: f */
    C0534bo f457f;

    /* JADX INFO: renamed from: h */
    a f459h;

    /* JADX INFO: renamed from: i */
    private Context f460i;

    /* JADX INFO: renamed from: j */
    private InterfaceC0545bz f461j;

    /* JADX INFO: renamed from: k */
    private String f462k;

    /* JADX INFO: renamed from: l */
    private C0794le f463l;

    /* JADX INFO: renamed from: m */
    private C0535bp f464m;

    /* JADX INFO: renamed from: b */
    long f453b = 0;

    /* JADX INFO: renamed from: c */
    long f454c = 0;

    /* JADX INFO: renamed from: e */
    boolean f456e = true;

    /* JADX INFO: renamed from: g */
    long f458g = 0;

    /* JADX INFO: renamed from: n */
    private boolean f465n = false;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bt$a */
    /* JADX INFO: compiled from: NetFileFetch.java */
    public interface a {
        /* JADX INFO: renamed from: c */
        void mo1104c();
    }

    /* JADX INFO: renamed from: a */
    public final void m1170a(a aVar) {
        this.f459h = aVar;
    }

    public C0539bt(C0540bu c0540bu, String str, Context context, InterfaceC0545bz interfaceC0545bz) throws IOException {
        this.f452a = null;
        this.f457f = C0534bo.m1143a(context.getApplicationContext());
        this.f452a = c0540bu;
        this.f460i = context;
        this.f462k = str;
        this.f461j = interfaceC0545bz;
        m1163d();
    }

    /* JADX INFO: renamed from: c */
    private void m1162c() throws IOException {
        C0547ca c0547ca = new C0547ca(this.f462k);
        c0547ca.setConnectionTimeout(HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT);
        c0547ca.setSoTimeout(HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT);
        this.f463l = new C0794le(c0547ca, this.f453b, this.f454c, MapsInitializer.getProtocol() == 2);
        this.f464m = new C0535bp(this.f452a.m1173b() + File.separator + this.f452a.m1174c(), this.f453b);
    }

    /* JADX INFO: renamed from: d */
    private void m1163d() {
        File file = new File(this.f452a.m1173b() + this.f452a.m1174c());
        if (!file.exists()) {
            this.f453b = 0L;
            this.f454c = 0L;
            return;
        }
        this.f456e = false;
        this.f453b = file.length();
        try {
            long jM1166g = m1166g();
            this.f455d = jM1166g;
            this.f454c = jM1166g;
        } catch (IOException unused) {
            InterfaceC0545bz interfaceC0545bz = this.f461j;
            if (interfaceC0545bz != null) {
                interfaceC0545bz.mo977a(InterfaceC0545bz.a.file_io_exception);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1169a() {
        try {
            if (!C0598dy.m1570d(this.f460i)) {
                InterfaceC0545bz interfaceC0545bz = this.f461j;
                if (interfaceC0545bz != null) {
                    interfaceC0545bz.mo977a(InterfaceC0545bz.a.network_exception);
                    return;
                }
                return;
            }
            m1165f();
            if (C0717ii.f1476a != 1) {
                InterfaceC0545bz interfaceC0545bz2 = this.f461j;
                if (interfaceC0545bz2 != null) {
                    interfaceC0545bz2.mo977a(InterfaceC0545bz.a.amap_exception);
                    return;
                }
                return;
            }
            if (!m1164e()) {
                this.f456e = true;
            }
            if (this.f456e) {
                long jM1166g = m1166g();
                this.f455d = jM1166g;
                if (jM1166g != -1 && jM1166g != -2) {
                    this.f454c = jM1166g;
                }
                this.f453b = 0L;
            }
            InterfaceC0545bz interfaceC0545bz3 = this.f461j;
            if (interfaceC0545bz3 != null) {
                interfaceC0545bz3.mo993m();
            }
            if (this.f453b >= this.f454c) {
                onFinish();
            } else {
                m1162c();
                this.f463l.m3075a(this);
            }
        } catch (AMapException e) {
            C0759jx.m2895c(e, "SiteFileFetch", AbsoluteConst.SPNAME_DOWNLOAD);
            InterfaceC0545bz interfaceC0545bz4 = this.f461j;
            if (interfaceC0545bz4 != null) {
                interfaceC0545bz4.mo977a(InterfaceC0545bz.a.amap_exception);
            }
        } catch (IOException unused) {
            InterfaceC0545bz interfaceC0545bz5 = this.f461j;
            if (interfaceC0545bz5 != null) {
                interfaceC0545bz5.mo977a(InterfaceC0545bz.a.file_io_exception);
            }
        }
    }

    /* JADX INFO: renamed from: e */
    private boolean m1164e() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.f452a.m1173b());
        sb.append(File.separator);
        sb.append(this.f452a.m1174c());
        return new File(sb.toString()).length() >= 10;
    }

    /* JADX INFO: renamed from: f */
    private void m1165f() throws AMapException {
        if (C0717ii.f1476a != 1) {
            for (int i = 0; i < 3; i++) {
                try {
                    C0717ii.m2420a(this.f460i, C0598dy.m1529a(), "", (Map<String, String>) null);
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "SiteFileFetch", "authOffLineDownLoad");
                    th.printStackTrace();
                }
                if (C0717ii.f1476a == 1) {
                    return;
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.bt$b */
    /* JADX INFO: compiled from: NetFileFetch.java */
    private static class b extends AbstractC0576dc {

        /* JADX INFO: renamed from: a */
        private final String f466a;

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final Map<String, String> getRequestHead() {
            return null;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getURL() {
            return this.f466a;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final boolean isSupportIPV6() {
            return false;
        }

        public b(String str) {
            this.f466a = str;
        }

        @Override // com.amap.api.col.p1093sl.AbstractC0792lc
        public final String getIPV6URL() {
            return getURL();
        }
    }

    /* JADX INFO: renamed from: g */
    private long m1166g() throws IOException {
        Map<String, String> mapM3167d;
        if (C0725iq.m2596a(this.f460i, C0598dy.m1529a()).f1681a != C0725iq.c.SuccessCode) {
            return -1L;
        }
        String strM1172a = this.f452a.m1172a();
        try {
            C0791lb.m3164b();
            mapM3167d = C0791lb.m3167d((AbstractC0792lc) new b(strM1172a), MapsInitializer.getProtocol() == 2);
        } catch (C0715ig e) {
            e.printStackTrace();
            mapM3167d = null;
        }
        int i = -1;
        if (mapM3167d != null) {
            for (String str : mapM3167d.keySet()) {
                if ("Content-Length".equalsIgnoreCase(str)) {
                    i = Integer.parseInt(mapM3167d.get(str));
                }
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: h */
    private void m1167h() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (this.f452a == null || jCurrentTimeMillis - this.f458g <= 500) {
            return;
        }
        m1168i();
        this.f458g = jCurrentTimeMillis;
        m1161a(this.f453b);
    }

    /* JADX INFO: renamed from: i */
    private void m1168i() {
        this.f457f.m1152a(this.f452a.m1176e(), this.f452a.m1175d(), this.f455d, this.f453b, this.f454c);
    }

    /* JADX INFO: renamed from: a */
    private void m1161a(long j) {
        InterfaceC0545bz interfaceC0545bz;
        long j2 = this.f455d;
        if (j2 <= 0 || (interfaceC0545bz = this.f461j) == null) {
            return;
        }
        interfaceC0545bz.mo976a(j2, j);
        this.f458g = System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: b */
    public final void m1171b() {
        C0794le c0794le = this.f463l;
        if (c0794le != null) {
            c0794le.m3074a();
        }
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onStop() {
        if (this.f465n) {
            return;
        }
        InterfaceC0545bz interfaceC0545bz = this.f461j;
        if (interfaceC0545bz != null) {
            interfaceC0545bz.mo995o();
        }
        m1168i();
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onFinish() {
        m1167h();
        InterfaceC0545bz interfaceC0545bz = this.f461j;
        if (interfaceC0545bz != null) {
            interfaceC0545bz.mo994n();
        }
        C0535bp c0535bp = this.f464m;
        if (c0535bp != null) {
            c0535bp.m1158a();
        }
        a aVar = this.f459h;
        if (aVar != null) {
            aVar.mo1104c();
        }
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onException(Throwable th) {
        C0535bp c0535bp;
        this.f465n = true;
        m1171b();
        InterfaceC0545bz interfaceC0545bz = this.f461j;
        if (interfaceC0545bz != null) {
            interfaceC0545bz.mo977a(InterfaceC0545bz.a.network_exception);
        }
        if ((th instanceof IOException) || (c0535bp = this.f464m) == null) {
            return;
        }
        c0535bp.m1158a();
    }

    @Override // com.amap.api.col.p1093sl.C0786kx.a
    public final void onDownload(byte[] bArr, long j) {
        try {
            this.f464m.m1157a(bArr);
            this.f453b = j;
            m1167h();
        } catch (IOException e) {
            e.printStackTrace();
            C0759jx.m2895c(e, "fileAccessI", "fileAccessI.write(byte[] data)");
            InterfaceC0545bz interfaceC0545bz = this.f461j;
            if (interfaceC0545bz != null) {
                interfaceC0545bz.mo977a(InterfaceC0545bz.a.file_io_exception);
            }
            C0794le c0794le = this.f463l;
            if (c0794le != null) {
                c0794le.m3074a();
            }
        }
    }
}
