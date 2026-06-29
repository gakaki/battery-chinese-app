package com.xiaomi.push.service;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.os.Build;
import android.service.notification.StatusBarNotification;
import android.text.TextUtils;
import com.taobao.accs.AccsClientConfig;
import com.xiaomi.push.ho;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes2.dex */
public class ax {
    private static Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static Object f1373a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static WeakHashMap<Integer, ax> f1374a = new WeakHashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static boolean f1375a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f1376a;
    private String b;

    private ax(String str) {
        this.f1376a = str;
    }

    private static int a(String str) {
        if (Build.VERSION.SDK_INT < 24) {
            return -1;
        }
        try {
            return a.getPackageManager().getPackageUid(str, 0);
        } catch (Exception unused) {
            return -1;
        }
    }

    private static NotificationManager a() {
        return (NotificationManager) a.getSystemService("notification");
    }

    public static ax a(Context context, String str) {
        a(context);
        int iHashCode = str.hashCode();
        ax axVar = f1374a.get(Integer.valueOf(iHashCode));
        if (axVar != null) {
            return axVar;
        }
        ax axVar2 = new ax(str);
        f1374a.put(Integer.valueOf(iHashCode), axVar2);
        return axVar2;
    }

    private static <T> T a(Object obj) {
        if (obj == null) {
            return null;
        }
        try {
            return (T) obj.getClass().getMethod("getList", new Class[0]).invoke(obj, new Object[0]);
        } catch (Exception unused) {
            return null;
        }
    }

    private static Object a(List list) {
        return Class.forName("android.content.pm.ParceledListSlice").getConstructor(List.class).newInstance(list);
    }

    public static String a(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        String strA = a("mipush|%s|%s", str2, "");
        return str.startsWith(strA) ? a("mipush_%s_%s", str2, str.replace(strA, "")) : str;
    }

    private static String a(String str, String str2, String str3) {
        return TextUtils.isEmpty(str) ? "" : String.format(str, str2, str3);
    }

    private static void a(Context context) {
        if (a == null) {
            a = context.getApplicationContext();
            NotificationManager notificationManagerA = a();
            Boolean bool = (Boolean) com.xiaomi.push.bk.a((Object) notificationManagerA, "isSystemConditionProviderEnabled", "xmsf_fake_condition_provider_path");
            m828a("fwk is support.init:" + bool);
            boolean zBooleanValue = bool != null ? bool.booleanValue() : false;
            f1375a = zBooleanValue;
            if (zBooleanValue) {
                f1373a = com.xiaomi.push.bk.a((Object) notificationManagerA, "getService", new Object[0]);
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    static void m828a(String str) {
        com.xiaomi.channel.commonutils.logger.b.m235a("NMHelper:" + str);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static boolean m829a() {
        if (com.xiaomi.push.m.m767a() && ba.a(a).a(ho.NotificationBelongToAppSwitch.a(), true)) {
            return f1375a;
        }
        return false;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m830a(Context context) {
        a(context);
        return m829a();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private StatusBarNotification[] m831a() {
        if (!com.xiaomi.push.m.m768a(m833a())) {
            return null;
        }
        try {
            Object objA = com.xiaomi.push.bk.a(f1373a, "getActiveNotifications", m833a().getPackageName());
            if (objA instanceof StatusBarNotification[]) {
                return (StatusBarNotification[]) objA;
            }
            return null;
        } catch (Throwable th) {
            m828a("getAllNotifications error " + th);
            return null;
        }
    }

    private String b(String str) {
        return a(m829a() ? "mipush|%s|%s" : "mipush_%s_%s", this.f1376a, str);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public NotificationChannel m832a(String str) {
        NotificationChannel notificationChannel = null;
        try {
            if (m829a()) {
                List<NotificationChannel> listM836a = m836a();
                if (listM836a != null) {
                    Iterator<NotificationChannel> it = listM836a.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            NotificationChannel next = it.next();
                            if (str.equals(next.getId())) {
                                notificationChannel = next;
                                break;
                            }
                        }
                    }
                }
            } else {
                notificationChannel = a().getNotificationChannel(str);
            }
            break;
        } catch (Exception e) {
            m828a("getNotificationChannel error" + e);
        }
        return notificationChannel;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Context m833a() {
        return a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m834a() {
        return this.f1376a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m835a(String str) {
        return TextUtils.isEmpty(str) ? b() : com.xiaomi.push.m.m768a(m833a()) ? b(str) : str;
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    List<NotificationChannel> m836a() {
        String str;
        String str2 = this.f1376a;
        List<NotificationChannel> notificationChannels = null;
        try {
            if (m829a()) {
                int iA = a(str2);
                if (iA != -1) {
                    Object obj = f1373a;
                    Object[] objArr = {str2, Integer.valueOf(iA), false};
                    str = "mipush|%s|%s";
                    notificationChannels = (List) a(com.xiaomi.push.bk.a(obj, "getNotificationChannelsForPackage", objArr));
                } else {
                    str = null;
                }
            } else {
                notificationChannels = a().getNotificationChannels();
                str = "mipush_%s_%s";
            }
            if (!com.xiaomi.push.m.m767a() || notificationChannels == null) {
                return notificationChannels;
            }
            ArrayList arrayList = new ArrayList();
            String strA = a(str, str2, "");
            for (NotificationChannel notificationChannel : notificationChannels) {
                if (notificationChannel.getId().startsWith(strA)) {
                    arrayList.add(notificationChannel);
                }
            }
            return arrayList;
        } catch (Exception e) {
            m828a("getNotificationChannels error " + e);
            return notificationChannels;
        }
    }

    public void a(int i) {
        String str = this.f1376a;
        try {
            if (!m829a()) {
                a().cancel(i);
                return;
            }
            int iA = com.xiaomi.push.j.a();
            String packageName = m833a().getPackageName();
            if (Build.VERSION.SDK_INT >= 30) {
                com.xiaomi.push.bk.b(f1373a, "cancelNotificationWithTag", str, packageName, null, Integer.valueOf(i), Integer.valueOf(iA));
            } else {
                com.xiaomi.push.bk.b(f1373a, "cancelNotificationWithTag", str, null, Integer.valueOf(i), Integer.valueOf(iA));
            }
            m828a("cancel succ:" + i);
        } catch (Exception e) {
            m828a("cancel error" + e);
        }
    }

    public void a(int i, Notification notification) {
        String str = this.f1376a;
        NotificationManager notificationManagerA = a();
        try {
            int i2 = Build.VERSION.SDK_INT;
            if (m829a()) {
                if (i2 >= 19) {
                    notification.extras.putString("xmsf_target_package", str);
                }
                if (i2 >= 29) {
                    notificationManagerA.notifyAsPackage(str, null, i, notification);
                    return;
                }
            }
            notificationManagerA.notify(i, notification);
        } catch (Exception unused) {
        }
    }

    void a(NotificationChannel notificationChannel) {
        String str = this.f1376a;
        try {
            if (m829a()) {
                int iA = a(str);
                if (iA != -1) {
                    com.xiaomi.push.bk.b(f1373a, "createNotificationChannelsForPackage", str, Integer.valueOf(iA), a(Arrays.asList(notificationChannel)));
                }
            } else {
                a().createNotificationChannel(notificationChannel);
            }
        } catch (Exception e) {
            m828a("createNotificationChannel error" + e);
        }
    }

    void a(NotificationChannel notificationChannel, boolean z) {
        String str = this.f1376a;
        try {
            if (z) {
                int iA = a(str);
                if (iA != -1) {
                    com.xiaomi.push.bk.b(f1373a, "updateNotificationChannelForPackage", str, Integer.valueOf(iA), notificationChannel);
                }
            } else {
                a(notificationChannel);
            }
        } catch (Exception e) {
            m828a("updateNotificationChannel error " + e);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m837a(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return str.startsWith(b(""));
    }

    String b() {
        if (TextUtils.isEmpty(this.b)) {
            this.b = b(AccsClientConfig.DEFAULT_CONFIGTAG);
        }
        return this.b;
    }

    String b(String str, String str2) {
        return m829a() ? str : str2;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public List<StatusBarNotification> m838b() {
        String str = this.f1376a;
        NotificationManager notificationManagerA = a();
        ArrayList arrayList = null;
        try {
            if (m829a()) {
                int iA = com.xiaomi.push.j.a();
                if (iA != -1) {
                    return (List) a(com.xiaomi.push.bk.a(f1373a, "getAppActiveNotifications", str, Integer.valueOf(iA)));
                }
                return null;
            }
            StatusBarNotification[] activeNotifications = Build.VERSION.SDK_INT >= 23 ? notificationManagerA.getActiveNotifications() : m831a();
            boolean zM767a = com.xiaomi.push.m.m767a();
            if (activeNotifications == null || activeNotifications.length <= 0) {
                return null;
            }
            ArrayList arrayList2 = new ArrayList();
            try {
                for (StatusBarNotification statusBarNotification : activeNotifications) {
                    if (!zM767a || str.equals(ay.c(statusBarNotification.getNotification()))) {
                        arrayList2.add(statusBarNotification);
                    }
                }
                return arrayList2;
            } catch (Throwable th) {
                th = th;
                arrayList = arrayList2;
                m828a("getActiveNotifications error " + th);
                return arrayList;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public String toString() {
        return "NotificationManagerHelper{" + this.f1376a + "}";
    }
}
