package com.xiaomi.mipush.sdk;

import android.app.Application;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.os.SystemClock;
import android.text.TextUtils;
import com.huawei.hms.support.api.entity.auth.AuthCode;
import com.xiaomi.push.Cif;
import com.xiaomi.push.bj;
import com.xiaomi.push.bo;
import com.xiaomi.push.db;
import com.xiaomi.push.eo;
import com.xiaomi.push.hj;
import com.xiaomi.push.hk;
import com.xiaomi.push.hn;
import com.xiaomi.push.ho;
import com.xiaomi.push.ht;
import com.xiaomi.push.hw;
import com.xiaomi.push.ii;
import com.xiaomi.push.ij;
import com.xiaomi.push.ip;
import com.xiaomi.push.it;
import com.xiaomi.push.iu;
import com.xiaomi.push.service.ba;
import com.xiaomi.push.service.bd;
import com.xiaomi.push.service.bk;
import com.xiaomi.push.service.bn;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class ao {
    private static ao a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final ArrayList<a> f515a = new ArrayList<>();
    private static boolean b = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private long f516a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f517a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Handler f519a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Messenger f520a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f524a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private List<Message> f523a = new ArrayList();
    private boolean c = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Intent f518a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Integer f521a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f522a = null;

    static class a<T extends iu<T, ?>> {
        hj a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        T f525a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        boolean f526a;

        a() {
        }
    }

    private ao(Context context) {
        this.f524a = false;
        this.f519a = null;
        this.f517a = context.getApplicationContext();
        this.f524a = m265c();
        b = m266d();
        this.f519a = new ap(this, Looper.getMainLooper());
        if (com.xiaomi.push.m.m768a(context)) {
            com.xiaomi.push.service.i.a(new aq(this));
        }
        Intent intentB = b();
        if (intentB != null) {
            b(intentB);
        }
    }

    private synchronized int a() {
        return this.f517a.getSharedPreferences("mipush_extra", 0).getInt(Constants.EXTRA_KEY_BOOT_SERVICE_MODE, -1);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private Intent m260a() {
        return (!m271a() || "com.xiaomi.xmsf".equals(this.f517a.getPackageName())) ? e() : d();
    }

    private Message a(Intent intent) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 17;
        messageObtain.obj = intent;
        return messageObtain;
    }

    public static synchronized ao a(Context context) {
        if (a == null) {
            a = new ao(context);
        }
        return a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private String m263a() {
        try {
            return this.f517a.getPackageManager().getPackageInfo("com.xiaomi.xmsf", 4).versionCode >= 106 ? "com.xiaomi.push.service.XMPushService" : "com.xiaomi.xmsf.push.service.XMPushService";
        } catch (Exception unused) {
            return "com.xiaomi.xmsf.push.service.XMPushService";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, au auVar, boolean z, HashMap<String, String> map) {
        ii iiVar;
        String str2;
        if (b.m278a(this.f517a).m285b() && bj.b(this.f517a)) {
            ii iiVar2 = new ii();
            iiVar2.a(true);
            Intent intentM260a = m260a();
            if (TextUtils.isEmpty(str)) {
                str = bd.a();
                iiVar2.a(str);
                iiVar = z ? new ii(str, true) : null;
                synchronized (af.class) {
                    af.a(this.f517a).m256a(str);
                }
            } else {
                iiVar2.a(str);
                iiVar = z ? new ii(str, true) : null;
            }
            switch (at.a[auVar.ordinal()]) {
                case 1:
                    iiVar2.c(ht.DisablePushMessage.f966a);
                    iiVar.c(ht.DisablePushMessage.f966a);
                    if (map != null) {
                        iiVar2.a(map);
                        iiVar.a(map);
                    }
                    str2 = "com.xiaomi.mipush.DISABLE_PUSH_MESSAGE";
                    intentM260a.setAction(str2);
                    break;
                case 2:
                    iiVar2.c(ht.EnablePushMessage.f966a);
                    iiVar.c(ht.EnablePushMessage.f966a);
                    if (map != null) {
                        iiVar2.a(map);
                        iiVar.a(map);
                    }
                    str2 = "com.xiaomi.mipush.ENABLE_PUSH_MESSAGE";
                    intentM260a.setAction(str2);
                    break;
                case 3:
                case 4:
                case 5:
                case 6:
                    iiVar2.c(ht.ThirdPartyRegUpdate.f966a);
                    if (map != null) {
                        iiVar2.a(map);
                    }
                    break;
            }
            com.xiaomi.channel.commonutils.logger.b.e("type:" + auVar + ", " + str);
            iiVar2.b(b.m278a(this.f517a).m279a());
            iiVar2.d(this.f517a.getPackageName());
            a(iiVar2, hj.Notification, false, (hw) null);
            if (z) {
                iiVar.b(b.m278a(this.f517a).m279a());
                iiVar.d(this.f517a.getPackageName());
                byte[] bArrA = it.a(ai.a(this.f517a, iiVar, hj.Notification, false, this.f517a.getPackageName(), b.m278a(this.f517a).m279a()));
                if (bArrA != null) {
                    db.a(this.f517a.getPackageName(), this.f517a, iiVar, hj.Notification, bArrA.length);
                    intentM260a.putExtra("mipush_payload", bArrA);
                    intentM260a.putExtra("com.xiaomi.mipush.MESSAGE_CACHE", true);
                    intentM260a.putExtra("mipush_app_id", b.m278a(this.f517a).m279a());
                    intentM260a.putExtra("mipush_app_token", b.m278a(this.f517a).b());
                    c(intentM260a);
                }
            }
            Message messageObtain = Message.obtain();
            messageObtain.what = 19;
            int iOrdinal = auVar.ordinal();
            messageObtain.obj = str;
            messageObtain.arg1 = iOrdinal;
            this.f519a.sendMessageDelayed(messageObtain, com.heytap.mcssdk.constant.a.r);
        }
    }

    private Intent b() {
        if (!"com.xiaomi.xmsf".equals(this.f517a.getPackageName())) {
            return c();
        }
        com.xiaomi.channel.commonutils.logger.b.c("pushChannel xmsf create own channel");
        return e();
    }

    private void b(Intent intent) {
        try {
            if (com.xiaomi.push.m.m767a() || Build.VERSION.SDK_INT < 26) {
                this.f517a.startService(intent);
            } else {
                d(intent);
            }
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
        }
    }

    private Intent c() {
        if (m271a()) {
            com.xiaomi.channel.commonutils.logger.b.c("pushChannel app start miui china channel");
            return d();
        }
        com.xiaomi.channel.commonutils.logger.b.c("pushChannel app start  own channel");
        return e();
    }

    private synchronized void c(int i) {
        this.f517a.getSharedPreferences("mipush_extra", 0).edit().putInt(Constants.EXTRA_KEY_BOOT_SERVICE_MODE, i).commit();
    }

    private void c(Intent intent) {
        int iA = ba.a(this.f517a).a(ho.ServiceBootMode.a(), hk.START.a());
        int iA2 = a();
        boolean z = iA == hk.BIND.a() && b;
        int iA3 = (z ? hk.BIND : hk.START).a();
        if (iA3 != iA2) {
            m272a(iA3);
        }
        if (z) {
            d(intent);
        } else {
            b(intent);
        }
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    private boolean m265c() {
        try {
            PackageInfo packageInfo = this.f517a.getPackageManager().getPackageInfo("com.xiaomi.xmsf", 4);
            if (packageInfo == null) {
                return false;
            }
            return packageInfo.versionCode >= 105;
        } catch (Throwable unused) {
            return false;
        }
    }

    private Intent d() {
        Intent intent = new Intent();
        String packageName = this.f517a.getPackageName();
        intent.setPackage("com.xiaomi.xmsf");
        intent.setClassName("com.xiaomi.xmsf", m263a());
        intent.putExtra("mipush_app_package", packageName);
        h();
        return intent;
    }

    private synchronized void d(Intent intent) {
        if (this.c) {
            Message messageA = a(intent);
            if (this.f523a.size() >= 50) {
                this.f523a.remove(0);
            }
            this.f523a.add(messageA);
            return;
        }
        if (this.f520a == null) {
            this.f517a.bindService(intent, new as(this), 1);
            this.c = true;
            this.f523a.clear();
            this.f523a.add(a(intent));
        } else {
            try {
                this.f520a.send(a(intent));
            } catch (RemoteException unused) {
                this.f520a = null;
                this.c = false;
            }
        }
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    private boolean m266d() {
        if (m271a()) {
            try {
                return this.f517a.getPackageManager().getPackageInfo("com.xiaomi.xmsf", 4).versionCode >= 108;
            } catch (Exception unused) {
            }
        }
        return true;
    }

    private Intent e() {
        Intent intent = new Intent();
        String packageName = this.f517a.getPackageName();
        i();
        intent.setComponent(new ComponentName(this.f517a, "com.xiaomi.push.service.XMPushService"));
        intent.putExtra("mipush_app_package", packageName);
        return intent;
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    private boolean m267e() {
        String packageName = this.f517a.getPackageName();
        return packageName.contains("miui") || packageName.contains(AgooConstants.MESSAGE_SYSTEM_SOURCE_XIAOMI) || (this.f517a.getApplicationInfo().flags & 1) != 0;
    }

    private void g() {
        this.f516a = SystemClock.elapsedRealtime();
    }

    private void h() {
        try {
            PackageManager packageManager = this.f517a.getPackageManager();
            ComponentName componentName = new ComponentName(this.f517a, "com.xiaomi.push.service.XMPushService");
            if (packageManager.getComponentEnabledSetting(componentName) == 2) {
                return;
            }
            packageManager.setComponentEnabledSetting(componentName, 2, 1);
        } catch (Throwable unused) {
        }
    }

    private void i() {
        try {
            PackageManager packageManager = this.f517a.getPackageManager();
            ComponentName componentName = new ComponentName(this.f517a, "com.xiaomi.push.service.XMPushService");
            if (packageManager.getComponentEnabledSetting(componentName) == 1) {
                return;
            }
            packageManager.setComponentEnabledSetting(componentName, 1, 1);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public long m268a() {
        return this.f516a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m269a() {
        b(m260a());
    }

    public void a(int i) {
        a(i, 0);
    }

    void a(int i, int i2) {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.CLEAR_NOTIFICATION");
        intentM260a.putExtra(bk.B, this.f517a.getPackageName());
        intentM260a.putExtra(bk.C, i);
        intentM260a.putExtra(bk.D, i2);
        c(intentM260a);
    }

    void a(int i, String str) {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.thirdparty");
        intentM260a.putExtra("com.xiaomi.mipush.thirdparty_LEVEL", i);
        intentM260a.putExtra("com.xiaomi.mipush.thirdparty_DESC", str);
        b(intentM260a);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    void m270a(Intent intent) {
        intent.fillIn(m260a(), 24);
        c(intent);
    }

    public final void a(hn hnVar) {
        Intent intentM260a = m260a();
        byte[] bArrA = it.a(hnVar);
        if (bArrA == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("send TinyData failed, because tinyDataBytes is null.");
            return;
        }
        intentM260a.setAction("com.xiaomi.mipush.SEND_TINYDATA");
        intentM260a.putExtra("mipush_payload", bArrA);
        b(intentM260a);
    }

    public final void a(ij ijVar, boolean z) {
        eo.a(this.f517a.getApplicationContext()).a(this.f517a.getPackageName(), "E100003", ijVar.a(), AuthCode.StatusCode.WAITING_CONNECT, null);
        this.f518a = null;
        b.m278a(this.f517a).f531a = ijVar.a();
        Intent intentM260a = m260a();
        byte[] bArrA = it.a(ai.a(this.f517a, ijVar, hj.Registration));
        if (bArrA == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("register fail, because msgBytes is null.");
            return;
        }
        intentM260a.setAction("com.xiaomi.mipush.REGISTER_APP");
        intentM260a.putExtra("mipush_app_id", b.m278a(this.f517a).m279a());
        intentM260a.putExtra("mipush_payload", bArrA);
        intentM260a.putExtra("mipush_session", this.f522a);
        intentM260a.putExtra("mipush_env_chanage", z);
        intentM260a.putExtra("mipush_env_type", b.m278a(this.f517a).a());
        if (!bj.b(this.f517a) || !m274b()) {
            this.f518a = intentM260a;
        } else {
            g();
            c(intentM260a);
        }
    }

    public final void a(ip ipVar) {
        byte[] bArrA = it.a(ai.a(this.f517a, ipVar, hj.UnRegistration));
        if (bArrA == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("unregister fail, because msgBytes is null.");
            return;
        }
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.UNREGISTER_APP");
        intentM260a.putExtra("mipush_app_id", b.m278a(this.f517a).m279a());
        intentM260a.putExtra("mipush_payload", bArrA);
        c(intentM260a);
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, hw hwVar) {
        a(t, hjVar, !hjVar.equals(hj.Registration), hwVar);
    }

    public <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z) {
        a aVar = new a();
        aVar.f525a = t;
        aVar.a = hjVar;
        aVar.f526a = z;
        synchronized (f515a) {
            f515a.add(aVar);
            if (f515a.size() > 10) {
                f515a.remove(0);
            }
        }
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, hw hwVar) {
        a(t, hjVar, z, true, hwVar, true);
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, hw hwVar, boolean z2) {
        a(t, hjVar, z, true, hwVar, z2);
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, boolean z2, hw hwVar, boolean z3) {
        a(t, hjVar, z, z2, hwVar, z3, this.f517a.getPackageName(), b.m278a(this.f517a).m279a());
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, boolean z2, hw hwVar, boolean z3, String str, String str2) {
        a(t, hjVar, z, z2, hwVar, z3, str, str2, true);
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, boolean z2, hw hwVar, boolean z3, String str, String str2, boolean z4) {
        a(t, hjVar, z, z2, hwVar, z3, str, str2, z4, true);
    }

    public final <T extends iu<T, ?>> void a(T t, hj hjVar, boolean z, boolean z2, hw hwVar, boolean z3, String str, String str2, boolean z4, boolean z5) {
        if (z5 && !b.m278a(this.f517a).m287c()) {
            if (z2) {
                a(t, hjVar, z);
                return;
            } else {
                com.xiaomi.channel.commonutils.logger.b.m235a("drop the message before initialization.");
                return;
            }
        }
        Cif cifA = z4 ? ai.a(this.f517a, t, hjVar, z, str, str2) : ai.b(this.f517a, t, hjVar, z, str, str2);
        if (hwVar != null) {
            cifA.a(hwVar);
        }
        byte[] bArrA = it.a(cifA);
        if (bArrA == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("send message fail, because msgBytes is null.");
            return;
        }
        db.a(this.f517a.getPackageName(), this.f517a, t, hjVar, bArrA.length);
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.SEND_MESSAGE");
        intentM260a.putExtra("mipush_payload", bArrA);
        intentM260a.putExtra("com.xiaomi.mipush.MESSAGE_CACHE", z3);
        c(intentM260a);
    }

    public final void a(String str, au auVar, e eVar) {
        af.a(this.f517a).a(auVar, "syncing");
        a(str, auVar, false, i.m297a(this.f517a, eVar));
    }

    public void a(String str, String str2) {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.CLEAR_NOTIFICATION");
        intentM260a.putExtra(bk.B, this.f517a.getPackageName());
        intentM260a.putExtra(bk.H, str);
        intentM260a.putExtra(bk.I, str2);
        c(intentM260a);
    }

    public final void a(boolean z) {
        a(z, (String) null);
    }

    public final void a(boolean z, String str) {
        au auVar;
        if (z) {
            af.a(this.f517a).a(au.DISABLE_PUSH, "syncing");
            af.a(this.f517a).a(au.ENABLE_PUSH, "");
            auVar = au.DISABLE_PUSH;
        } else {
            af.a(this.f517a).a(au.ENABLE_PUSH, "syncing");
            af.a(this.f517a).a(au.DISABLE_PUSH, "");
            auVar = au.ENABLE_PUSH;
        }
        a(str, auVar, true, (HashMap<String, String>) null);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m271a() {
        return this.f524a && 1 == b.m278a(this.f517a).a();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m272a(int i) {
        if (!b.m278a(this.f517a).m285b()) {
            return false;
        }
        c(i);
        ii iiVar = new ii();
        iiVar.a(bd.a());
        iiVar.b(b.m278a(this.f517a).m279a());
        iiVar.d(this.f517a.getPackageName());
        iiVar.c(ht.ClientABTest.f966a);
        iiVar.f1105a = new HashMap();
        iiVar.f1105a.put("boot_mode", i + "");
        a(this.f517a).a(iiVar, hj.Notification, false, (hw) null);
        return true;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public final void m273b() {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.DISABLE_PUSH");
        c(intentM260a);
    }

    public void b(int i) {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.SET_NOTIFICATION_TYPE");
        intentM260a.putExtra(bk.B, this.f517a.getPackageName());
        intentM260a.putExtra(bk.E, i);
        intentM260a.putExtra(bk.G, bo.b(this.f517a.getPackageName() + i));
        c(intentM260a);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m274b() {
        if (!m271a() || !m267e()) {
            return true;
        }
        if (this.f521a == null) {
            Integer numValueOf = Integer.valueOf(bn.a(this.f517a).a());
            this.f521a = numValueOf;
            if (numValueOf.intValue() == 0) {
                this.f517a.getContentResolver().registerContentObserver(bn.a(this.f517a).m851a(), false, new ar(this, new Handler(Looper.getMainLooper())));
            }
        }
        return this.f521a.intValue() != 0;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public void m275c() {
        if (this.f518a != null) {
            g();
            c(this.f518a);
            this.f518a = null;
        }
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public void m276d() {
        synchronized (f515a) {
            boolean z = Thread.currentThread() == Looper.getMainLooper().getThread();
            for (a aVar : f515a) {
                a(aVar.f525a, aVar.a, aVar.f526a, false, null, true);
                if (!z) {
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException unused) {
                    }
                }
            }
            f515a.clear();
        }
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    public void m277e() {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.CLEAR_HEADSUPNOTIFICATION");
        Application application = (Application) com.xiaomi.push.bk.a("android.app.ActivityThread", "currentApplication", new Object[0]);
        String packageName = (application == null || application.getApplicationContext() == null) ? null : application.getApplicationContext().getPackageName();
        String packageName2 = this.f517a.getPackageName();
        if (TextUtils.isEmpty(packageName) || packageName.equals(packageName2)) {
            packageName = packageName2;
        } else {
            com.xiaomi.channel.commonutils.logger.b.m235a("application package name: " + packageName + ", not equals context package name: " + packageName2);
        }
        intentM260a.putExtra(bk.B, packageName);
        c(intentM260a);
    }

    public void f() {
        Intent intentM260a = m260a();
        intentM260a.setAction("com.xiaomi.mipush.SET_NOTIFICATION_TYPE");
        intentM260a.putExtra(bk.B, this.f517a.getPackageName());
        intentM260a.putExtra(bk.G, bo.b(this.f517a.getPackageName()));
        c(intentM260a);
    }
}
