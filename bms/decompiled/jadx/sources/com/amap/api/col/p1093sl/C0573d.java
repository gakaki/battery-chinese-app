package com.amap.api.col.p1093sl;

import android.app.Application;
import android.app.Notification;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import android.webkit.WebView;
import androidx.core.view.PointerIconCompat;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.location.AMapLocationQualityReport;
import com.amap.api.location.APSService;
import com.amap.api.location.UmidtokenInfo;
import com.amap.api.maps.offlinemap.OfflineMapStatus;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.C1050a;
import com.autonavi.aps.amapapi.C1051b;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1081d;
import com.autonavi.aps.amapapi.utils.C1083f;
import com.autonavi.aps.amapapi.utils.C1084g;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.feature.p054ui.nativeui.C2286c;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: renamed from: com.amap.api.col.3sl.d */
/* JADX INFO: compiled from: AmapLocationManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0573d {

    /* JADX INFO: renamed from: J */
    private static boolean f587J = true;

    /* JADX INFO: renamed from: L */
    private static boolean f588L = false;

    /* JADX INFO: renamed from: N */
    private static AtomicBoolean f589N = new AtomicBoolean(false);

    /* JADX INFO: renamed from: g */
    public static volatile boolean f590g = false;

    /* JADX INFO: renamed from: E */
    private Context f595E;

    /* JADX INFO: renamed from: G */
    private C0654g f597G;

    /* JADX INFO: renamed from: a */
    C1056a f606a;

    /* JADX INFO: renamed from: c */
    public c f608c;

    /* JADX INFO: renamed from: l */
    C0735j f616l;

    /* JADX INFO: renamed from: o */
    Intent f619o;

    /* JADX INFO: renamed from: b */
    AMapLocationClientOption f607b = new AMapLocationClientOption();

    /* JADX INFO: renamed from: d */
    C0681h f609d = null;

    /* JADX INFO: renamed from: F */
    private C0762k f596F = null;

    /* JADX INFO: renamed from: H */
    private boolean f598H = false;

    /* JADX INFO: renamed from: I */
    private volatile boolean f599I = false;

    /* JADX INFO: renamed from: e */
    ArrayList<AMapLocationListener> f610e = new ArrayList<>();

    /* JADX INFO: renamed from: f */
    boolean f611f = false;

    /* JADX INFO: renamed from: h */
    public boolean f612h = true;

    /* JADX INFO: renamed from: i */
    public boolean f613i = true;

    /* JADX INFO: renamed from: j */
    public boolean f614j = true;

    /* JADX INFO: renamed from: k */
    public boolean f615k = true;

    /* JADX INFO: renamed from: m */
    Messenger f617m = null;

    /* JADX INFO: renamed from: n */
    Messenger f618n = null;

    /* JADX INFO: renamed from: p */
    int f620p = 0;

    /* JADX INFO: renamed from: K */
    private boolean f600K = true;

    /* JADX INFO: renamed from: q */
    b f621q = null;

    /* JADX INFO: renamed from: r */
    boolean f622r = false;

    /* JADX INFO: renamed from: s */
    AMapLocationClientOption.AMapLocationMode f623s = AMapLocationClientOption.AMapLocationMode.Hight_Accuracy;

    /* JADX INFO: renamed from: t */
    Object f624t = new Object();

    /* JADX INFO: renamed from: u */
    C1085h f625u = null;

    /* JADX INFO: renamed from: v */
    boolean f626v = false;

    /* JADX INFO: renamed from: w */
    C0600e f627w = null;

    /* JADX INFO: renamed from: M */
    private boolean f601M = false;

    /* JADX INFO: renamed from: O */
    private AMapLocationClientOption f602O = new AMapLocationClientOption();

    /* JADX INFO: renamed from: P */
    private C0708i f603P = null;

    /* JADX INFO: renamed from: x */
    String f628x = null;

    /* JADX INFO: renamed from: Q */
    private ServiceConnection f604Q = new ServiceConnection() { // from class: com.amap.api.col.3sl.d.2
        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
            C0573d.this.f617m = null;
            C0573d.this.f598H = false;
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                C0573d.this.f617m = new Messenger(iBinder);
                C0573d.this.f598H = true;
                C0573d.this.f626v = true;
            } catch (Throwable th) {
                C1079b.m4607a(th, "ALManager", "onServiceConnected");
            }
        }
    };

    /* JADX INFO: renamed from: y */
    AMapLocationQualityReport f629y = null;

    /* JADX INFO: renamed from: z */
    boolean f630z = false;

    /* JADX INFO: renamed from: A */
    boolean f591A = false;

    /* JADX INFO: renamed from: R */
    private volatile boolean f605R = false;

    /* JADX INFO: renamed from: B */
    a f592B = null;

    /* JADX INFO: renamed from: C */
    String f593C = null;

    /* JADX INFO: renamed from: D */
    boolean f594D = false;

    /* JADX INFO: renamed from: a */
    public final boolean m1379a() {
        return this.f598H;
    }

    public C0573d(Context context, Intent intent, Looper looper) {
        this.f619o = null;
        this.f595E = context;
        this.f619o = intent;
        m1332b(looper);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1309a(int i, Object obj, long j) {
        synchronized (this.f624t) {
            if (this.f592B != null) {
                Message messageObtain = Message.obtain();
                messageObtain.what = i;
                if (obj instanceof Bundle) {
                    messageObtain.setData((Bundle) obj);
                } else {
                    messageObtain.obj = obj;
                }
                this.f592B.sendMessageDelayed(messageObtain, j);
            }
        }
    }

    /* JADX INFO: renamed from: h */
    private void m1358h() {
        synchronized (this.f624t) {
            a aVar = this.f592B;
            if (aVar != null) {
                aVar.removeCallbacksAndMessages(null);
            }
            this.f592B = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1307a(int i) {
        synchronized (this.f624t) {
            a aVar = this.f592B;
            if (aVar != null) {
                aVar.removeMessages(i);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private a m1304a(Looper looper) {
        a aVar;
        synchronized (this.f624t) {
            aVar = new a(looper);
            this.f592B = aVar;
        }
        return aVar;
    }

    /* JADX INFO: renamed from: a */
    public final void m1376a(AMapLocationClientOption aMapLocationClientOption) {
        try {
            this.f602O = aMapLocationClientOption.m7777clone();
            m1309a(PointerIconCompat.TYPE_ZOOM_IN, aMapLocationClientOption.m7777clone(), 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "setLocationOption");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1377a(AMapLocationListener aMapLocationListener) {
        try {
            m1309a(1002, aMapLocationListener, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "setLocationListener");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1381b(AMapLocationListener aMapLocationListener) {
        try {
            m1309a(1005, aMapLocationListener, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "unRegisterLocationListener");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1380b() {
        c cVar;
        try {
            if (this.f602O.getCacheCallBack() && (cVar = this.f608c) != null) {
                cVar.sendEmptyMessageDelayed(13, this.f602O.getCacheCallBackTime());
            }
        } catch (Throwable unused) {
        }
        try {
            m1309a(1003, (Object) null, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "startLocation");
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m1382c() {
        try {
            m1309a(1004, (Object) null, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "stopLocation");
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m1383d() {
        try {
            C0708i c0708i = this.f603P;
            if (c0708i != null) {
                c0708i.m2353b();
                this.f603P = null;
            }
            m1309a(1011, (Object) null, 0L);
            this.f622r = true;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "onDestroy");
        }
    }

    /* JADX INFO: renamed from: e */
    public final AMapLocation m1384e() {
        AMapLocation aMapLocationM2735b = null;
        try {
            C0735j c0735j = this.f616l;
            if (c0735j != null && (aMapLocationM2735b = c0735j.m2735b()) != null) {
                aMapLocationM2735b.setTrustedLevel(3);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "getLastKnownLocation");
        }
        return aMapLocationM2735b;
    }

    /* JADX INFO: renamed from: a */
    public final void m1375a(WebView webView) {
        if (this.f603P == null) {
            this.f603P = new C0708i(this.f595E, webView);
        }
        this.f603P.m2352a();
    }

    /* JADX INFO: renamed from: f */
    public final void m1385f() {
        try {
            C0708i c0708i = this.f603P;
            if (c0708i != null) {
                c0708i.m2353b();
                this.f603P = null;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "stopAssistantLocation");
        }
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x0029 -> B:31:0x002e). Please report as a decompilation issue!!! */
    /* JADX INFO: renamed from: b */
    private void m1332b(Looper looper) {
        try {
            if (looper == null) {
                if (Looper.myLooper() == null) {
                    this.f608c = new c(this.f595E.getMainLooper());
                } else {
                    this.f608c = new c();
                }
            } else {
                this.f608c = new c(looper);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "init 1");
        }
        try {
            try {
                this.f616l = new C0735j(this.f595E);
            } catch (Throwable th2) {
                C1079b.m4607a(th2, "ALManager", "init 2");
            }
            b bVar = new b("amapLocManagerThread", this);
            this.f621q = bVar;
            bVar.setPriority(5);
            this.f621q.start();
            this.f592B = m1304a(this.f621q.getLooper());
        } catch (Throwable th3) {
            C1079b.m4607a(th3, "ALManager", "init 5");
        }
        try {
            this.f609d = new C0681h(this.f595E, this.f608c);
            this.f596F = new C0762k(this.f595E, this.f608c);
            this.f597G = new C0654g(this.f595E, this.f608c);
        } catch (Throwable th4) {
            C1079b.m4607a(th4, "ALManager", "init 3");
        }
        if (this.f625u == null) {
            this.f625u = new C1085h();
        }
        m1310a(this.f595E);
    }

    /* JADX INFO: renamed from: a */
    private static void m1310a(final Context context) {
        if (f589N.compareAndSet(false, true)) {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.d.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    C0720il.m2536l();
                    C0720il.m2507a(context);
                    C0720il.m2524f(context);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1308a(int i, Bundle bundle) {
        if (bundle == null) {
            try {
                bundle = new Bundle();
            } catch (Throwable th) {
                boolean z = (th instanceof IllegalStateException) && th.getMessage().contains("sending message to a Handler on a dead thread");
                if ((th instanceof RemoteException) || z) {
                    this.f617m = null;
                    this.f598H = false;
                }
                C1079b.m4607a(th, "ALManager", "sendLocMessage");
                return;
            }
        }
        if (TextUtils.isEmpty(this.f628x)) {
            this.f628x = C1079b.m4614b(this.f595E);
        }
        bundle.putString(C2286c.f6186a, this.f628x);
        Message messageObtain = Message.obtain();
        messageObtain.what = i;
        messageObtain.setData(bundle);
        messageObtain.replyTo = this.f618n;
        Messenger messenger = this.f617m;
        if (messenger != null) {
            messenger.send(messageObtain);
        }
    }

    /* JADX INFO: renamed from: i */
    private boolean m1361i() {
        boolean z = false;
        int i = 0;
        while (this.f617m == null) {
            try {
                Thread.sleep(100L);
                i++;
                if (i >= 50) {
                    break;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ALManager", "checkAPSManager");
            }
        }
        if (this.f617m == null) {
            Message messageObtain = Message.obtain();
            Bundle bundle = new Bundle();
            AMapLocation aMapLocation = new AMapLocation("");
            aMapLocation.setErrorCode(10);
            if (!C1087j.m4755k(this.f595E.getApplicationContext())) {
                aMapLocation.setLocationDetail("请检查配置文件是否配置服务，并且manifest中service标签是否配置在application标签内#1003");
            } else {
                aMapLocation.setLocationDetail("启动ApsServcie失败#1001");
            }
            bundle.putParcelable("loc", aMapLocation);
            messageObtain.setData(bundle);
            messageObtain.what = 1;
            this.f608c.sendMessage(messageObtain);
        } else {
            z = true;
        }
        if (!z) {
            if (!C1087j.m4755k(this.f595E.getApplicationContext())) {
                C1085h.m4675a((String) null, 2103);
            } else {
                C1085h.m4675a((String) null, AMapException.CODE_AMAP_NEARBY_KEY_NOT_BIND);
            }
        }
        return z;
    }

    /* JADX INFO: renamed from: a */
    private void m1311a(Intent intent) {
        try {
            this.f595E.bindService(intent, this.f604Q, 1);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "startServiceImpl");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.d$c */
    /* JADX INFO: compiled from: AmapLocationManager.java */
    public class c extends Handler {
        public c(Looper looper) {
            super(looper);
        }

        public c() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                super.handleMessage(message);
                if (C0573d.this.f622r) {
                    return;
                }
                int i = message.what;
                if (i == 1) {
                    Message messageObtainMessage = C0573d.this.f592B.obtainMessage();
                    messageObtainMessage.what = 11;
                    messageObtainMessage.setData(message.getData());
                    C0573d.this.f592B.sendMessage(messageObtainMessage);
                    return;
                }
                if (i != 2) {
                    if (i != 17) {
                        if (i != 18) {
                            switch (i) {
                                case 5:
                                    Bundle data = message.getData();
                                    data.putBundle("optBundle", C1079b.m4600a(C0573d.this.f607b));
                                    C0573d.this.m1308a(10, data);
                                    break;
                                case 6:
                                    Bundle data2 = message.getData();
                                    if (C0573d.this.f609d != null) {
                                        C0573d.this.f609d.m2223a(data2);
                                    }
                                    break;
                                case 7:
                                    C0573d.this.f600K = message.getData().getBoolean("ngpsAble");
                                    break;
                                case 8:
                                    C1085h.m4675a((String) null, 2141);
                                    break;
                                case 9:
                                    boolean unused = C0573d.f588L = message.getData().getBoolean("installMockApp");
                                    break;
                                case 10:
                                    C0573d.this.m1323a((AMapLocation) message.obj);
                                    break;
                                default:
                                    switch (i) {
                                        case 13:
                                            if (C0573d.this.f606a != null) {
                                                C0573d c0573d = C0573d.this;
                                                c0573d.m1323a(c0573d.f606a);
                                            } else {
                                                AMapLocation aMapLocation = new AMapLocation("LBS");
                                                aMapLocation.setErrorCode(33);
                                                C0573d.this.m1323a(aMapLocation);
                                            }
                                            break;
                                        case 14:
                                            Bundle data3 = message.getData();
                                            data3.putBundle("optBundle", C1079b.m4600a(C0573d.this.f607b));
                                            C0573d.this.m1308a(18, data3);
                                            break;
                                        case 15:
                                            break;
                                        default:
                                            switch (i) {
                                                case 100:
                                                    C1085h.m4675a((String) null, 2155);
                                                    break;
                                                case 102:
                                                    Bundle data4 = message.getData();
                                                    data4.putBundle("optBundle", C1079b.m4600a(C0573d.this.f607b));
                                                    C0573d.this.m1308a(15, data4);
                                                    break;
                                                case OfflineMapStatus.EXCEPTION_SDCARD /* 103 */:
                                                    Bundle data5 = message.getData();
                                                    if (C0573d.this.f597G != null) {
                                                        C0573d.this.f597G.m2064a(data5);
                                                    }
                                                    break;
                                            }
                                            Message messageObtain = Message.obtain();
                                            messageObtain.what = 1028;
                                            messageObtain.obj = message.obj;
                                            C0573d.this.f592B.sendMessage(messageObtain);
                                            if (C0573d.this.f602O != null && C0573d.this.f602O.getCacheCallBack() && C0573d.this.f608c != null) {
                                                C0573d.this.f608c.removeMessages(13);
                                                break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            return;
                        }
                        Bundle data6 = message.getData();
                        if (C0573d.this.f596F != null) {
                            C0573d.this.f596F.m2940a(data6);
                            return;
                        }
                        return;
                    }
                    C1085h.m4675a((String) null, 2131);
                    Message messageObtain2 = Message.obtain();
                    messageObtain2.what = 16;
                    messageObtain2.obj = message.obj;
                    C0573d.this.f592B.sendMessage(messageObtain2);
                    return;
                }
                Message messageObtain3 = Message.obtain();
                messageObtain3.what = 12;
                messageObtain3.obj = message.obj;
                C0573d.this.f592B.sendMessage(messageObtain3);
                if (C0573d.this.f602O == null || !C0573d.this.f602O.getCacheCallBack() || C0573d.this.f608c == null) {
                    return;
                }
                C0573d.this.f608c.removeMessages(13);
            } catch (Throwable th) {
                C1079b.m4607a(th, "AmapLocationManager$MainHandler", 0 == 0 ? "handleMessage" : null);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1323a(AMapLocation aMapLocation) {
        try {
            if (aMapLocation.getErrorCode() != 0) {
                aMapLocation.setLocationType(0);
            }
            if (aMapLocation.getErrorCode() == 0) {
                double latitude = aMapLocation.getLatitude();
                double longitude = aMapLocation.getLongitude();
                if ((latitude == 0.0d && longitude == 0.0d) || latitude < -90.0d || latitude > 90.0d || longitude < -180.0d || longitude > 180.0d) {
                    C1085h.m4676a("errorLatLng", aMapLocation.toStr());
                    aMapLocation.setLocationType(0);
                    aMapLocation.setErrorCode(8);
                    aMapLocation.setLocationDetail("LatLng is error#0802");
                }
            }
            if (GeocodeSearch.GPS.equalsIgnoreCase(aMapLocation.getProvider()) || !this.f609d.m2226b() || "network".equalsIgnoreCase(aMapLocation.getProvider()) || !this.f596F.m2943c()) {
                aMapLocation.setAltitude(C1087j.m4734c(aMapLocation.getAltitude()));
                aMapLocation.setBearing(C1087j.m4701a(aMapLocation.getBearing()));
                aMapLocation.setSpeed(C1087j.m4701a(aMapLocation.getSpeed()));
                m1343c(aMapLocation);
                m1337b(aMapLocation);
                aMapLocation.getProvider();
                aMapLocation.getLongitude();
                aMapLocation.getLatitude();
                C1081d.m4628c();
                Iterator<AMapLocationListener> it = this.f610e.iterator();
                while (it.hasNext()) {
                    try {
                        it.next().onLocationChanged(aMapLocation);
                    } catch (Throwable unused) {
                    }
                }
            }
        } catch (Throwable unused2) {
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m1337b(AMapLocation aMapLocation) {
        if (aMapLocation == null) {
            return;
        }
        try {
            if (2 == aMapLocation.getLocationType() || 4 == aMapLocation.getLocationType()) {
                long time = aMapLocation.getTime();
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (jCurrentTimeMillis > time) {
                    aMapLocation.setTime(jCurrentTimeMillis);
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    private void m1343c(AMapLocation aMapLocation) {
        StringBuilder sb;
        if (aMapLocation != null) {
            try {
                String locationDetail = aMapLocation.getLocationDetail();
                if (TextUtils.isEmpty(locationDetail)) {
                    sb = new StringBuilder();
                } else {
                    sb = new StringBuilder(locationDetail);
                }
                boolean zM4739c = C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF");
                boolean zM4739c2 = C1087j.m4739c(this.f595E, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF");
                boolean zM4739c3 = C1087j.m4739c(this.f595E, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw==");
                boolean zM4739c4 = C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU=");
                boolean zM4739c5 = C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O");
                boolean zM4739c6 = C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04=");
                sb.append(zM4739c ? "#pm1" : "#pm0");
                String str = "1";
                sb.append(zM4739c2 ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                sb.append(zM4739c3 ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                sb.append(zM4739c4 ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                sb.append(zM4739c5 ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                if (!zM4739c6) {
                    str = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
                }
                sb.append(str);
                aMapLocation.setLocationDetail(sb.toString());
            } catch (Throwable unused) {
                C1081d.m4627b();
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m1348d(AMapLocation aMapLocation) {
        Message messageObtainMessage = this.f608c.obtainMessage();
        messageObtainMessage.what = 10;
        messageObtainMessage.obj = aMapLocation;
        this.f608c.sendMessage(messageObtainMessage);
    }

    /* JADX INFO: renamed from: e */
    private synchronized void m1353e(AMapLocation aMapLocation) {
        if (aMapLocation == null) {
            try {
                aMapLocation = new AMapLocation("");
                aMapLocation.setErrorCode(8);
                aMapLocation.setLocationDetail("coarse amapLocation is null#2005");
            } catch (Throwable th) {
                C1079b.m4607a(th, "ALManager", "handlerCoarseLocation part2");
                return;
            }
        }
        if (this.f629y == null) {
            this.f629y = new AMapLocationQualityReport();
        }
        this.f629y.setLocationMode(this.f607b.getLocationMode());
        if (this.f597G != null) {
            this.f629y.setGPSSatellites(aMapLocation.getSatellites());
            this.f629y.setGpsStatus(this.f597G.m2066b());
        }
        this.f629y.setWifiAble(C1087j.m4750g(this.f595E));
        this.f629y.setNetworkType(C1087j.m4751h(this.f595E));
        this.f629y.setNetUseTime(0L);
        this.f629y.setInstallHighDangerMockApp(f588L);
        aMapLocation.setLocationQualityReport(this.f629y);
        try {
            if (this.f599I) {
                C1085h.m4668a(this.f595E, aMapLocation);
                m1348d(aMapLocation.m7776clone());
                C1084g.m4655a(this.f595E).m4660a(aMapLocation);
                C1084g.m4655a(this.f595E).m4661b();
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "ALManager", "handlerCoarseLocation part");
        }
        if (this.f622r) {
            return;
        }
        if (this.f597G != null) {
            m1365l();
        }
        m1308a(14, (Bundle) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public synchronized void m1324a(AMapLocation aMapLocation, C1050a c1050a) {
        try {
            C1081d.m4628c();
            if (aMapLocation == null) {
                aMapLocation = new AMapLocation("");
                aMapLocation.setErrorCode(8);
                aMapLocation.setLocationDetail("amapLocation is null#0801");
            }
            if (this.f629y == null) {
                this.f629y = new AMapLocationQualityReport();
            }
            this.f629y.setLocationMode(this.f607b.getLocationMode());
            C0681h c0681h = this.f609d;
            if (c0681h != null) {
                this.f629y.setGPSSatellites(c0681h.m2229e());
                this.f629y.setGpsStatus(this.f609d.m2228d());
            }
            this.f629y.setWifiAble(C1087j.m4750g(this.f595E));
            this.f629y.setNetworkType(C1087j.m4751h(this.f595E));
            if (aMapLocation.getLocationType() == 1 || GeocodeSearch.GPS.equalsIgnoreCase(aMapLocation.getProvider())) {
                this.f629y.setNetUseTime(0L);
            }
            if (c1050a != null) {
                this.f629y.setNetUseTime(c1050a.m4186a());
            }
            this.f629y.setInstallHighDangerMockApp(f588L);
            aMapLocation.setLocationQualityReport(this.f629y);
            try {
                if (this.f599I) {
                    m1325a(aMapLocation, this.f593C);
                    if (c1050a != null) {
                        c1050a.m4196d(C1087j.m4727b());
                    }
                    C1085h.m4669a(this.f595E, aMapLocation, c1050a);
                    C1085h.m4668a(this.f595E, aMapLocation);
                    m1348d(aMapLocation.m7776clone());
                    C1084g.m4655a(this.f595E).m4660a(aMapLocation);
                    C1084g.m4655a(this.f595E).m4661b();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ALManager", "handlerLocation part2");
            }
            if (this.f622r) {
                return;
            }
            if (this.f607b.isOnceLocation()) {
                m1365l();
                m1308a(14, (Bundle) null);
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "ALManager", "handlerLocation part3");
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1325a(AMapLocation aMapLocation, String str) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("loc", aMapLocation);
        bundle.putString("lastLocNb", str);
        m1309a(PointerIconCompat.TYPE_HORIZONTAL_DOUBLE_ARROW, bundle, 0L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1314a(Message message) {
        try {
            Bundle data = message.getData();
            AMapLocation aMapLocation = (AMapLocation) data.getParcelable("loc");
            String string = data.getString("lastLocNb");
            m1355f(aMapLocation);
            if (this.f616l.m2734a(aMapLocation, string)) {
                this.f616l.m2737d();
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "doSaveLastLocation");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m1344c(AMapLocationListener aMapLocationListener) {
        if (aMapLocationListener == null) {
            throw new IllegalArgumentException("listener参数不能为null");
        }
        if (this.f610e == null) {
            this.f610e = new ArrayList<>();
        }
        if (this.f610e.contains(aMapLocationListener)) {
            return;
        }
        this.f610e.add(aMapLocationListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public synchronized void m1362j() {
        if ((Build.VERSION.SDK_INT < 29 && Build.VERSION.SDK_INT >= 23 && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04=") && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O")) || ((Build.VERSION.SDK_INT < 31 && Build.VERSION.SDK_INT >= 29 && this.f595E.getApplicationInfo().targetSdkVersion >= 29 && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O")) || ((Build.VERSION.SDK_INT < 31 && Build.VERSION.SDK_INT >= 29 && this.f595E.getApplicationInfo().targetSdkVersion < 29 && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04=") && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O")) || (Build.VERSION.SDK_INT >= 31 && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04=") && !C1087j.m4739c(this.f595E, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"))))) {
            m1364k();
            return;
        }
        if (this.f607b == null) {
            this.f607b = new AMapLocationClientOption();
        }
        if (this.f599I) {
            return;
        }
        this.f599I = true;
        C1081d.m4628c();
        long gpsFirstTimeout = 0;
        m1309a(1029, (Object) null, 0L);
        int i = AnonymousClass3.f633a[this.f607b.getLocationMode().ordinal()];
        if (i == 1) {
            m1309a(1027, (Object) null, 0L);
            m1309a(PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW, (Object) null, 0L);
            m1309a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, 0L);
            m1309a(1031, (Object) null, 0L);
            return;
        }
        if (i == 2) {
            if (C1087j.m4757m(this.f595E)) {
                m1307a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
                m1309a(PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW, (Object) null, 0L);
                m1309a(1032, (Object) null, 0L);
                m1309a(1026, (Object) null, 0L);
                return;
            }
            m1307a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
            m1309a(1027, (Object) null, 0L);
            m1309a(1032, (Object) null, 0L);
            m1309a(PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW, (Object) null, 0L);
            return;
        }
        if (i == 3) {
            if (C1087j.m4757m(this.f595E)) {
                m1307a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
                m1309a(PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW, (Object) null, 0L);
                m1309a(1032, (Object) null, 0L);
                m1309a(1026, (Object) null, 0L);
                return;
            }
            m1309a(1027, (Object) null, 0L);
            m1309a(PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW, (Object) null, 0L);
            if (this.f607b.isGpsFirst() && this.f607b.isOnceLocation()) {
                gpsFirstTimeout = this.f607b.getGpsFirstTimeout();
            }
            m1309a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, gpsFirstTimeout);
            m1309a(1031, (Object) null, gpsFirstTimeout);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.d$3, reason: invalid class name */
    /* JADX INFO: compiled from: AmapLocationManager.java */
    static /* synthetic */ class AnonymousClass3 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f633a;

        static {
            int[] iArr = new int[AMapLocationClientOption.AMapLocationMode.values().length];
            f633a = iArr;
            try {
                iArr[AMapLocationClientOption.AMapLocationMode.Battery_Saving.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f633a[AMapLocationClientOption.AMapLocationMode.Device_Sensors.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f633a[AMapLocationClientOption.AMapLocationMode.Hight_Accuracy.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: k */
    private void m1364k() {
        AMapLocation aMapLocation = new AMapLocation("");
        aMapLocation.setErrorCode(12);
        aMapLocation.setLocationDetail("定位权限被禁用,请授予应用定位权限 #1201");
        if (this.f629y == null) {
            this.f629y = new AMapLocationQualityReport();
        }
        AMapLocationQualityReport aMapLocationQualityReport = new AMapLocationQualityReport();
        this.f629y = aMapLocationQualityReport;
        aMapLocationQualityReport.setGpsStatus(4);
        this.f629y.setGPSSatellites(0);
        this.f629y.setLocationMode(this.f607b.getLocationMode());
        this.f629y.setWifiAble(C1087j.m4750g(this.f595E));
        this.f629y.setNetworkType(C1087j.m4751h(this.f595E));
        this.f629y.setNetUseTime(0L);
        aMapLocation.setLocationQualityReport(this.f629y);
        C1085h.m4675a((String) null, 2121);
        m1348d(aMapLocation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: l */
    public void m1365l() {
        try {
            C1081d.m4628c();
            m1307a(1025);
            m1307a(1033);
            C0681h c0681h = this.f609d;
            if (c0681h != null) {
                c0681h.m2222a();
            }
            C0762k c0762k = this.f596F;
            if (c0762k != null) {
                c0762k.m2939a();
            }
            C0654g c0654g = this.f597G;
            if (c0654g != null) {
                c0654g.m2063a();
            }
            m1307a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW);
            m1309a(GLMapStaticValue.MAP_PARAMETERNAME_SCENIC, (Object) null, 0L);
            this.f599I = false;
            this.f620p = 0;
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "stopLocation");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public void m1349d(AMapLocationListener aMapLocationListener) {
        if (!this.f610e.isEmpty() && this.f610e.contains(aMapLocationListener)) {
            this.f610e.remove(aMapLocationListener);
        }
        if (this.f610e.isEmpty()) {
            m1365l();
        }
    }

    /* JADX INFO: renamed from: g */
    final void m1386g() {
        m1308a(12, (Bundle) null);
        this.f612h = true;
        this.f614j = true;
        this.f613i = true;
        this.f615k = true;
        this.f598H = false;
        this.f626v = false;
        m1365l();
        C1085h c1085h = this.f625u;
        if (c1085h != null) {
            c1085h.m4684b(this.f595E);
        }
        C1084g.m4655a(this.f595E).m4659a();
        C1085h.m4664a(this.f595E);
        C0600e c0600e = this.f627w;
        if (c0600e != null) {
            c0600e.m1601b().sendEmptyMessage(11);
        } else {
            ServiceConnection serviceConnection = this.f604Q;
            if (serviceConnection != null) {
                this.f595E.unbindService(serviceConnection);
            }
        }
        try {
            if (this.f594D) {
                this.f595E.stopService(m1370q());
            }
        } catch (Throwable unused) {
        }
        this.f594D = false;
        ArrayList<AMapLocationListener> arrayList = this.f610e;
        if (arrayList != null) {
            arrayList.clear();
            this.f610e = null;
        }
        this.f604Q = null;
        m1358h();
        if (this.f621q != null) {
            try {
                C1083f.m4649a(this.f621q, (Class<?>) HandlerThread.class, "quitSafely", new Object[0]);
            } catch (Throwable unused2) {
                this.f621q.quit();
            }
        }
        this.f621q = null;
        c cVar = this.f608c;
        if (cVar != null) {
            cVar.removeCallbacksAndMessages(null);
        }
        C0735j c0735j = this.f616l;
        if (c0735j != null) {
            c0735j.m2736c();
            this.f616l = null;
        }
    }

    /* JADX INFO: renamed from: m */
    private void m1366m() {
        C1056a c1056aM1331b = m1331b(new C1051b(true));
        if (m1361i()) {
            Bundle bundle = new Bundle();
            String str = (c1056aM1331b == null || !(c1056aM1331b.getLocationType() == 2 || c1056aM1331b.getLocationType() == 4)) ? WXInstanceApm.VALUE_ERROR_CODE_DEFAULT : "1";
            bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
            bundle.putString("isCacheLoc", str);
            m1308a(0, bundle);
            if (this.f599I) {
                m1308a(13, (Bundle) null);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m1327a(C1051b c1051b, C1050a c1050a) {
        try {
            c1051b.m4231a(this.f595E);
            c1051b.m4234a(this.f607b);
            c1051b.m4239b(c1050a);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "initApsBase");
        }
    }

    /* JADX INFO: renamed from: a */
    private C1056a m1306a(C1051b c1051b, boolean z) {
        if (!this.f607b.isLocationCacheEnable()) {
            return null;
        }
        try {
            return c1051b.m4237b(z);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "doFirstCacheLoc");
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1326a(C1051b c1051b) {
        try {
            c1051b.m4242d();
            c1051b.m4234a(new AMapLocationClientOption().setNeedAddress(false));
            c1051b.m4229a(true, new C1050a());
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "apsLocation:doFirstNetLocate 2");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1328a(C1051b c1051b, C1056a c1056a) {
        if (c1056a != null) {
            try {
                if (c1056a.getErrorCode() == 0) {
                    c1051b.m4240b(c1056a);
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "ALManager", "apsLocation:doFirstAddCache");
            }
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(24:0|2|(12:122|3|107|4|(1:6)|118|10|(1:12)|16|17|117|18)|(5:20|(1:36)(2:22|(3:25|(2:27|(1:31))|36)(1:24))|101|86|92)(1:32)|37|(21:39|115|40|(2:42|(1:44))|45|(3:113|54|55)(1:58)|111|59|(1:63)|123|67|(1:71)|103|72|(1:74)|75|(1:77)|(1:85)|101|86|92)(1:51)|52|(0)(0)|111|59|(2:61|63)|123|67|(2:69|71)|103|72|(0)|75|(0)|(2:83|85)|101|86|92|(2:(0)|(1:106))) */
    /* JADX WARN: Can't wrap try/catch for region: R(35:0|2|122|3|107|4|(1:6)|118|10|(1:12)|16|17|117|18|(5:20|(1:36)(2:22|(3:25|(2:27|(1:31))|36)(1:24))|101|86|92)(1:32)|37|(21:39|115|40|(2:42|(1:44))|45|(3:113|54|55)(1:58)|111|59|(1:63)|123|67|(1:71)|103|72|(1:74)|75|(1:77)|(1:85)|101|86|92)(1:51)|52|(0)(0)|111|59|(2:61|63)|123|67|(2:69|71)|103|72|(0)|75|(0)|(2:83|85)|101|86|92|(2:(0)|(1:106))) */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x00e6, code lost:
    
        r8 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00e7, code lost:
    
        com.autonavi.aps.amapapi.utils.C1079b.m4607a(r8, "ALManager", "fixLastLocation");
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x0120, code lost:
    
        r1 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x0121, code lost:
    
        com.autonavi.aps.amapapi.utils.C1079b.m4607a(r1, "ALManager", "apsLocation:callback");
     */
    /* JADX WARN: Removed duplicated region for block: B:113:0x00bf A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x00ce  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0104 A[Catch: all -> 0x0120, TryCatch #1 {all -> 0x0120, blocks: (B:72:0x00fd, B:74:0x0104, B:75:0x0117, B:77:0x011c), top: B:103:0x00fd, outer: #6 }] */
    /* JADX WARN: Removed duplicated region for block: B:77:0x011c A[Catch: all -> 0x0120, TRY_LEAVE, TryCatch #1 {all -> 0x0120, blocks: (B:72:0x00fd, B:74:0x0104, B:75:0x0117, B:77:0x011c), top: B:103:0x00fd, outer: #6 }] */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private C1056a m1331b(C1051b c1051b) {
        C1056a c1056a;
        Throwable th;
        boolean zM4591m;
        boolean z;
        C1056a c1056aM4229a;
        boolean z2;
        String strM4311k;
        c cVar;
        C0735j c0735j;
        AMapLocation aMapLocationClone = null;
        this.f606a = null;
        C1050a c1050a = new C1050a();
        try {
            c1050a.m4193c(C1087j.m4727b());
            try {
                String apikey = AMapLocationClientOption.getAPIKEY();
                if (!TextUtils.isEmpty(apikey)) {
                    C0717ii.m2429a(this.f595E, apikey);
                }
            } catch (Throwable th2) {
                C1079b.m4607a(th2, "ALManager", "apsLocation setAuthKey");
            }
            try {
                String umidtoken = UmidtokenInfo.getUmidtoken();
                if (!TextUtils.isEmpty(umidtoken)) {
                    C0720il.m2511a(umidtoken);
                }
            } catch (Throwable th3) {
                C1079b.m4607a(th3, "ALManager", "apsLocation setUmidToken");
            }
            m1327a(c1051b, c1050a);
            zM4591m = C1078a.m4591m();
            z = false;
            try {
            } catch (Throwable th4) {
                C1079b.m4607a(th4, "ALManager", "apscach");
            }
        } catch (Throwable th5) {
            c1056a = null;
            th = th5;
            try {
                C1079b.m4607a(th, "ALManager", "apsLocation");
                c1051b.m4243e();
                return c1056a;
            } catch (Throwable th6) {
                try {
                    c1051b.m4243e();
                } catch (Throwable unused) {
                }
                throw th6;
            }
        }
        if (this.f602O.getCacheCallBack()) {
            c1056aM4229a = m1306a(c1051b, this.f602O.getCacheCallBack());
            if (c1056aM4229a == null) {
                c1056aM4229a = null;
            } else if (!C1078a.m4567a(c1056aM4229a.getTime())) {
                if (this.f602O.getCacheCallBack()) {
                    int cacheTimeOut = this.f602O.getCacheTimeOut();
                    long jM4706a = C1087j.m4706a() - c1056aM4229a.getTime();
                    if (jM4706a > 0 && jM4706a < cacheTimeOut) {
                        this.f606a = c1056aM4229a;
                        c1056aM4229a.setLocationType(10);
                    }
                }
                c1056aM4229a = null;
            }
            c1051b.m4243e();
            return c1056a;
        }
        c1056aM4229a = m1306a(c1051b, false);
        if (c1056aM4229a == null) {
            try {
                c1056aM4229a = c1051b.m4229a(!zM4591m, c1050a);
                if (c1056aM4229a != null) {
                    if (c1056aM4229a.getErrorCode() == 0) {
                        z = true;
                    }
                }
                c1056a = c1056aM4229a;
                z2 = z;
                z = true;
            } catch (Throwable th7) {
                try {
                    C1079b.m4607a(th7, "ALManager", "apsLocation:doFirstNetLocate");
                    c1056a = c1056aM4229a;
                    z = true;
                    z2 = false;
                } catch (Throwable th8) {
                    th = th8;
                    c1056a = c1056aM4229a;
                    C1079b.m4607a(th, "ALManager", "apsLocation");
                    c1051b.m4243e();
                    return c1056a;
                }
            }
            if (c1056a == null) {
                try {
                    strM4311k = c1056a.m4311k();
                    aMapLocationClone = c1056a.m7776clone();
                } catch (Throwable th9) {
                    th = th9;
                    C1079b.m4607a(th, "ALManager", "apsLocation");
                }
            } else {
                strM4311k = null;
            }
            if (this.f607b.isLocationCacheEnable() && (c0735j = this.f616l) != null) {
                aMapLocationClone = c0735j.m2732a(aMapLocationClone, strM4311k, this.f607b.getLastLocationLifeCycle());
            }
            if (this.f602O.getCacheCallBack() && (cVar = this.f608c) != null) {
                cVar.removeMessages(13);
            }
            Bundle bundle = new Bundle();
            if (aMapLocationClone != null) {
                bundle.putParcelable("loc", aMapLocationClone);
                bundle.putString("nb", c1056a.m4311k());
                bundle.putParcelable("statics", c1050a);
            }
            m1313a(bundle);
            if (z2) {
                m1328a(c1051b, c1056a);
            }
            if (z && zM4591m && !f590g) {
                f590g = true;
                m1326a(c1051b);
            }
            c1051b.m4243e();
            return c1056a;
        }
        c1056a = c1056aM4229a;
        z2 = false;
        if (c1056a == null) {
        }
        if (this.f607b.isLocationCacheEnable()) {
            aMapLocationClone = c0735j.m2732a(aMapLocationClone, strM4311k, this.f607b.getLastLocationLifeCycle());
        }
        if (this.f602O.getCacheCallBack()) {
            cVar.removeMessages(13);
        }
        Bundle bundle2 = new Bundle();
        if (aMapLocationClone != null) {
        }
        m1313a(bundle2);
        if (z2) {
        }
        if (z) {
            f590g = true;
            m1326a(c1051b);
        }
        c1051b.m4243e();
        return c1056a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: n */
    public void m1367n() {
        try {
            if (f587J || (!this.f626v && !this.f605R)) {
                f587J = false;
                this.f605R = true;
                m1366m();
            } else {
                try {
                    if (this.f626v && !m1379a() && !this.f591A) {
                        this.f591A = true;
                        m1369p();
                    }
                } catch (Throwable th) {
                    this.f591A = true;
                    C1079b.m4607a(th, "ALManager", "doLBSLocation reStartService");
                }
                if (m1361i()) {
                    this.f591A = false;
                    Bundle bundle = new Bundle();
                    bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
                    bundle.putString("d", UmidtokenInfo.getUmidtoken());
                    if (!this.f609d.m2226b()) {
                        m1308a(1, bundle);
                    }
                }
            }
        } catch (Throwable th2) {
            try {
                C1079b.m4607a(th2, "ALManager", "doLBSLocation");
                try {
                    if (this.f607b.isOnceLocation()) {
                        return;
                    }
                    m1368o();
                } catch (Throwable unused) {
                }
            } finally {
                try {
                    if (!this.f607b.isOnceLocation()) {
                        m1368o();
                    }
                } catch (Throwable unused2) {
                }
            }
        }
    }

    /* JADX INFO: renamed from: o */
    private void m1368o() {
        if (this.f607b.getLocationMode() != AMapLocationClientOption.AMapLocationMode.Device_Sensors) {
            m1309a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, this.f607b.getInterval() >= 1000 ? this.f607b.getInterval() : 1000L);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.d$b */
    /* JADX INFO: compiled from: AmapLocationManager.java */
    static class b extends HandlerThread {

        /* JADX INFO: renamed from: a */
        C0573d f635a;

        public b(String str, C0573d c0573d) {
            super(str);
            this.f635a = c0573d;
        }

        @Override // android.os.HandlerThread
        protected final void onLooperPrepared() {
            try {
                this.f635a.f616l.m2733a();
                C1084g.m4655a(this.f635a.f595E);
                this.f635a.m1369p();
                C0573d c0573d = this.f635a;
                if (c0573d != null && c0573d.f595E != null) {
                    C1078a.m4571b(this.f635a.f595E);
                    C1078a.m4562a(this.f635a.f595E);
                }
                super.onLooperPrepared();
            } catch (Throwable unused) {
            }
        }

        @Override // android.os.HandlerThread, java.lang.Thread, java.lang.Runnable
        public final void run() {
            try {
                super.run();
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: p */
    public void m1369p() {
        try {
            if (this.f618n == null) {
                this.f618n = new Messenger(this.f608c);
            }
            m1311a(m1370q());
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: q */
    private Intent m1370q() {
        String strM2415f;
        if (this.f619o == null) {
            this.f619o = new Intent(this.f595E, (Class<?>) APSService.class);
        }
        try {
            if (!TextUtils.isEmpty(AMapLocationClientOption.getAPIKEY())) {
                strM2415f = AMapLocationClientOption.getAPIKEY();
            } else {
                strM2415f = C0716ih.m2415f(this.f595E);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "startServiceImpl p2");
            strM2415f = "";
        }
        this.f619o.putExtra("a", strM2415f);
        this.f619o.putExtra("b", C0716ih.m2411c(this.f595E));
        this.f619o.putExtra("d", UmidtokenInfo.getUmidtoken());
        return this.f619o;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.d$a */
    /* JADX INFO: compiled from: AmapLocationManager.java */
    public class a extends Handler {
        public a(Looper looper) {
            super(looper);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v0 */
        /* JADX WARN: Type inference failed for: r0v1 */
        /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v3, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v8 */
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            ?? r0 = 0;
            try {
                super.handleMessage(message);
                if (C1078a.f4345h) {
                    Log.e("AMapLocationClient", "SERVICE_NOT_AVAILABLE");
                    return;
                }
                int i = message.what;
                if (i == 11) {
                    C0573d.this.m1313a(message.getData());
                    return;
                }
                if (i == 12) {
                    C0573d.this.m1333b(message);
                    return;
                }
                if (i == 16) {
                    C0573d.this.m1341c(message);
                    return;
                }
                if (i != 1011) {
                    try {
                        switch (i) {
                            case 1002:
                                C0573d.this.m1344c((AMapLocationListener) message.obj);
                                break;
                            case 1003:
                                C0573d.this.m1362j();
                                C0573d.this.m1308a(13, (Bundle) null);
                                break;
                            case 1004:
                                C0573d.this.m1365l();
                                C0573d.this.m1308a(14, (Bundle) null);
                                break;
                            case 1005:
                                C0573d.this.m1349d((AMapLocationListener) message.obj);
                                break;
                            default:
                                switch (i) {
                                    case PointerIconCompat.TYPE_HORIZONTAL_DOUBLE_ARROW /* 1014 */:
                                        C0573d.this.m1314a(message);
                                        break;
                                    case PointerIconCompat.TYPE_VERTICAL_DOUBLE_ARROW /* 1015 */:
                                        C0573d.this.f609d.m2224a(C0573d.this.f607b);
                                        C0573d.this.m1309a(1025, (Object) null, 300000L);
                                        break;
                                    case PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW /* 1016 */:
                                        if (C1087j.m4757m(C0573d.this.f595E)) {
                                            C1081d.m4625a();
                                            C0573d.this.m1371r();
                                        } else if (C0573d.this.f609d.m2226b()) {
                                            C0573d.this.m1309a(PointerIconCompat.TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW, (Object) null, 1000L);
                                        } else {
                                            C0573d.this.m1367n();
                                        }
                                        break;
                                    case PointerIconCompat.TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW /* 1017 */:
                                        C0573d.this.f609d.m2222a();
                                        C0573d.this.m1307a(1025);
                                        break;
                                    case PointerIconCompat.TYPE_ZOOM_IN /* 1018 */:
                                        C0573d.this.f607b = (AMapLocationClientOption) message.obj;
                                        if (C0573d.this.f607b != null) {
                                            C0573d.this.m1372s();
                                        }
                                        break;
                                    default:
                                        switch (i) {
                                            case 1023:
                                                C0573d.this.m1346d(message);
                                                break;
                                            case 1024:
                                                C0573d.this.m1350e(message);
                                                break;
                                            case 1025:
                                                if (C0573d.this.f609d.m2230f()) {
                                                    C0573d.this.f609d.m2222a();
                                                    C0573d.this.f609d.m2224a(C0573d.this.f607b);
                                                }
                                                C0573d.this.m1309a(1025, (Object) null, 300000L);
                                                break;
                                            case 1026:
                                                C1081d.m4627b();
                                                C0573d.this.f597G.m2065a(C0573d.this.f607b);
                                                break;
                                            case 1027:
                                                C0573d.this.f597G.m2063a();
                                                break;
                                            case 1028:
                                                C0573d.this.m1357g((AMapLocation) message.obj);
                                                break;
                                            case 1029:
                                                Bundle bundle = new Bundle();
                                                bundle.putString("objHash", Integer.toString(System.identityHashCode(this)));
                                                C0573d.this.m1308a(16, bundle);
                                                break;
                                            case GLMapStaticValue.MAP_PARAMETERNAME_SCENIC /* 1030 */:
                                                Bundle bundle2 = new Bundle();
                                                bundle2.putString("objHash", Integer.toString(System.identityHashCode(this)));
                                                C0573d.this.m1308a(17, bundle2);
                                                break;
                                            case 1031:
                                                if (C0573d.this.f607b.isSysNetworkLocEnable()) {
                                                    C0573d.this.f596F.m2941a(C0573d.this.f607b);
                                                    C0573d.this.m1309a(1033, (Object) null, 300000L);
                                                }
                                                break;
                                            case 1032:
                                                C0573d.this.f596F.m2939a();
                                                C0573d.this.m1307a(1033);
                                                break;
                                            case 1033:
                                                if (C0573d.this.f596F.m2942b()) {
                                                    C0573d.this.f596F.m2939a();
                                                    C0573d.this.f596F.m2941a(C0573d.this.f607b);
                                                }
                                                C0573d.this.m1309a(1033, (Object) null, 300000L);
                                                break;
                                            case 1034:
                                                Bundle data = message.getData();
                                                AMapLocation aMapLocation = (AMapLocation) data.getParcelable("mapLoc");
                                                C1050a c1050a = (C1050a) data.getParcelable("entity");
                                                data.getSerializable("ex");
                                                C0573d.this.m1324a(aMapLocation, c1050a);
                                                break;
                                        }
                                        break;
                                }
                                break;
                        }
                    } catch (Throwable th) {
                        r0 = message;
                        th = th;
                        if (r0 == 0) {
                            r0 = "handleMessage";
                        }
                        C1079b.m4607a(th, "AMapLocationManage$MHandlerr", r0);
                        return;
                    }
                    return;
                }
                C0573d.this.m1308a(14, (Bundle) null);
                C0573d.this.m1386g();
            } catch (Throwable th2) {
                th = th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: r */
    public void m1371r() {
        try {
            new C1050a().m4201f("#2001");
            C1085h.m4675a((String) null, 2153);
            C1056a c1056a = new C1056a("");
            c1056a.setErrorCode(20);
            c1056a.setLocationDetail("模糊权限下不支持低功耗定位#2001");
            m1357g(c1056a);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "apsLocation:callback");
        }
    }

    /* JADX INFO: renamed from: f */
    private void m1355f(AMapLocation aMapLocation) {
        AMapLocation aMapLocationM4499a;
        if (aMapLocation == null) {
            return;
        }
        try {
            if (C0735j.f1740b == null) {
                C0735j c0735j = this.f616l;
                aMapLocationM4499a = c0735j != null ? c0735j.m2735b() : null;
            } else {
                aMapLocationM4499a = C0735j.f1740b.m4499a();
            }
            C1085h.m4674a(aMapLocationM4499a, aMapLocation);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: s */
    public void m1372s() {
        this.f609d.m2225b(this.f607b);
        this.f597G.m2067b(this.f607b);
        if (this.f599I && !this.f607b.getLocationMode().equals(this.f623s)) {
            m1365l();
            m1362j();
        }
        this.f623s = this.f607b.getLocationMode();
        if (this.f625u != null) {
            if (this.f607b.isOnceLocation()) {
                this.f625u.m4682a(this.f595E, 0);
            } else {
                this.f625u.m4682a(this.f595E, 1);
            }
            this.f625u.m4683a(this.f595E, this.f607b);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: g */
    public void m1357g(AMapLocation aMapLocation) {
        try {
            if (this.f613i && this.f617m != null) {
                Bundle bundle = new Bundle();
                bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
                m1308a(0, bundle);
                if (this.f599I) {
                    m1308a(13, (Bundle) null);
                }
                this.f613i = false;
            }
            m1353e(aMapLocation);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "resultGpsLocationSuccess");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1313a(Bundle bundle) {
        C1050a c1050a;
        AMapLocation aMapLocationM2938a;
        C0681h c0681h;
        AMapLocation aMapLocation = null;
        if (bundle != null) {
            try {
                bundle.setClassLoader(AMapLocation.class.getClassLoader());
                aMapLocationM2938a = (AMapLocation) bundle.getParcelable("loc");
                aMapLocationM2938a.getLongitude();
                aMapLocationM2938a.getLatitude();
                C1081d.m4628c();
                aMapLocationM2938a.setProvider("lbs");
                this.f593C = bundle.getString("nb");
                c1050a = (C1050a) bundle.getParcelable("statics");
                if (aMapLocationM2938a != null) {
                    try {
                        if (aMapLocationM2938a.getErrorCode() == 0 && (c0681h = this.f609d) != null) {
                            c0681h.m2227c();
                            if (!TextUtils.isEmpty(aMapLocationM2938a.getAdCode())) {
                                C0681h.f1182y = aMapLocationM2938a;
                                C0762k.f1934y = aMapLocationM2938a;
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        C1079b.m4607a(th, "AmapLocationManager", "resultLbsLocationSuccess");
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                c1050a = null;
                C1079b.m4607a(th, "AmapLocationManager", "resultLbsLocationSuccess");
            }
        } else {
            c1050a = null;
            aMapLocationM2938a = null;
        }
        C0681h c0681h2 = this.f609d;
        if (c0681h2 != null) {
            aMapLocationM2938a = c0681h2.m2221a(aMapLocationM2938a, this.f593C);
        }
        if (this.f596F != null && (!C1087j.m4716a(aMapLocationM2938a) || (this.f607b.isNeedAddress() && TextUtils.isEmpty(aMapLocationM2938a.getAdCode())))) {
            aMapLocationM2938a = this.f596F.m2938a(aMapLocationM2938a, this.f593C);
        }
        AMapLocation aMapLocation2 = aMapLocationM2938a;
        th = null;
        aMapLocation = aMapLocation2;
        if (C1087j.m4716a(aMapLocation)) {
            this.f601M = false;
            m1324a(aMapLocation, c1050a);
            return;
        }
        this.f601M = true;
        Bundle bundle2 = new Bundle();
        bundle2.putParcelable("mapLoc", aMapLocation);
        bundle2.putParcelable("entity", c1050a);
        bundle2.putSerializable("ex", th);
        m1309a(1034, bundle2, 10000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m1333b(Message message) {
        try {
            AMapLocation aMapLocation = (AMapLocation) message.obj;
            aMapLocation.getLongitude();
            aMapLocation.getLatitude();
            C1081d.m4628c();
            if (this.f612h && this.f617m != null) {
                Bundle bundle = new Bundle();
                bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
                m1308a(0, bundle);
                if (this.f599I) {
                    m1308a(13, (Bundle) null);
                }
                this.f612h = false;
            }
            m1324a(aMapLocation, (C1050a) null);
            m1307a(1025);
            m1309a(1025, (Object) null, 300000L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "resultGpsLocationSuccess");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m1341c(Message message) {
        try {
            AMapLocation aMapLocation = (AMapLocation) message.obj;
            aMapLocation.getLongitude();
            aMapLocation.getLatitude();
            C1081d.m4628c();
            if (this.f614j && this.f617m != null) {
                Bundle bundle = new Bundle();
                bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
                m1308a(0, bundle);
                if (this.f599I) {
                    m1308a(13, (Bundle) null);
                }
                this.f614j = false;
            }
            if (this.f601M) {
                m1307a(1034);
                m1324a(aMapLocation, (C1050a) null);
            }
            m1307a(1033);
            m1309a(1033, (Object) null, 300000L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "resultNetworkLocationSuccess");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1374a(int i, Notification notification) {
        if (i == 0 || notification == null) {
            return;
        }
        try {
            if (this.f615k && this.f617m != null) {
                Bundle bundle = new Bundle();
                bundle.putBundle("optBundle", C1079b.m4600a(this.f607b));
                m1308a(0, bundle);
                this.f615k = false;
            }
            Bundle bundle2 = new Bundle();
            bundle2.putInt(ContextChain.TAG_INFRA, i);
            bundle2.putParcelable(C0757jv.f1886g, notification);
            m1309a(1023, bundle2, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "disableBackgroundLocation");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public void m1346d(Message message) {
        if (message == null) {
            return;
        }
        try {
            Bundle data = message.getData();
            if (data == null) {
                return;
            }
            int i = data.getInt(ContextChain.TAG_INFRA, 0);
            Notification notification = (Notification) data.getParcelable(C0757jv.f1886g);
            Intent intentM1370q = m1370q();
            intentM1370q.putExtra(ContextChain.TAG_INFRA, i);
            intentM1370q.putExtra(C0757jv.f1886g, notification);
            intentM1370q.putExtra(C0757jv.f1885f, 1);
            m1312a(intentM1370q, true);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "doEnableBackgroundLocation");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1378a(boolean z) {
        try {
            Bundle bundle = new Bundle();
            bundle.putBoolean("j", z);
            m1309a(1024, bundle, 0L);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "disableBackgroundLocation");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public void m1350e(Message message) {
        if (message == null) {
            return;
        }
        try {
            Bundle data = message.getData();
            if (data == null) {
                return;
            }
            boolean z = data.getBoolean("j", true);
            Intent intentM1370q = m1370q();
            intentM1370q.putExtra("j", z);
            intentM1370q.putExtra(C0757jv.f1885f, 2);
            m1312a(intentM1370q, false);
        } catch (Throwable th) {
            C1079b.m4607a(th, "ALManager", "doDisableBackgroundLocation");
        }
    }

    /* JADX INFO: renamed from: t */
    private boolean m1373t() {
        if (C1087j.m4754j(this.f595E)) {
            if (C1083f.m4653b(((Application) this.f595E.getApplicationContext()).getBaseContext(), "checkSelfPermission", "android.permission.FOREGROUND_SERVICE") != 0) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    private void m1312a(Intent intent, boolean z) {
        if (this.f595E != null) {
            if (Build.VERSION.SDK_INT >= 26 && z) {
                if (!m1373t()) {
                    Log.e("amapapi", "-------------调用后台定位服务，缺少权限：android.permission.FOREGROUND_SERVICE--------------");
                    return;
                } else {
                    try {
                        this.f595E.getClass().getMethod("startForegroundService", Intent.class).invoke(this.f595E, intent);
                    } catch (Throwable unused) {
                        this.f595E.startService(intent);
                    }
                }
            } else {
                this.f595E.startService(intent);
            }
            this.f594D = true;
        }
    }
}
