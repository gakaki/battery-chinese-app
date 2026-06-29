package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.location.AMapLocation;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.storage.C1070b;
import com.autonavi.aps.amapapi.storage.C1071c;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.common.Constants;
import io.dcloud.common.util.Md5Utils;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.j */
/* JADX INFO: compiled from: LastLocationManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0735j {

    /* JADX INFO: renamed from: b */
    static C1070b f1740b;

    /* JADX INFO: renamed from: e */
    static C0769kg f1741e;

    /* JADX INFO: renamed from: g */
    static long f1742g;

    /* JADX INFO: renamed from: a */
    String f1743a = null;

    /* JADX INFO: renamed from: c */
    C1070b f1744c = null;

    /* JADX INFO: renamed from: d */
    C1070b f1745d = null;

    /* JADX INFO: renamed from: f */
    long f1746f = 0;

    /* JADX INFO: renamed from: h */
    boolean f1747h = false;

    /* JADX INFO: renamed from: i */
    private Context f1748i;

    public C0735j(Context context) {
        this.f1748i = context.getApplicationContext();
    }

    /* JADX INFO: renamed from: a */
    public final void m2733a() {
        if (this.f1747h) {
            return;
        }
        try {
            if (this.f1743a == null) {
                this.f1743a = C1068a.m4464a(Md5Utils.ALGORITHM, C0720il.m2534k());
            }
            if (f1741e == null) {
                f1741e = new C0769kg(this.f1748i, C0769kg.m2956a((Class<? extends InterfaceC0768kf>) C1071c.class));
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "LastLocationManager", "<init>:DBOperation");
        }
        this.f1747h = true;
    }

    /* JADX INFO: renamed from: a */
    public final boolean m2734a(AMapLocation aMapLocation, String str) {
        if (this.f1748i != null && aMapLocation != null && C1087j.m4716a(aMapLocation) && aMapLocation.getLocationType() != 2 && !aMapLocation.isMock() && !aMapLocation.isFixLastLocation()) {
            C1070b c1070b = new C1070b();
            c1070b.m4501a(aMapLocation);
            if (aMapLocation.getLocationType() == 1) {
                c1070b.m4502a((String) null);
            } else {
                c1070b.m4502a(str);
            }
            try {
                f1740b = c1070b;
                f1742g = C1087j.m4727b();
                this.f1744c = c1070b;
                C1070b c1070b2 = this.f1745d;
                if (c1070b2 != null && C1087j.m4702a(c1070b2.m4499a(), c1070b.m4499a()) <= 500.0f) {
                    return false;
                }
                if (C1087j.m4727b() - this.f1746f > 30000) {
                    return true;
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "LastLocationManager", "setLastFix");
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    public final AMapLocation m2735b() {
        m2730e();
        C1070b c1070b = f1740b;
        if (c1070b != null && C1087j.m4716a(c1070b.m4499a())) {
            return f1740b.m4499a();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public final AMapLocation m2732a(AMapLocation aMapLocation, String str, long j) {
        C1070b c1070b;
        boolean zM4719a;
        if (aMapLocation == null || aMapLocation.getErrorCode() == 0 || aMapLocation.getLocationType() == 1 || aMapLocation.getErrorCode() == 7) {
            return aMapLocation;
        }
        try {
            m2730e();
            c1070b = f1740b;
        } catch (Throwable th) {
            th = th;
        }
        if (c1070b != null && c1070b.m4499a() != null) {
            if (TextUtils.isEmpty(str)) {
                long jM4727b = C1087j.m4727b() - f1740b.m4506d();
                zM4719a = jM4727b >= 0 && jM4727b <= j;
                aMapLocation.setTrustedLevel(3);
            } else {
                zM4719a = C1087j.m4719a(f1740b.m4503b(), str);
                aMapLocation.setTrustedLevel(2);
            }
            if (!zM4719a) {
                return aMapLocation;
            }
            AMapLocation aMapLocationM4499a = f1740b.m4499a();
            try {
                aMapLocationM4499a.setLocationType(9);
                aMapLocationM4499a.setFixLastLocation(true);
                aMapLocationM4499a.setLocationDetail(aMapLocation.getLocationDetail());
                return aMapLocationM4499a;
            } catch (Throwable th2) {
                th = th2;
                aMapLocation = aMapLocationM4499a;
            }
            C1079b.m4607a(th, "LastLocationManager", "fixLastLocation");
            return aMapLocation;
        }
        return aMapLocation;
    }

    /* JADX INFO: renamed from: c */
    public final void m2736c() {
        try {
            m2737d();
            this.f1746f = 0L;
            this.f1747h = false;
            this.f1744c = null;
            this.f1745d = null;
        } catch (Throwable th) {
            C1079b.m4607a(th, "LastLocationManager", Constants.Event.SLOT_LIFECYCLE.DESTORY);
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m2737d() {
        C1070b c1070b;
        String strM2568b;
        try {
            m2733a();
            C1070b c1070b2 = this.f1744c;
            if (c1070b2 != null && C1087j.m4716a(c1070b2.m4499a()) && f1741e != null && (c1070b = this.f1744c) != this.f1745d && c1070b.m4506d() == 0) {
                String str = this.f1744c.m4499a().toStr();
                String strM4503b = this.f1744c.m4503b();
                this.f1745d = this.f1744c;
                if (TextUtils.isEmpty(str)) {
                    strM2568b = null;
                } else {
                    String strM2568b2 = C0721im.m2568b(C1068a.m4467a(str.getBytes("UTF-8"), this.f1743a));
                    strM2568b = TextUtils.isEmpty(strM4503b) ? null : C0721im.m2568b(C1068a.m4467a(strM4503b.getBytes("UTF-8"), this.f1743a));
                    str = strM2568b2;
                }
                if (TextUtils.isEmpty(str)) {
                    return;
                }
                C1070b c1070b3 = new C1070b();
                c1070b3.m4504b(str);
                c1070b3.m4500a(C1087j.m4727b());
                c1070b3.m4502a(strM2568b);
                f1741e.m2969a(c1070b3, "_id=1");
                this.f1746f = C1087j.m4727b();
                C1070b c1070b4 = f1740b;
                if (c1070b4 != null) {
                    c1070b4.m4500a(C1087j.m4727b());
                }
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "LastLocationManager", "saveLastFix");
        }
    }

    /* JADX INFO: renamed from: e */
    private void m2730e() {
        if (f1740b == null || C1087j.m4727b() - f1742g > 180000) {
            C1070b c1070bM2731f = m2731f();
            f1742g = C1087j.m4727b();
            if (c1070bM2731f == null || !C1087j.m4716a(c1070bM2731f.m4499a())) {
                return;
            }
            f1740b = c1070bM2731f;
        }
    }

    /* JADX INFO: renamed from: f */
    private C1070b m2731f() {
        Throwable th;
        C1070b c1070b;
        C0769kg c0769kg;
        byte[] bArrM4470b;
        byte[] bArrM4470b2;
        String str = null;
        if (this.f1748i == null) {
            return null;
        }
        m2733a();
        try {
            c0769kg = f1741e;
        } catch (Throwable th2) {
            th = th2;
            c1070b = null;
        }
        if (c0769kg == null) {
            return null;
        }
        List listM2972b = c0769kg.m2972b("_id=1", C1070b.class);
        if (listM2972b == null || listM2972b.size() <= 0) {
            c1070b = null;
        } else {
            c1070b = (C1070b) listM2972b.get(0);
            try {
                byte[] bArrM2569b = C0721im.m2569b(c1070b.m4505c());
                String str2 = (bArrM2569b == null || bArrM2569b.length <= 0 || (bArrM4470b2 = C1068a.m4470b(bArrM2569b, this.f1743a)) == null || bArrM4470b2.length <= 0) ? null : new String(bArrM4470b2, "UTF-8");
                byte[] bArrM2569b2 = C0721im.m2569b(c1070b.m4503b());
                if (bArrM2569b2 != null && bArrM2569b2.length > 0 && (bArrM4470b = C1068a.m4470b(bArrM2569b2, this.f1743a)) != null && bArrM4470b.length > 0) {
                    str = new String(bArrM4470b, "UTF-8");
                }
                c1070b.m4502a(str);
                str = str2;
            } catch (Throwable th3) {
                th = th3;
                C1079b.m4607a(th, "LastLocationManager", "readLastFix");
            }
        }
        if (!TextUtils.isEmpty(str)) {
            AMapLocation aMapLocation = new AMapLocation("");
            C1079b.m4605a(aMapLocation, new JSONObject(str));
            if (C1087j.m4732b(aMapLocation)) {
                c1070b.m4501a(aMapLocation);
            }
        }
        return c1070b;
        C1079b.m4607a(th, "LastLocationManager", "readLastFix");
        return c1070b;
    }
}
