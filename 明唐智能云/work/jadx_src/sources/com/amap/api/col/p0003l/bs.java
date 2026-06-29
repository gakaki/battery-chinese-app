package com.amap.api.col.p0003l;

import android.content.Context;
import com.amap.api.col.p0003l.by;
import com.amap.api.col.p0003l.fr;
import com.amap.api.col.p0003l.hy;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.MapsInitializer;
import java.io.File;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: compiled from: NetFileFetch.java */
/* JADX INFO: loaded from: classes.dex */
public final class bs implements hy.a {
    bt a;
    long d;
    bn f;
    a h;
    private Context i;
    private by j;
    private String k;
    private Cif l;
    private bo m;
    long b = 0;
    long c = 0;
    boolean e = true;
    long g = 0;
    private boolean n = false;

    /* JADX INFO: compiled from: NetFileFetch.java */
    public interface a {
        void c();
    }

    public bs(bt btVar, String str, Context context, by byVar) throws IOException {
        this.a = null;
        this.f = bn.a(context.getApplicationContext());
        this.a = btVar;
        this.i = context;
        this.k = str;
        this.j = byVar;
        d();
    }

    private void c() throws IOException {
        bz bzVar = new bz(this.k);
        bzVar.setConnectionTimeout(30000);
        bzVar.setSoTimeout(30000);
        this.l = new Cif(bzVar, this.b, this.c, MapsInitializer.getProtocol() == 2);
        this.m = new bo(this.a.b() + File.separator + this.a.c(), this.b);
    }

    private void d() {
        File file = new File(this.a.b() + this.a.c());
        if (file.exists()) {
            this.e = false;
            this.b = file.length();
            try {
                long jG = g();
                this.d = jG;
                this.c = jG;
                return;
            } catch (IOException unused) {
                by byVar = this.j;
                if (byVar != null) {
                    byVar.a(by.a.file_io_exception);
                    return;
                }
                return;
            }
        }
        this.b = 0L;
        this.c = 0L;
    }

    public final void a() {
        try {
            if (dx.d(this.i)) {
                f();
                if (fk.a != 1) {
                    if (this.j != null) {
                        this.j.a(by.a.amap_exception);
                        return;
                    }
                    return;
                }
                if (!e()) {
                    this.e = true;
                }
                if (this.e) {
                    long jG = g();
                    this.d = jG;
                    if (jG != -1 && jG != -2) {
                        this.c = jG;
                    }
                    this.b = 0L;
                }
                if (this.j != null) {
                    this.j.m();
                }
                if (this.b >= this.c) {
                    onFinish();
                    return;
                } else {
                    c();
                    this.l.a(this);
                    return;
                }
            }
            if (this.j != null) {
                this.j.a(by.a.network_exception);
            }
        } catch (AMapException e) {
            gy.b(e, "SiteFileFetch", "download");
            by byVar = this.j;
            if (byVar != null) {
                byVar.a(by.a.amap_exception);
            }
        } catch (IOException unused) {
            by byVar2 = this.j;
            if (byVar2 != null) {
                byVar2.a(by.a.file_io_exception);
            }
        }
    }

    private boolean e() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.a.b());
        sb.append(File.separator);
        sb.append(this.a.c());
        return new File(sb.toString()).length() >= 10;
    }

    private void f() throws AMapException {
        if (fk.a != 1) {
            for (int i = 0; i < 3; i++) {
                try {
                    fk.a(this.i, dx.a(), "", (Map<String, String>) null);
                } catch (Throwable th) {
                    gy.b(th, "SiteFileFetch", "authOffLineDownLoad");
                    th.printStackTrace();
                }
                if (fk.a == 1) {
                    return;
                }
            }
        }
    }

    /* JADX INFO: compiled from: NetFileFetch.java */
    private static class b extends db {
        private final String a;

        @Override // com.amap.api.col.p0003l.id
        public final Map<String, String> getRequestHead() {
            return null;
        }

        @Override // com.amap.api.col.p0003l.id
        public final boolean isSupportIPV6() {
            return false;
        }

        public b(String str) {
            this.a = str;
        }

        @Override // com.amap.api.col.p0003l.id
        public final String getURL() {
            return this.a;
        }

        @Override // com.amap.api.col.p0003l.id
        public final String getIPV6URL() {
            return getURL();
        }
    }

    private long g() throws IOException {
        if (fr.a(this.i, dx.a()).a != fr.c.SuccessCode) {
            return -1L;
        }
        String strA = this.a.a();
        Map<String, String> mapD = null;
        try {
            ic.b();
            mapD = ic.d((id) new b(strA), MapsInitializer.getProtocol() == 2);
        } catch (fi e) {
            e.printStackTrace();
        }
        int i = -1;
        if (mapD != null) {
            for (String str : mapD.keySet()) {
                if ("Content-Length".equalsIgnoreCase(str)) {
                    i = Integer.parseInt(mapD.get(str));
                }
            }
        }
        return i;
    }

    private void h() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (this.a == null || jCurrentTimeMillis - this.g <= 500) {
            return;
        }
        i();
        this.g = jCurrentTimeMillis;
        a(this.b);
    }

    private void i() {
        this.f.a(this.a.e(), this.a.d(), this.d, this.b, this.c);
    }

    private void a(long j) {
        by byVar;
        long j2 = this.d;
        if (j2 <= 0 || (byVar = this.j) == null) {
            return;
        }
        byVar.a(j2, j);
        this.g = System.currentTimeMillis();
    }

    public final void b() {
        Cif cif = this.l;
        if (cif != null) {
            cif.a();
        }
    }

    @Override // com.amap.api.col.3l.hy.a
    public final void onStop() {
        if (this.n) {
            return;
        }
        by byVar = this.j;
        if (byVar != null) {
            byVar.o();
        }
        i();
    }

    @Override // com.amap.api.col.3l.hy.a
    public final void onFinish() {
        h();
        by byVar = this.j;
        if (byVar != null) {
            byVar.n();
        }
        bo boVar = this.m;
        if (boVar != null) {
            boVar.a();
        }
        a aVar = this.h;
        if (aVar != null) {
            aVar.c();
        }
    }

    @Override // com.amap.api.col.3l.hy.a
    public final void onException(Throwable th) {
        bo boVar;
        this.n = true;
        b();
        by byVar = this.j;
        if (byVar != null) {
            byVar.a(by.a.network_exception);
        }
        if ((th instanceof IOException) || (boVar = this.m) == null) {
            return;
        }
        boVar.a();
    }

    @Override // com.amap.api.col.3l.hy.a
    public final void onDownload(byte[] bArr, long j) {
        try {
            this.m.a(bArr);
            this.b = j;
            h();
        } catch (IOException e) {
            e.printStackTrace();
            gy.b(e, "fileAccessI", "fileAccessI.write(byte[] data)");
            by byVar = this.j;
            if (byVar != null) {
                byVar.a(by.a.file_io_exception);
            }
            Cif cif = this.l;
            if (cif != null) {
                cif.a();
            }
        }
    }

    public final void a(a aVar) {
        this.h = aVar;
    }
}
