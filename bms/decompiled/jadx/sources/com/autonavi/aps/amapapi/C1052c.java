package com.autonavi.aps.amapapi;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.net.wifi.WifiInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import com.amap.api.col.p1093sl.AbstractC0855nl;
import com.amap.api.col.p1093sl.AbstractRunnableC0821me;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.col.p1093sl.C0720il;
import com.amap.api.col.p1093sl.C0721im;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.col.p1093sl.C0757jv;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.col.p1093sl.C0774kl;
import com.amap.api.col.p1093sl.C0781ks;
import com.amap.api.col.p1093sl.C0784kv;
import com.amap.api.col.p1093sl.C0793ld;
import com.amap.api.col.p1093sl.C0796lg;
import com.amap.api.col.p1093sl.C0797lh;
import com.amap.api.col.p1093sl.C0803ln;
import com.amap.api.col.p1093sl.C0813lx;
import com.amap.api.col.p1093sl.C0815lz;
import com.amap.api.col.p1093sl.C0820md;
import com.amap.api.col.p1093sl.C0829mm;
import com.amap.api.col.p1093sl.C0831mo;
import com.amap.api.col.p1093sl.C0852ni;
import com.amap.api.col.p1093sl.C0861nr;
import com.amap.api.col.p1093sl.C0862ns;
import com.amap.api.col.p1093sl.C0866nw;
import com.amap.api.col.p1093sl.C0867nx;
import com.amap.api.col.p1093sl.InterfaceC0868ny;
import com.autonavi.aps.amapapi.restruct.C1061e;
import com.autonavi.aps.amapapi.restruct.C1064h;
import com.autonavi.aps.amapapi.restruct.C1067k;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.trans.C1073b;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.performance.WXInstanceApm;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.crypto.KeyGenerator;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.c */
/* JADX INFO: compiled from: CollectionManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1052c implements InterfaceC0868ny {

    /* JADX INFO: renamed from: k */
    private static long f4034k;

    /* JADX INFO: renamed from: a */
    Context f4035a;

    /* JADX INFO: renamed from: d */
    C0852ni f4038d;

    /* JADX INFO: renamed from: e */
    C0796lg f4039e;

    /* JADX INFO: renamed from: g */
    private Handler f4041g;

    /* JADX INFO: renamed from: h */
    private LocationManager f4042h;

    /* JADX INFO: renamed from: i */
    private a f4043i;

    /* JADX INFO: renamed from: f */
    private ArrayList<C0831mo> f4040f = new ArrayList<>();

    /* JADX INFO: renamed from: b */
    C1067k f4036b = null;

    /* JADX INFO: renamed from: c */
    C1061e f4037c = null;

    /* JADX INFO: renamed from: j */
    private volatile boolean f4044j = false;

    /* JADX INFO: renamed from: b */
    private static byte[] m4256b(int i) {
        return new byte[]{(byte) ((i >> 24) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 8) & 255), (byte) (i & 255)};
    }

    /* JADX INFO: renamed from: c */
    private static byte[] m4258c(int i) {
        return new byte[]{(byte) ((i & 65280) >> 8), (byte) (i & 255)};
    }

    /* JADX INFO: renamed from: f */
    static /* synthetic */ byte[] m4259f() {
        return m4252a(128);
    }

    C1052c(Context context) {
        this.f4035a = null;
        this.f4035a = context;
        C0796lg c0796lg = new C0796lg();
        this.f4039e = c0796lg;
        C0803ln.m3216a(this.f4035a, c0796lg, C0757jv.f1890k, 100, 1024000, WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        C0796lg c0796lg2 = this.f4039e;
        int i = C1078a.f4344g;
        boolean z = C1078a.f4342e;
        int i2 = C1078a.f4343f;
        c0796lg2.f2204f = new C0815lz(context, i, "kKey", new C0813lx(context, z, i2, i2 * 10, "carrierLocKey"));
        this.f4039e.f2203e = new C0774kl();
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.c$a */
    /* JADX INFO: compiled from: CollectionManager.java */
    static class a implements LocationListener {

        /* JADX INFO: renamed from: a */
        private C1052c f4046a;

        /* JADX INFO: renamed from: a */
        final void m4268a() {
            this.f4046a = null;
        }

        /* JADX INFO: renamed from: a */
        final void m4269a(C1052c c1052c) {
            this.f4046a = c1052c;
        }

        @Override // android.location.LocationListener
        public final void onProviderDisabled(String str) {
        }

        @Override // android.location.LocationListener
        public final void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public final void onStatusChanged(String str, int i, Bundle bundle) {
        }

        a(C1052c c1052c) {
            this.f4046a = c1052c;
        }

        @Override // android.location.LocationListener
        public final void onLocationChanged(Location location) {
            try {
                C1052c c1052c = this.f4046a;
                if (c1052c != null) {
                    c1052c.m4262a(location);
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    final void m4261a() {
        LocationManager locationManager;
        if (C1087j.m4757m(this.f4035a)) {
            C1081d.m4625a();
            return;
        }
        try {
            a aVar = this.f4043i;
            if (aVar != null && (locationManager = this.f4042h) != null) {
                locationManager.removeUpdates(aVar);
            }
            a aVar2 = this.f4043i;
            if (aVar2 != null) {
                aVar2.m4268a();
            }
            if (this.f4044j) {
                m4260g();
                this.f4036b.m4442a((C1052c) null);
                this.f4037c.m4381a((C1052c) null);
                this.f4037c = null;
                this.f4036b = null;
                this.f4041g = null;
                this.f4044j = false;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "clm", "stc");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4263a(C1061e c1061e, C1067k c1067k, Handler handler) {
        LocationManager locationManager;
        C1081d.m4625a();
        if (this.f4044j || c1061e == null || c1067k == null || handler == null) {
            return;
        }
        if (C1087j.m4757m(this.f4035a)) {
            C1081d.m4625a();
            return;
        }
        this.f4044j = true;
        this.f4037c = c1061e;
        this.f4036b = c1067k;
        c1067k.m4442a(this);
        this.f4037c.m4381a(this);
        this.f4041g = handler;
        try {
            if (this.f4042h == null && handler != null) {
                this.f4042h = (LocationManager) this.f4035a.getSystemService("location");
            }
            if (this.f4043i == null) {
                this.f4043i = new a(this);
            }
            this.f4043i.m4269a(this);
            a aVar = this.f4043i;
            if (aVar != null && (locationManager = this.f4042h) != null) {
                locationManager.requestLocationUpdates("passive", 1000L, -1.0f, aVar);
            }
            if (this.f4038d == null) {
                C0852ni c0852ni = new C0852ni("6.4.5", C0716ih.m2415f(this.f4035a), "S128DF1572465B890OE3F7A13167KLEI", C0716ih.m2411c(this.f4035a), this);
                this.f4038d = c0852ni;
                c0852ni.m3518a(C0720il.m2534k()).m3519b(C0720il.m2524f(this.f4035a)).m3520c(C0720il.m2507a(this.f4035a)).m3521d(C0720il.m2522e(this.f4035a)).m3522e(C0720il.m2539n()).m3523f(C0720il.m2523f()).m3524g(Build.MODEL).m3525h(Build.MANUFACTURER).m3526i(Build.BRAND).m3516a(Build.VERSION.SDK_INT).m3527j(Build.VERSION.RELEASE).m3517a(C0862ns.m3539a(C0720il.m2527h())).m3528k(C0720il.m2527h());
                C0852ni.m3514b();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "col", "init");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4264b() {
        try {
            C1081d.m4625a();
            Handler handler = this.f4041g;
            if (handler != null) {
                handler.post(new Runnable() { // from class: com.autonavi.aps.amapapi.c.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (C1052c.this.f4038d == null || C1052c.this.f4036b == null) {
                                return;
                            }
                            C0852ni.m3515b(C1052c.this.f4036b.m4441a());
                        } catch (Throwable th) {
                            C1079b.m4607a(th, "cl", "upwr");
                        }
                    }
                });
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "cl", "upw");
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m4265c() {
        C1061e c1061e;
        try {
            C1081d.m4625a();
            if (this.f4038d == null || (c1061e = this.f4037c) == null) {
                return;
            }
            C0852ni.m3510a(c1061e.m4380a());
        } catch (Throwable th) {
            C1079b.m4607a(th, "cl", "upc");
        }
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.c$b */
    /* JADX INFO: compiled from: CollectionManager.java */
    class b extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: b */
        private int f4048b;

        /* JADX INFO: renamed from: c */
        private Location f4049c;

        b(int i) {
            this.f4048b = i;
        }

        b(C1052c c1052c, Location location) {
            this(1);
            this.f4049c = location;
        }

        /* JADX INFO: renamed from: a */
        private void m4270a() {
            try {
                C1081d.m4625a();
                if (this.f4049c != null && C1052c.this.f4044j) {
                    if (C1087j.m4757m(C1052c.this.f4035a)) {
                        C1081d.m4625a();
                        return;
                    }
                    Bundle extras = this.f4049c.getExtras();
                    int i = extras != null ? extras.getInt("satellites") : 0;
                    if (C1087j.m4715a(this.f4049c, i)) {
                        return;
                    }
                    if (C1052c.this.f4036b != null && !C1052c.this.f4036b.f4211s) {
                        C1052c.this.f4036b.m4451f();
                    }
                    ArrayList<C0862ns> arrayListM4441a = C1052c.this.f4036b.m4441a();
                    List<AbstractC0855nl> listM4380a = C1052c.this.f4037c.m4380a();
                    C0829mm.a aVar = new C0829mm.a();
                    C0861nr c0861nr = new C0861nr();
                    c0861nr.f2609i = this.f4049c.getAccuracy();
                    c0861nr.f2606f = this.f4049c.getAltitude();
                    c0861nr.f2604d = this.f4049c.getLatitude();
                    c0861nr.f2608h = this.f4049c.getBearing();
                    c0861nr.f2605e = this.f4049c.getLongitude();
                    c0861nr.f2610j = this.f4049c.isFromMockProvider();
                    c0861nr.f2601a = this.f4049c.getProvider();
                    c0861nr.f2607g = this.f4049c.getSpeed();
                    c0861nr.f2612l = (byte) i;
                    c0861nr.f2602b = System.currentTimeMillis();
                    c0861nr.f2603c = this.f4049c.getTime();
                    c0861nr.f2611k = this.f4049c.getTime();
                    aVar.f2536a = c0861nr;
                    aVar.f2537b = arrayListM4441a;
                    WifiInfo wifiInfoM4447c = C1052c.this.f4036b.m4447c();
                    if (wifiInfoM4447c != null) {
                        aVar.f2538c = C0862ns.m3539a(C1064h.m4417a(wifiInfoM4447c));
                    }
                    aVar.f2539d = C1067k.f4192z;
                    aVar.f2541f = this.f4049c.getTime();
                    aVar.f2542g = (byte) C0720il.m2529i(C1052c.this.f4035a);
                    aVar.f2543h = C0720il.m2540n(C1052c.this.f4035a);
                    aVar.f2540e = C1052c.this.f4036b.m4457l();
                    aVar.f2545j = C1087j.m4713a(C1052c.this.f4035a);
                    aVar.f2544i = listM4380a;
                    C0831mo c0831moM3509a = C0852ni.m3509a(aVar);
                    if (c0831moM3509a == null) {
                        return;
                    }
                    synchronized (C1052c.this.f4040f) {
                        C1052c.this.f4040f.add(c0831moM3509a);
                        if (C1052c.this.f4040f.size() >= 5) {
                            C1052c.this.m4267e();
                        }
                    }
                    C1052c.this.m4266d();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "cl", "coll");
            }
        }

        /* JADX INFO: renamed from: b */
        private void m4271b() {
            C1081d.m4625a();
            if (C1087j.m4757m(C1052c.this.f4035a)) {
                C1081d.m4625a();
                return;
            }
            C0781ks c0781ksM2998a = null;
            try {
                long unused = C1052c.f4034k = System.currentTimeMillis();
                if (C1052c.this.f4039e.f2204f.m3305d()) {
                    c0781ksM2998a = C0781ks.m2998a(new File(C1052c.this.f4039e.f2199a), C1052c.this.f4039e.f2200b);
                    ArrayList arrayList = new ArrayList();
                    byte[] bArrM4259f = C1052c.m4259f();
                    if (bArrM4259f != null) {
                        List listM4254b = C1052c.m4254b(c0781ksM2998a, C1052c.this.f4039e, arrayList, bArrM4259f);
                        if (listM4254b != null && listM4254b.size() != 0) {
                            C1052c.this.f4039e.f2204f.mo3226a_(true);
                            if (C0852ni.m3511a(C0729iu.m2669b(C0852ni.m3513a(C1068a.m4466a(bArrM4259f), C0721im.m2570b(bArrM4259f, C0852ni.m3512a(), C0729iu.m2671c()), listM4254b)))) {
                                C1052c.m4255b(c0781ksM2998a, arrayList);
                            }
                        }
                        try {
                            c0781ksM2998a.close();
                            return;
                        } catch (Throwable unused2) {
                            return;
                        }
                    }
                    try {
                        c0781ksM2998a.close();
                        return;
                    } catch (Throwable unused3) {
                        return;
                    }
                }
                if (c0781ksM2998a != null) {
                    try {
                        c0781ksM2998a.close();
                    } catch (Throwable unused4) {
                    }
                }
            } catch (Throwable th) {
                try {
                    C0759jx.m2895c(th, "leg", "uts");
                    if (c0781ksM2998a != null) {
                        try {
                            c0781ksM2998a.close();
                        } catch (Throwable unused5) {
                        }
                    }
                } catch (Throwable th2) {
                    if (c0781ksM2998a != null) {
                        try {
                            c0781ksM2998a.close();
                        } catch (Throwable unused6) {
                        }
                    }
                    throw th2;
                }
            }
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            int i = this.f4048b;
            if (i == 1) {
                m4270a();
            } else if (i == 2) {
                m4271b();
            } else if (i == 3) {
                C1052c.this.m4260g();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4262a(Location location) {
        try {
            Handler handler = this.f4041g;
            if (handler != null) {
                handler.post(new b(this, location));
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "cl", "olcc");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public void m4260g() {
        try {
            C1081d.m4625a();
            if (C1087j.m4757m(this.f4035a)) {
                C1081d.m4625a();
                return;
            }
            ArrayList<C0831mo> arrayList = this.f4040f;
            if (arrayList != null && arrayList.size() != 0) {
                ArrayList<C0831mo> arrayList2 = new ArrayList();
                synchronized (this.f4040f) {
                    arrayList2.addAll(this.f4040f);
                    this.f4040f.clear();
                }
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArrM4252a = m4252a(256);
                if (bArrM4252a == null) {
                    return;
                }
                byteArrayOutputStream.write(m4258c(bArrM4252a.length));
                byteArrayOutputStream.write(bArrM4252a);
                for (C0831mo c0831mo : arrayList2) {
                    byte[] bArrM3376b = c0831mo.m3376b();
                    if (bArrM3376b.length >= 10 && bArrM3376b.length <= 65535) {
                        byte[] bArrM2570b = C0721im.m2570b(bArrM4252a, bArrM3376b, C0729iu.m2671c());
                        byteArrayOutputStream.write(m4258c(bArrM2570b.length));
                        byteArrayOutputStream.write(bArrM2570b);
                        byteArrayOutputStream.write(m4256b(c0831mo.m3375a()));
                    }
                }
                C0797lh.m3186a(Long.toString(System.currentTimeMillis()), byteArrayOutputStream.toByteArray(), this.f4039e);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "clm", "wtD");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static void m4255b(C0781ks c0781ks, List<String> list) {
        if (c0781ks != null) {
            try {
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    c0781ks.m3028c(it.next());
                }
                c0781ks.close();
            } catch (Throwable th) {
                C0759jx.m2895c(th, "aps", "dlo");
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m4266d() {
        try {
            if (C1087j.m4757m(this.f4035a)) {
                C1081d.m4625a();
            } else {
                if (System.currentTimeMillis() - f4034k < 60000) {
                    return;
                }
                C0820md.m3332a().m3341a(new b(2));
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m4267e() {
        try {
            C0820md.m3332a().m3341a(new b(3));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x00e5, code lost:
    
        if (r7 == null) goto L69;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00e7, code lost:
    
        r7.close();
     */
    /* JADX WARN: Removed duplicated region for block: B:104:0x0107 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:114:0x003b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:118:0x00de A[EXC_TOP_SPLITTER, PHI: r5 r9 r16
      0x00de: PHI (r5v3 int) = (r5v4 int), (r5v6 int) binds: [B:79:0x010c, B:61:0x00dc] A[DONT_GENERATE, DONT_INLINE]
      0x00de: PHI (r9v1 com.amap.api.col.3sl.ks$b) = (r9v2 com.amap.api.col.3sl.ks$b), (r9v3 com.amap.api.col.3sl.ks$b) binds: [B:79:0x010c, B:61:0x00dc] A[DONT_GENERATE, DONT_INLINE]
      0x00de: PHI (r16v3 java.lang.String[]) = (r16v4 java.lang.String[]), (r16v7 java.lang.String[]) binds: [B:79:0x010c, B:61:0x00dc] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:132:0x0119 A[SYNTHETIC] */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static List<C0831mo> m4254b(C0781ks c0781ks, C0796lg c0796lg, List<String> list, byte[] bArr) {
        String[] list2;
        String[] strArr;
        C0781ks.b bVarM3023a;
        String str;
        byte[] bArrM2567a;
        byte[] bArr2;
        ArrayList arrayList = new ArrayList();
        try {
            File fileM3026b = c0781ks.m3026b();
            if (fileM3026b == null || !fileM3026b.exists() || (list2 = fileM3026b.list()) == null) {
                return arrayList;
            }
            int length = list2.length;
            char c = 0;
            int i = 0;
            int i2 = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                String str2 = list2[i];
                if (str2.contains(".0")) {
                    InputStream inputStreamM3037a = null;
                    try {
                        str = str2.split("\\.")[c];
                    } catch (Throwable unused) {
                    }
                    try {
                        bVarM3023a = c0781ks.m3023a(str);
                    } catch (Throwable unused2) {
                        strArr = list2;
                        bVarM3023a = null;
                        if (inputStreamM3037a != null) {
                        }
                        if (bVarM3023a != null) {
                        }
                        i++;
                        list2 = strArr;
                        c = 0;
                    }
                    if (bVarM3023a != null) {
                        try {
                            inputStreamM3037a = bVarM3023a.m3037a();
                        } catch (Throwable unused3) {
                            strArr = list2;
                        }
                        if (inputStreamM3037a == null) {
                            if (inputStreamM3037a != null) {
                                try {
                                    inputStreamM3037a.close();
                                } catch (Throwable unused4) {
                                }
                            }
                            if (bVarM3023a != null) {
                            }
                        } else {
                            byte[] bArr3 = new byte[2];
                            inputStreamM3037a.read(bArr3);
                            int iM4726b = C1087j.m4726b(bArr3);
                            if (iM4726b == 0 || iM4726b > 65535) {
                                break;
                            }
                            byte[] bArr4 = new byte[iM4726b];
                            inputStreamM3037a.read(bArr4);
                            byte[] bArr5 = new byte[2];
                            int length2 = 0;
                            while (inputStreamM3037a.read(bArr5) >= 0) {
                                try {
                                    byte[] bArr6 = new byte[C1087j.m4726b(bArr5)];
                                    inputStreamM3037a.read(bArr6);
                                    bArrM2567a = C0721im.m2567a(bArr4, bArr6, C0729iu.m2671c());
                                    length2 += bArrM2567a.length;
                                    bArr2 = new byte[4];
                                    inputStreamM3037a.read(bArr2);
                                    strArr = list2;
                                } catch (Throwable unused5) {
                                    strArr = list2;
                                }
                                try {
                                    arrayList.add(new C0831mo(m4247a(bArr2), C0721im.m2570b(bArr, C0729iu.m2669b(bArrM2567a), C0729iu.m2671c())));
                                    list2 = strArr;
                                } catch (Throwable unused6) {
                                    if (inputStreamM3037a != null) {
                                        try {
                                            inputStreamM3037a.close();
                                        } catch (Throwable unused7) {
                                        }
                                    }
                                    if (bVarM3023a != null) {
                                    }
                                    i++;
                                    list2 = strArr;
                                    c = 0;
                                }
                            }
                            strArr = list2;
                            i2 += length2;
                            try {
                                list.add(str);
                            } catch (Throwable unused8) {
                            }
                            try {
                            } catch (Throwable unused9) {
                                if (inputStreamM3037a != null) {
                                }
                                if (bVarM3023a != null) {
                                }
                            }
                            if (i2 > c0796lg.f2204f.mo2783a()) {
                                if (inputStreamM3037a != null) {
                                    try {
                                        inputStreamM3037a.close();
                                    } catch (Throwable unused10) {
                                    }
                                }
                                if (bVarM3023a != null) {
                                }
                            } else {
                                if (inputStreamM3037a != null) {
                                    try {
                                        inputStreamM3037a.close();
                                    } catch (Throwable unused11) {
                                    }
                                }
                                if (bVarM3023a != null) {
                                    try {
                                        bVarM3023a.close();
                                    } catch (Throwable unused12) {
                                    }
                                }
                            }
                        }
                    } else if (bVarM3023a != null) {
                        try {
                            bVarM3023a.close();
                        } catch (Throwable unused13) {
                        }
                    }
                    i++;
                    list2 = strArr;
                    c = 0;
                }
                strArr = list2;
                i++;
                list2 = strArr;
                c = 0;
            }
            try {
                bVarM3023a.close();
            } catch (Throwable unused14) {
            }
            return arrayList;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "aps", "upc");
        }
        return arrayList;
        if (bVarM3023a != null) {
            bVarM3023a.close();
        }
        return arrayList;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0868ny
    /* JADX INFO: renamed from: a */
    public final C0867nx mo3595a(C0866nw c0866nw) {
        try {
            C1073b c1073b = new C1073b();
            c1073b.m4527a(c0866nw.f2643b);
            c1073b.m4526a(c0866nw.f2642a);
            c1073b.m4528a(c0866nw.f2645d);
            C0784kv.m3055a();
            C0793ld c0793ldM3057a = C0784kv.m3057a(c1073b);
            C0867nx c0867nx = new C0867nx();
            c0867nx.f2649c = c0793ldM3057a.f2185a;
            c0867nx.f2648b = c0793ldM3057a.f2186b;
            c0867nx.f2647a = 200;
            return c0867nx;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m4252a(int i) {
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

    /* JADX INFO: renamed from: a */
    private static int m4247a(byte[] bArr) {
        return ((bArr[0] & 255) << 24) | (bArr[3] & 255) | ((bArr[2] & 255) << 8) | ((bArr[1] & 255) << 16);
    }
}
