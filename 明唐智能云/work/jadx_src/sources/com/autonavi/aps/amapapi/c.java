package com.autonavi.aps.amapapi;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.net.wifi.WifiInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import androidx.core.view.MotionEventCompat;
import com.alibaba.sdk.android.oss.common.RequestParameters;
import com.amap.api.col.p0003l.fj;
import com.amap.api.col.p0003l.fm;
import com.amap.api.col.p0003l.fn;
import com.amap.api.col.p0003l.fv;
import com.amap.api.col.p0003l.gw;
import com.amap.api.col.p0003l.gy;
import com.amap.api.col.p0003l.hm;
import com.amap.api.col.p0003l.ht;
import com.amap.api.col.p0003l.hw;
import com.amap.api.col.p0003l.ie;
import com.amap.api.col.p0003l.ig;
import com.amap.api.col.p0003l.ih;
import com.amap.api.col.p0003l.in;
import com.amap.api.col.p0003l.ix;
import com.amap.api.col.p0003l.iz;
import com.amap.api.col.p0003l.jd;
import com.amap.api.col.p0003l.je;
import com.amap.api.col.p0003l.jm;
import com.amap.api.col.p0003l.jo;
import com.amap.api.col.p0003l.ki;
import com.amap.api.col.p0003l.kl;
import com.amap.api.col.p0003l.kr;
import com.amap.api.col.p0003l.ks;
import com.amap.api.col.p0003l.kw;
import com.amap.api.col.p0003l.kx;
import com.amap.api.col.p0003l.ky;
import com.autonavi.aps.amapapi.restruct.e;
import com.autonavi.aps.amapapi.restruct.i;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.crypto.KeyGenerator;
import kotlin.UByte;
import org.android.agoo.message.MessageService;

/* JADX INFO: compiled from: CollectionManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class c implements ky {
    private static long k;
    Context a;
    ki d;
    ig e;
    private Handler g;
    private LocationManager h;
    private a i;
    private ArrayList<jo> f = new ArrayList<>();
    i b = null;
    e c = null;
    private volatile boolean j = false;

    private static byte[] b(int i) {
        return new byte[]{(byte) ((i >> 24) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 8) & 255), (byte) (i & 255)};
    }

    private static byte[] c(int i) {
        return new byte[]{(byte) ((i & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8), (byte) (i & 255)};
    }

    static /* synthetic */ byte[] f() {
        return a(128);
    }

    c(Context context) {
        this.a = null;
        this.a = context;
        ig igVar = new ig();
        this.e = igVar;
        in.a(this.a, igVar, gw.k, 100, 1024000, MessageService.MSG_DB_READY_REPORT);
        ig igVar2 = this.e;
        int i = com.autonavi.aps.amapapi.utils.a.g;
        boolean z = com.autonavi.aps.amapapi.utils.a.e;
        int i2 = com.autonavi.aps.amapapi.utils.a.f;
        igVar2.f = new iz(context, i, "kKey", new ix(context, z, i2, i2 * 10, "carrierLocKey"));
        this.e.e = new hm();
    }

    /* JADX INFO: compiled from: CollectionManager.java */
    static class a implements LocationListener {
        private c a;

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
        }

        a(c cVar) {
            this.a = cVar;
        }

        final void a(c cVar) {
            this.a = cVar;
        }

        final void a() {
            this.a = null;
        }

        @Override // android.location.LocationListener
        public final void onLocationChanged(Location location) {
            try {
                if (this.a != null) {
                    this.a.a(location);
                }
            } catch (Throwable unused) {
            }
        }
    }

    final void a() {
        if (com.autonavi.aps.amapapi.utils.i.m(this.a)) {
            return;
        }
        try {
            if (this.i != null && this.h != null) {
                this.h.removeUpdates(this.i);
            }
            if (this.i != null) {
                this.i.a();
            }
            if (this.j) {
                g();
                this.b.a((c) null);
                this.c.a((c) null);
                this.c = null;
                this.b = null;
                this.g = null;
                this.j = false;
            }
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "clm", "stc");
        }
    }

    public final void a(e eVar, i iVar, Handler handler) {
        if (this.j || eVar == null || iVar == null || handler == null || com.autonavi.aps.amapapi.utils.i.m(this.a)) {
            return;
        }
        this.j = true;
        this.c = eVar;
        this.b = iVar;
        iVar.a(this);
        this.c.a(this);
        this.g = handler;
        try {
            if (this.h == null && handler != null) {
                this.h = (LocationManager) this.a.getSystemService(RequestParameters.SUBRESOURCE_LOCATION);
            }
            if (this.i == null) {
                this.i = new a(this);
            }
            this.i.a(this);
            if (this.i != null && this.h != null) {
                this.h.requestLocationUpdates("passive", 1000L, -1.0f, this.i);
            }
            if (this.d == null) {
                ki kiVar = new ki("6.3.0", fj.f(this.a), "S128DF1572465B890OE3F7A13167KLEI", fj.c(this.a), this);
                this.d = kiVar;
                kiVar.a(fm.k()).b(fm.f(this.a)).c(fm.a(this.a)).d(fm.e(this.a)).e(fm.n()).f(fm.f()).g(Build.MODEL).h(Build.MANUFACTURER).i(Build.BRAND).a(Build.VERSION.SDK_INT).j(Build.VERSION.RELEASE).a(ks.a(fm.h())).k(fm.h());
                ki.b();
            }
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "col", "init");
        }
    }

    public final void b() {
        try {
            if (this.g != null) {
                this.g.post(new Runnable() { // from class: com.autonavi.aps.amapapi.c.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (c.this.d == null || c.this.b == null) {
                                return;
                            }
                            ki.b(c.this.b.a());
                        } catch (Throwable th) {
                            com.autonavi.aps.amapapi.utils.b.a(th, "cl", "upwr");
                        }
                    }
                });
            }
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "cl", "upw");
        }
    }

    public final void c() {
        try {
            if (this.d == null || this.c == null) {
                return;
            }
            ki.a(this.c.a());
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "cl", "upc");
        }
    }

    /* JADX INFO: compiled from: CollectionManager.java */
    class b extends je {
        private int b;
        private Location c;

        b(int i) {
            this.b = 0;
            this.b = i;
        }

        b(c cVar, Location location) {
            this(1);
            this.c = location;
        }

        private void a() {
            try {
                if (this.c == null || !c.this.j || com.autonavi.aps.amapapi.utils.i.m(c.this.a)) {
                    return;
                }
                Bundle extras = this.c.getExtras();
                int i = extras != null ? extras.getInt("satellites") : 0;
                if (com.autonavi.aps.amapapi.utils.i.a(this.c, i)) {
                    return;
                }
                if (c.this.b != null && !c.this.b.s) {
                    c.this.b.f();
                }
                ArrayList<ks> arrayListA = c.this.b.a();
                List<kl> listA = c.this.c.a();
                jm.a aVar = new jm.a();
                kr krVar = new kr();
                krVar.i = this.c.getAccuracy();
                krVar.f = this.c.getAltitude();
                krVar.d = this.c.getLatitude();
                krVar.h = this.c.getBearing();
                krVar.e = this.c.getLongitude();
                krVar.j = this.c.isFromMockProvider();
                krVar.a = this.c.getProvider();
                krVar.g = this.c.getSpeed();
                krVar.l = (byte) i;
                krVar.b = System.currentTimeMillis();
                krVar.c = this.c.getTime();
                krVar.k = this.c.getTime();
                aVar.a = krVar;
                aVar.b = arrayListA;
                WifiInfo wifiInfoC = c.this.b.c();
                if (wifiInfoC != null) {
                    aVar.c = ks.a(wifiInfoC.getBSSID());
                }
                aVar.d = i.A;
                aVar.f = this.c.getTime();
                aVar.g = (byte) fm.i(c.this.a);
                aVar.h = fm.n(c.this.a);
                aVar.e = c.this.b.k();
                aVar.j = com.autonavi.aps.amapapi.utils.i.a(c.this.a);
                aVar.i = listA;
                jo joVarA = ki.a(aVar);
                if (joVarA == null) {
                    return;
                }
                synchronized (c.this.f) {
                    c.this.f.add(joVarA);
                    if (c.this.f.size() >= 5) {
                        c.this.e();
                    }
                }
                c.this.d();
            } catch (Throwable th) {
                com.autonavi.aps.amapapi.utils.b.a(th, "cl", "coll");
            }
        }

        private void b() {
            if (com.autonavi.aps.amapapi.utils.i.m(c.this.a)) {
                return;
            }
            ht htVarA = null;
            try {
                long unused = c.k = System.currentTimeMillis();
                if (c.this.e.f.d()) {
                    htVarA = ht.a(new File(c.this.e.a), c.this.e.b);
                    ArrayList arrayList = new ArrayList();
                    byte[] bArrF = c.f();
                    if (bArrF != null) {
                        List listB = c.b(htVarA, c.this.e, arrayList, bArrF);
                        if (listB != null && listB.size() != 0) {
                            c.this.e.f.a_(true);
                            if (ki.a(fv.b(ki.a(com.autonavi.aps.amapapi.security.a.a(bArrF), fn.b(bArrF, ki.a(), fv.c()), listB)))) {
                                c.b(htVarA, arrayList);
                            }
                        }
                        try {
                            htVarA.close();
                            return;
                        } catch (Throwable unused2) {
                            return;
                        }
                    }
                    try {
                        htVarA.close();
                        return;
                    } catch (Throwable unused3) {
                        return;
                    }
                }
                if (htVarA != null) {
                    try {
                        htVarA.close();
                    } catch (Throwable unused4) {
                    }
                }
            } catch (Throwable th) {
                try {
                    gy.b(th, "leg", "uts");
                    if (htVarA != null) {
                        try {
                            htVarA.close();
                        } catch (Throwable unused5) {
                        }
                    }
                } catch (Throwable th2) {
                    if (htVarA != null) {
                        try {
                            htVarA.close();
                        } catch (Throwable unused6) {
                        }
                    }
                    throw th2;
                }
            }
        }

        @Override // com.amap.api.col.p0003l.je
        public final void runTask() {
            int i = this.b;
            if (i == 1) {
                a();
            } else if (i == 2) {
                b();
            } else if (i == 3) {
                c.this.g();
            }
        }
    }

    public final void a(Location location) {
        try {
            if (this.g != null) {
                this.g.post(new b(this, location));
            }
        } catch (Throwable th) {
            gy.b(th, "cl", "olcc");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        try {
            if (!com.autonavi.aps.amapapi.utils.i.m(this.a) && this.f != null && this.f.size() != 0) {
                ArrayList<jo> arrayList = new ArrayList();
                synchronized (this.f) {
                    arrayList.addAll(this.f);
                    this.f.clear();
                }
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArrA = a(256);
                if (bArrA == null) {
                    return;
                }
                byteArrayOutputStream.write(c(bArrA.length));
                byteArrayOutputStream.write(bArrA);
                for (jo joVar : arrayList) {
                    byte[] bArrB = joVar.b();
                    if (bArrB.length >= 10 && bArrB.length <= 65535) {
                        byte[] bArrB2 = fn.b(bArrA, bArrB, fv.c());
                        byteArrayOutputStream.write(c(bArrB2.length));
                        byteArrayOutputStream.write(bArrB2);
                        byteArrayOutputStream.write(b(joVar.a()));
                    }
                }
                ih.a(Long.toString(System.currentTimeMillis()), byteArrayOutputStream.toByteArray(), this.e);
            }
        } catch (Throwable th) {
            com.autonavi.aps.amapapi.utils.b.a(th, "clm", "wtD");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(ht htVar, List<String> list) {
        if (htVar != null) {
            try {
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    htVar.c(it.next());
                }
                htVar.close();
            } catch (Throwable th) {
                gy.b(th, "aps", "dlo");
            }
        }
    }

    public final void d() {
        try {
            if (!com.autonavi.aps.amapapi.utils.i.m(this.a) && System.currentTimeMillis() - k >= com.heytap.mcssdk.constant.a.d) {
                jd.a().a(new b(2));
            }
        } catch (Throwable unused) {
        }
    }

    public final void e() {
        try {
            jd.a().a(new b(3));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x00e4, code lost:
    
        if (r7 == null) goto L69;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00e6, code lost:
    
        r7.close();
     */
    /* JADX WARN: Removed duplicated region for block: B:111:0x003b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:113:0x00dd A[EXC_TOP_SPLITTER, PHI: r5 r9 r16
      0x00dd: PHI (r5v3 int) = (r5v4 int), (r5v5 int) binds: [B:78:0x0109, B:61:0x00db] A[DONT_GENERATE, DONT_INLINE]
      0x00dd: PHI (r9v1 com.amap.api.col.3l.ht$b) = (r9v2 com.amap.api.col.3l.ht$b), (r9v3 com.amap.api.col.3l.ht$b) binds: [B:78:0x0109, B:61:0x00db] A[DONT_GENERATE, DONT_INLINE]
      0x00dd: PHI (r16v3 java.lang.String[]) = (r16v4 java.lang.String[]), (r16v6 java.lang.String[]) binds: [B:78:0x0109, B:61:0x00db] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:131:0x0116 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0104 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.util.List<com.amap.api.col.p0003l.jo> b(com.amap.api.col.p0003l.ht r17, com.amap.api.col.p0003l.ig r18, java.util.List<java.lang.String> r19, byte[] r20) {
        /*
            Method dump skipped, instruction units count: 295
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.autonavi.aps.amapapi.c.b(com.amap.api.col.3l.ht, com.amap.api.col.3l.ig, java.util.List, byte[]):java.util.List");
    }

    @Override // com.amap.api.col.p0003l.ky
    public final kx a(kw kwVar) {
        try {
            com.autonavi.aps.amapapi.trans.b bVar = new com.autonavi.aps.amapapi.trans.b();
            bVar.a(kwVar.b);
            bVar.a(kwVar.a);
            bVar.a(kwVar.d);
            hw.a();
            ie ieVarA = hw.a(bVar);
            kx kxVar = new kx();
            kxVar.c = ieVarA.a;
            kxVar.b = ieVarA.b;
            kxVar.a = 200;
            return kxVar;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static byte[] a(int i) {
        try {
            KeyGenerator keyGenerator = KeyGenerator.getInstance("AES");
            if (keyGenerator == null) {
                return null;
            }
            keyGenerator.init(i);
            return keyGenerator.generateKey().getEncoded();
        } catch (Throwable unused) {
            return null;
        }
    }

    private static int a(byte[] bArr) {
        return ((bArr[0] & UByte.MAX_VALUE) << 24) | (bArr[3] & UByte.MAX_VALUE) | ((bArr[2] & UByte.MAX_VALUE) << 8) | ((bArr[1] & UByte.MAX_VALUE) << 16);
    }
}
