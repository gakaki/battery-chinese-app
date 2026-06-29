package com.amap.api.col.p1093sl;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.Process;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.maps.offlinemap.OfflineMapStatus;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.C1050a;
import com.autonavi.aps.amapapi.C1051b;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.feature.p054ui.nativeui.C2286c;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.e */
/* JADX INFO: compiled from: ApsManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0600e {

    /* JADX INFO: renamed from: g */
    static boolean f722g = false;

    /* JADX INFO: renamed from: e */
    Context f728e;

    /* JADX INFO: renamed from: w */
    private List<Messenger> f745w;

    /* JADX INFO: renamed from: o */
    private boolean f737o = false;

    /* JADX INFO: renamed from: p */
    private boolean f738p = false;

    /* JADX INFO: renamed from: a */
    String f724a = null;

    /* JADX INFO: renamed from: b */
    b f725b = null;

    /* JADX INFO: renamed from: q */
    private long f739q = 0;

    /* JADX INFO: renamed from: r */
    private long f740r = 0;

    /* JADX INFO: renamed from: s */
    private C1056a f741s = null;

    /* JADX INFO: renamed from: c */
    AMapLocation f726c = null;

    /* JADX INFO: renamed from: t */
    private long f742t = 0;

    /* JADX INFO: renamed from: u */
    private int f743u = 0;

    /* JADX INFO: renamed from: d */
    a f727d = null;

    /* JADX INFO: renamed from: v */
    private C0735j f744v = null;

    /* JADX INFO: renamed from: f */
    C1051b f729f = null;

    /* JADX INFO: renamed from: h */
    HashMap<Messenger, Long> f730h = new HashMap<>();

    /* JADX INFO: renamed from: i */
    C1085h f731i = null;

    /* JADX INFO: renamed from: j */
    long f732j = 0;

    /* JADX INFO: renamed from: k */
    long f733k = 0;

    /* JADX INFO: renamed from: x */
    private long f746x = 0;

    /* JADX INFO: renamed from: y */
    private HashMap<String, Boolean> f747y = new HashMap<>();

    /* JADX INFO: renamed from: l */
    String f734l = null;

    /* JADX INFO: renamed from: z */
    private boolean f748z = true;

    /* JADX INFO: renamed from: A */
    private String f723A = "";

    /* JADX INFO: renamed from: m */
    AMapLocationClientOption f735m = null;

    /* JADX INFO: renamed from: n */
    AMapLocationClientOption f736n = new AMapLocationClientOption();

    /* JADX INFO: renamed from: e */
    public static void m1594e() {
        f722g = false;
    }

    /* JADX INFO: renamed from: b */
    public final Handler m1601b() {
        return this.f727d;
    }

    /* JADX INFO: renamed from: b */
    static /* synthetic */ C1056a m1587b(String str) {
        return m1573a(10, str);
    }

    public C0600e(Context context) {
        this.f728e = null;
        this.f728e = context;
    }

    /* JADX INFO: renamed from: a */
    public final void m1597a() {
        try {
            this.f731i = new C1085h();
            b bVar = new b("amapLocCoreThread");
            this.f725b = bVar;
            bVar.setPriority(5);
            this.f725b.start();
            this.f727d = new a(this.f725b.getLooper());
            this.f745w = new ArrayList();
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "onCreate");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1598a(Intent intent) {
        a aVar;
        if (!AbsoluteConst.TRUE.equals(intent.getStringExtra("as")) || (aVar = this.f727d) == null) {
            return;
        }
        aVar.sendEmptyMessageDelayed(9, 100L);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.e$b */
    /* JADX INFO: compiled from: ApsManager.java */
    class b extends HandlerThread {
        public b(String str) {
            super(str);
        }

        @Override // android.os.HandlerThread
        protected final void onLooperPrepared() {
            try {
                try {
                    C0600e.this.f744v = new C0735j(C0600e.this.f728e);
                } catch (Throwable th) {
                    C1079b.m4607a(th, "APSManager$ActionThread", "init 2");
                }
                try {
                    C1078a.m4571b(C0600e.this.f728e);
                    C1078a.m4562a(C0600e.this.f728e);
                } catch (Throwable th2) {
                    C1079b.m4607a(th2, "APSManager$ActionThread", "init 3");
                }
                C0600e.this.f729f = new C1051b(false);
                super.onLooperPrepared();
            } catch (Throwable th3) {
                C1079b.m4607a(th3, "APSManager$ActionThread", "onLooperPrepared");
            }
        }

        @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
        public final void run() {
            try {
                super.run();
            } catch (Throwable th) {
                C1079b.m4607a(th, "APSManager$ActionThread", "run");
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.e$a */
    /* JADX INFO: compiled from: ApsManager.java */
    public class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Messenger messenger;
            Throwable th;
            Bundle data;
            try {
                data = message.getData();
                try {
                    messenger = message.replyTo;
                    if (data != null) {
                        try {
                            if (!data.isEmpty()) {
                                if (!C0600e.this.m1600a(data.getString(C2286c.f6186a))) {
                                    if (message.what == 1) {
                                        C1085h.m4675a((String) null, 2102);
                                        C1056a c1056aM1587b = C0600e.m1587b("invalid handlder scode!!!#1002");
                                        C1050a c1050a = new C1050a();
                                        c1050a.m4201f("#1002");
                                        c1050a.m4199e("conitue");
                                        C0600e.this.m1578a(messenger, c1056aM1587b, c1056aM1587b.m4311k(), c1050a);
                                        return;
                                    }
                                    return;
                                }
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            try {
                                C1079b.m4607a(th, "ApsServiceCore", "ActionHandler handlerMessage");
                            } catch (Throwable th3) {
                                C1079b.m4607a(th3, "actionHandler", "handleMessage");
                                return;
                            }
                        }
                    }
                } catch (Throwable th4) {
                    messenger = null;
                    th = th4;
                }
            } catch (Throwable th5) {
                messenger = null;
                th = th5;
                data = null;
            }
            int i = message.what;
            if (i == 0) {
                C0600e.this.m1574a(data);
                C0600e.this.m1577a(messenger, data);
            } else if (i != 1) {
                switch (i) {
                    case 9:
                        C0600e.this.m1574a(data);
                        C0600e.this.m1596g();
                        break;
                    case 10:
                        C0600e.this.m1574a(data);
                        C0600e.this.m1599a(messenger, data, "FINE_LOC", 1);
                        break;
                    case 11:
                        C0600e.this.m1604d();
                        break;
                    case 12:
                        C0600e.this.m1575a(messenger);
                        break;
                    case 13:
                        Messenger messenger2 = message.replyTo;
                        if (messenger2 != null && C0600e.this.f745w != null && !C0600e.this.f745w.contains(messenger2)) {
                            C0600e.this.f745w.add(messenger2);
                            if (C0600e.this.f745w.size() == 1) {
                                C0600e.this.m1595f();
                            }
                        }
                        break;
                    case 14:
                        Messenger messenger3 = message.replyTo;
                        if (messenger3 != null && C0600e.this.f745w != null && C0600e.this.f745w.contains(messenger3)) {
                            C0600e.this.f745w.remove(messenger3);
                        }
                        if (C0600e.this.f745w != null && C0600e.this.f745w.size() == 0) {
                            C0600e.this.f729f.m4246h();
                        }
                        break;
                    case 15:
                        C0600e.this.m1574a(data);
                        C0600e.this.m1599a(messenger, data, "COARSE_LOC", 1);
                        break;
                    case 16:
                        if (data != null && !data.isEmpty()) {
                            C0600e.this.f747y.put(data.getString("objHash"), Boolean.TRUE);
                            C0600e.this.m1603c();
                        }
                        break;
                    case 17:
                        if (data != null && !data.isEmpty()) {
                            C0600e.this.f747y.put(data.getString("objHash"), Boolean.FALSE);
                            C0600e.this.m1603c();
                        }
                        break;
                    case 18:
                        C0600e.this.m1574a(data);
                        C0600e.this.m1599a(messenger, data, "FINE_LOC", 12);
                        break;
                }
            } else {
                C0600e.this.m1574a(data);
                C0600e.this.m1590b(messenger, data);
            }
            super.handleMessage(message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1575a(Messenger messenger) {
        this.f730h.remove(messenger);
    }

    /* JADX INFO: renamed from: a */
    private static C1056a m1573a(int i, String str) {
        try {
            C1056a c1056a = new C1056a("");
            c1056a.setErrorCode(i);
            c1056a.setLocationDetail(str);
            return c1056a;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "newInstanceAMapLoc");
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m1589b(Messenger messenger) {
        try {
            this.f729f.m4244f();
            if (C1078a.m4590l()) {
                Bundle bundle = new Bundle();
                bundle.putBoolean("installMockApp", true);
                m1576a(messenger, 9, bundle);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "initAuth");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1574a(Bundle bundle) {
        try {
            if (this.f737o) {
                C1051b c1051b = this.f729f;
                if (c1051b != null) {
                    c1051b.m4230a();
                    return;
                }
                return;
            }
            C1079b.m4604a(this.f728e);
            if (bundle != null) {
                this.f736n = C1079b.m4602a(bundle.getBundle("optBundle"));
            }
            this.f729f.m4231a(this.f728e);
            this.f729f.m4238b();
            m1585a(this.f736n);
            this.f729f.m4241c();
            this.f737o = true;
            this.f748z = true;
            this.f723A = "";
            List<Messenger> list = this.f745w;
            if (list == null || list.size() <= 0) {
                return;
            }
            m1595f();
        } catch (Throwable th) {
            this.f748z = false;
            th.printStackTrace();
            this.f723A = th.getMessage();
            C1079b.m4607a(th, "ApsServiceCore", "init");
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1585a(AMapLocationClientOption aMapLocationClientOption) {
        try {
            C1051b c1051b = this.f729f;
            if (c1051b != null) {
                c1051b.m4234a(aMapLocationClientOption);
            }
            if (aMapLocationClientOption != null) {
                f722g = aMapLocationClientOption.isKillProcess();
                if (this.f735m != null) {
                    if (aMapLocationClientOption.isOffset() != this.f735m.isOffset() || aMapLocationClientOption.isNeedAddress() != this.f735m.isNeedAddress() || aMapLocationClientOption.isLocationCacheEnable() != this.f735m.isLocationCacheEnable() || this.f735m.getGeoLanguage() != aMapLocationClientOption.getGeoLanguage()) {
                        this.f740r = 0L;
                    }
                    if (aMapLocationClientOption.isOffset() != this.f735m.isOffset() || this.f735m.getGeoLanguage() != aMapLocationClientOption.getGeoLanguage()) {
                        this.f726c = null;
                    }
                }
                this.f735m = aMapLocationClientOption;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "setExtra");
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m1603c() {
        HashMap<String, Boolean> map;
        if (this.f729f == null || (map = this.f747y) == null || map.isEmpty()) {
            return;
        }
        Iterator<Boolean> it = this.f747y.values().iterator();
        while (it.hasNext()) {
            if (it.next().booleanValue()) {
                this.f729f.m4236a(true);
                return;
            }
        }
        this.f729f.m4236a(false);
    }

    /* JADX INFO: renamed from: d */
    public final void m1604d() {
        try {
            HashMap<Messenger, Long> map = this.f730h;
            if (map != null) {
                map.clear();
                this.f730h = null;
            }
            try {
                List<Messenger> list = this.f745w;
                if (list != null) {
                    list.clear();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "apm", "des1");
            }
            C0735j c0735j = this.f744v;
            if (c0735j != null) {
                c0735j.m2736c();
                this.f744v = null;
            }
            this.f737o = false;
            this.f738p = false;
            this.f729f.m4243e();
            a aVar = this.f727d;
            if (aVar != null) {
                aVar.removeCallbacksAndMessages(null);
            }
            this.f727d = null;
            if (this.f725b != null) {
                try {
                    C1083f.m4649a(this.f725b, (Class<?>) HandlerThread.class, "quitSafely", new Object[0]);
                } catch (Throwable unused) {
                    this.f725b.quit();
                }
            }
            this.f725b = null;
            if (this.f731i != null && this.f732j != 0 && this.f733k != 0) {
                long jM4727b = C1087j.m4727b() - this.f732j;
                C1085h.m4665a(this.f728e, this.f731i.m4685c(this.f728e), this.f731i.m4686d(this.f728e), this.f733k, jM4727b);
                this.f731i.m4687e(this.f728e);
            }
            HashMap<String, Boolean> map2 = this.f747y;
            if (map2 != null) {
                map2.clear();
                this.f747y = null;
            }
            C1085h.m4664a(this.f728e);
            C0759jx.m2891b();
            if (f722g) {
                Process.killProcess(Process.myPid());
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "apm", "tdest");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public void m1595f() {
        if (C1087j.m4757m(this.f728e)) {
            C1081d.m4625a();
            return;
        }
        try {
            C1051b c1051b = this.f729f;
            if (c1051b == null || c1051b == null) {
                return;
            }
            c1051b.m4232a(this.f727d);
            this.f729f.m4245g();
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "startColl");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1576a(Messenger messenger, int i, Bundle bundle) {
        if (messenger != null) {
            try {
                Message messageObtain = Message.obtain();
                messageObtain.setData(bundle);
                messageObtain.what = i;
                messenger.send(messageObtain);
            } catch (Throwable th) {
                C1079b.m4607a(th, "ApsServiceCore", "sendMessage");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1577a(Messenger messenger, Bundle bundle) {
        if (bundle != null) {
            try {
                if (bundle.isEmpty() || this.f738p) {
                    return;
                }
                this.f738p = true;
                m1589b(messenger);
            } catch (Throwable th) {
                C1079b.m4607a(th, "ApsServiceCore", "doInitAuth");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1578a(Messenger messenger, AMapLocation aMapLocation, String str, C1050a c1050a) {
        Bundle bundle = new Bundle();
        bundle.setClassLoader(AMapLocation.class.getClassLoader());
        bundle.putParcelable("loc", aMapLocation);
        bundle.putString("nb", str);
        bundle.putParcelable("statics", c1050a);
        this.f730h.put(messenger, Long.valueOf(C1087j.m4727b()));
        m1576a(messenger, 1, bundle);
    }

    /* JADX INFO: renamed from: b */
    private static AMapLocationClientOption m1586b(Bundle bundle) {
        AMapLocationClientOption aMapLocationClientOptionM4602a = null;
        try {
            aMapLocationClientOptionM4602a = C1079b.m4602a(bundle.getBundle("optBundle"));
            try {
                String string = bundle.getString("d");
                if (!TextUtils.isEmpty(string)) {
                    C0720il.m2511a(string);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "APSManager", "doLocation setUmidToken");
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "APSManager", "parseBundle");
        }
        return aMapLocationClientOptionM4602a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m1590b(Messenger messenger, Bundle bundle) {
        String str;
        C0735j c0735j;
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                C1050a c1050a = new C1050a();
                c1050a.m4199e("conitue");
                AMapLocationClientOption aMapLocationClientOptionM1586b = m1586b(bundle);
                m1585a(aMapLocationClientOptionM1586b);
                if (this.f730h.containsKey(messenger) && !aMapLocationClientOptionM1586b.isOnceLocation()) {
                    if (C1087j.m4727b() - this.f730h.get(messenger).longValue() < 800) {
                        return;
                    }
                }
                AMapLocation aMapLocationM2732a = null;
                if (!this.f748z) {
                    this.f741s = m1573a(9, "init error : " + this.f723A + "#0901");
                    c1050a.m4201f("#0901");
                    C1056a c1056a = this.f741s;
                    m1578a(messenger, c1056a, c1056a.m4311k(), c1050a);
                    C1085h.m4675a((String) null, 2091);
                    return;
                }
                long jM4727b = C1087j.m4727b();
                if (C1087j.m4717a(this.f741s) && jM4727b - this.f740r < 600) {
                    C1056a c1056a2 = this.f741s;
                    m1578a(messenger, c1056a2, c1056a2.m4311k(), c1050a);
                    this.f729f.m4235a(this.f741s, 3);
                    return;
                }
                c1050a.m4193c(C1087j.m4727b());
                try {
                    C1056a c1056aM4227a = this.f729f.m4227a(c1050a);
                    this.f741s = c1056aM4227a;
                    if (c1056aM4227a.getLocationType() == 6 || this.f741s.getLocationType() == 5) {
                        this.f729f.m4235a(this.f741s, 2);
                    } else if (this.f741s.getLocationType() == 2) {
                        this.f729f.m4235a(this.f741s, 3);
                    } else if (this.f741s.getLocationType() == 4) {
                        this.f729f.m4235a(this.f741s, 4);
                    }
                    this.f741s = this.f729f.m4228a(this.f741s);
                } catch (Throwable th) {
                    C1085h.m4675a((String) null, 2081);
                    c1050a.m4201f("#0801");
                    this.f741s = m1573a(8, "loc error : " + th.getMessage() + "#0801");
                    C1079b.m4607a(th, "ApsServiceCore", "run part2");
                }
                if (C1087j.m4717a(this.f741s)) {
                    this.f740r = C1087j.m4727b();
                }
                if (this.f741s == null) {
                    this.f741s = m1573a(8, "loc is null#0801");
                    c1050a.m4201f("#0801");
                }
                C1056a c1056a3 = this.f741s;
                if (c1056a3 != null) {
                    String strM4311k = c1056a3.m4311k();
                    aMapLocationM2732a = this.f741s.m7776clone();
                    str = strM4311k;
                } else {
                    str = null;
                }
                try {
                    if (aMapLocationClientOptionM1586b.isLocationCacheEnable() && (c0735j = this.f744v) != null) {
                        aMapLocationM2732a = c0735j.m2732a(aMapLocationM2732a, str, aMapLocationClientOptionM1586b.getLastLocationLifeCycle());
                    }
                } catch (Throwable th2) {
                    C1079b.m4607a(th2, "ApsServiceCore", "fixLastLocation");
                }
                m1578a(messenger, aMapLocationM2732a, str, c1050a);
            } catch (Throwable th3) {
                C1079b.m4607a(th3, "ApsServiceCore", "doLocation");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public void m1596g() {
        try {
            C1078a.m4574c(this.f728e);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ApsServiceCore", "doCallOtherSer");
        }
    }

    /* JADX INFO: renamed from: a */
    final void m1599a(Messenger messenger, Bundle bundle, String str, int i) {
        AMapLocationClientOption aMapLocationClientOptionM1586b;
        float fM4704a;
        AMapLocation aMapLocation;
        if (bundle != null) {
            try {
                if (bundle.isEmpty()) {
                    return;
                }
                double d = bundle.getDouble("lat");
                double d2 = bundle.getDouble("lon");
                float f = bundle.getFloat(Constant.Name.RADIUS);
                long j = bundle.getLong(Constants.Value.TIME);
                if ("FINE_LOC".equals(str)) {
                    if (i == 1) {
                        aMapLocation = new AMapLocation(GeocodeSearch.GPS);
                        aMapLocation.setLocationType(1);
                    } else if (i == 12) {
                        AMapLocation aMapLocation2 = new AMapLocation("network");
                        aMapLocation2.setLocationType(12);
                        aMapLocation = aMapLocation2;
                    } else {
                        aMapLocation = null;
                    }
                    aMapLocation.setLatitude(d);
                    aMapLocation.setLongitude(d2);
                    aMapLocation.setAccuracy(f);
                    aMapLocation.setTime(j);
                    this.f729f.m4233a(aMapLocation);
                }
                if (C1078a.m4585h() && (aMapLocationClientOptionM1586b = m1586b(bundle)) != null && aMapLocationClientOptionM1586b.isNeedAddress()) {
                    m1585a(aMapLocationClientOptionM1586b);
                    AMapLocation aMapLocation3 = this.f726c;
                    if (aMapLocation3 != null) {
                        fM4704a = C1087j.m4704a(new double[]{d, d2, aMapLocation3.getLatitude(), this.f726c.getLongitude()});
                        if (fM4704a < C1078a.m4586i() * 3) {
                            m1579a(messenger, str, i);
                        }
                    } else {
                        fM4704a = -1.0f;
                    }
                    if (fM4704a == -1.0f || (fM4704a > C1078a.m4586i() && C1087j.m4727b() - this.f746x > C1078a.m4588j() * 1000)) {
                        m1574a(bundle);
                        this.f726c = this.f729f.m4226a(d, d2);
                        this.f746x = C1087j.m4727b();
                        AMapLocation aMapLocation4 = this.f726c;
                        if (aMapLocation4 == null || TextUtils.isEmpty(aMapLocation4.getAdCode())) {
                            return;
                        }
                        m1579a(messenger, str, i);
                    }
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ApsServiceCore", "doLocationGeo");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1579a(Messenger messenger, String str, int i) {
        Bundle bundle = new Bundle();
        bundle.setClassLoader(AMapLocation.class.getClassLoader());
        bundle.putInt("I_MAX_GEO_DIS", C1078a.m4586i() * 3);
        bundle.putInt("I_MIN_GEO_DIS", C1078a.m4586i());
        bundle.putParcelable("loc", this.f726c);
        if ("COARSE_LOC".equals(str)) {
            m1576a(messenger, OfflineMapStatus.EXCEPTION_SDCARD, bundle);
        } else if (i == 1) {
            m1576a(messenger, 6, bundle);
        } else if (i == 12) {
            m1576a(messenger, 18, bundle);
        }
    }

    /* JADX INFO: renamed from: a */
    public final boolean m1600a(String str) {
        if (TextUtils.isEmpty(this.f734l)) {
            this.f734l = C1079b.m4614b(this.f728e);
        }
        return !TextUtils.isEmpty(str) && str.equals(this.f734l);
    }

    /* JADX INFO: renamed from: b */
    public final void m1602b(Intent intent) {
        String stringExtra = intent.getStringExtra("a");
        if (!TextUtils.isEmpty(stringExtra)) {
            C0717ii.m2429a(this.f728e, stringExtra);
        }
        String stringExtra2 = intent.getStringExtra("b");
        this.f724a = stringExtra2;
        C0716ih.m2407a(stringExtra2);
        String stringExtra3 = intent.getStringExtra("d");
        if (TextUtils.isEmpty(stringExtra3)) {
            return;
        }
        C0720il.m2511a(stringExtra3);
    }
}
