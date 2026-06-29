package com.xiaomi.push.service;

import android.app.Notification;
import android.app.NotificationChannel;
import android.content.Context;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;
import android.text.TextUtils;
import com.xiaomi.push.ho;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
class au {
    private static au a = new au();

    private class a {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        List<b> f1368a;
        List<b> b;

        private a() {
            this.f1368a = new ArrayList();
            this.b = new ArrayList();
        }
    }

    private class b {
        int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        Notification f1369a;

        public b(int i, Notification notification) {
            this.a = i;
            this.f1369a = notification;
        }

        public String toString() {
            return "id:" + this.a;
        }
    }

    private au() {
    }

    private int a(String str, String str2) {
        return ("GroupSummary" + str + str2).hashCode();
    }

    public static au a() {
        return a;
    }

    private String a(Notification notification) {
        if (notification == null || notification.extras == null) {
            return null;
        }
        return notification.extras.getString("push_src_group_name");
    }

    private List<StatusBarNotification> a(ax axVar) {
        List<StatusBarNotification> listM838b = axVar != null ? axVar.m838b() : null;
        if (listM838b == null || listM838b.size() == 0) {
            return null;
        }
        return listM838b;
    }

    private void a(Context context, int i, Notification notification, boolean z) {
        String str;
        String strC = ay.c(notification);
        if (TextUtils.isEmpty(strC)) {
            str = "group auto not extract pkg from notification:" + i;
        } else {
            List<StatusBarNotification> listA = a(ax.a(context, strC));
            if (listA != null) {
                String strB = b(notification);
                HashMap map = new HashMap();
                for (StatusBarNotification statusBarNotification : listA) {
                    if (statusBarNotification.getNotification() != null && statusBarNotification.getId() != i) {
                        a(map, statusBarNotification);
                    }
                }
                for (Map.Entry<String, a> entry : map.entrySet()) {
                    String key = entry.getKey();
                    if (!TextUtils.isEmpty(key)) {
                        a value = entry.getValue();
                        if (z && key.equals(strB) && !m827b(notification)) {
                            (m826a(notification) ? value.b : value.f1368a).add(new b(i, notification));
                        }
                        int size = value.f1368a.size();
                        if (value.b.size() <= 0) {
                            if (z && size >= 2) {
                                a(context, strC, key, value.f1368a.get(0).f1369a);
                            }
                        } else if (size <= 0) {
                            a(context, strC, key);
                        }
                    }
                }
                return;
            }
            str = "group auto not get notifications";
        }
        com.xiaomi.channel.commonutils.logger.b.m235a(str);
    }

    private void a(Context context, String str, String str2) {
        com.xiaomi.channel.commonutils.logger.b.b("group cancel summary:" + str2);
        ax.a(context, str).a(a(str, str2));
    }

    private void a(Context context, String str, String str2, Notification notification) {
        Notification.Builder defaults;
        try {
            if (TextUtils.isEmpty(str2)) {
                com.xiaomi.channel.commonutils.logger.b.m235a("group show summary group is null");
                return;
            }
            int iA = ay.a(context, str);
            if (iA == 0) {
                com.xiaomi.channel.commonutils.logger.b.m235a("group show summary not get icon from " + str);
                return;
            }
            ax axVarA = ax.a(context, str);
            if (Build.VERSION.SDK_INT >= 26) {
                String strB = axVarA.b(notification.getChannelId(), "groupSummary");
                NotificationChannel notificationChannelM832a = axVarA.m832a(strB);
                if ("groupSummary".equals(strB) && notificationChannelM832a == null) {
                    axVarA.a(new NotificationChannel(strB, "group_summary", 3));
                }
                defaults = new Notification.Builder(context, strB);
            } else {
                defaults = new Notification.Builder(context).setPriority(0).setDefaults(-1);
            }
            ay.a(defaults, true);
            Notification notificationBuild = defaults.setContentTitle("GroupSummary").setContentText("GroupSummary").setSmallIcon(Icon.createWithResource(str, iA)).setAutoCancel(true).setGroup(str2).setGroupSummary(true).build();
            if (!com.xiaomi.push.m.m772c() && "com.xiaomi.xmsf".equals(context.getPackageName())) {
                ay.m839a(notificationBuild, str);
            }
            int iA2 = a(str, str2);
            axVarA.a(iA2, notificationBuild);
            com.xiaomi.channel.commonutils.logger.b.b("group show summary notify:" + iA2);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("group show summary error " + e);
        }
    }

    private void a(Map<String, a> map, StatusBarNotification statusBarNotification) {
        String strB = b(statusBarNotification.getNotification());
        a aVar = map.get(strB);
        if (aVar == null) {
            aVar = new a();
            map.put(strB, aVar);
        }
        (m826a(statusBarNotification.getNotification()) ? aVar.b : aVar.f1368a).add(new b(statusBarNotification.getId(), statusBarNotification.getNotification()));
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private boolean m825a() {
        return Build.VERSION.SDK_INT >= 24;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private boolean m826a(Notification notification) {
        if (notification == null) {
            return false;
        }
        Object objA = com.xiaomi.push.bk.a((Object) notification, "isGroupSummary", (Object[]) null);
        if (objA instanceof Boolean) {
            return ((Boolean) objA).booleanValue();
        }
        return false;
    }

    private boolean a(Context context) {
        if (b(context) && ax.m830a(context)) {
            return ba.a(context).a(ho.LatestNotificationNotIntoGroupSwitch.a(), false);
        }
        return false;
    }

    private String b(Notification notification) {
        if (notification == null) {
            return null;
        }
        return m827b(notification) ? a(notification) : notification.getGroup();
    }

    private void b(Context context, int i, Notification notification) {
        String str;
        String strC = ay.c(notification);
        if (TextUtils.isEmpty(strC)) {
            str = "group restore not extract pkg from notification:" + i;
        } else {
            ax axVarA = ax.a(context, strC);
            List<StatusBarNotification> listA = a(axVarA);
            if (listA != null) {
                for (StatusBarNotification statusBarNotification : listA) {
                    Notification notification2 = statusBarNotification.getNotification();
                    if (notification2 != null && m827b(notification2) && statusBarNotification.getId() != i) {
                        Notification.Builder builderRecoverBuilder = Notification.Builder.recoverBuilder(context, statusBarNotification.getNotification());
                        builderRecoverBuilder.setGroup(a(notification2));
                        ay.a(builderRecoverBuilder, m826a(notification2));
                        axVarA.a(statusBarNotification.getId(), builderRecoverBuilder.build());
                        com.xiaomi.channel.commonutils.logger.b.b("group restore notification:" + statusBarNotification.getId());
                    }
                }
                return;
            }
            str = "group restore not get notifications";
        }
        com.xiaomi.channel.commonutils.logger.b.m235a(str);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    private boolean m827b(Notification notification) {
        if (notification == null || notification.getGroup() == null || notification.extras == null) {
            return false;
        }
        long j = notification.extras.getLong("push_src_group_time");
        return notification.getGroup().equals(String.format("pushmask_%s_%s", Long.valueOf(j), a(notification)));
    }

    private boolean b(Context context) {
        return ba.a(context).a(ho.NotificationAutoGroupSwitch.a(), true);
    }

    public String a(Context context, Notification.Builder builder, String str) {
        if (!m825a() || !a(context)) {
            return str;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        Bundle extras = builder.getExtras();
        extras.putString("push_src_group_name", str);
        extras.putLong("push_src_group_time", jCurrentTimeMillis);
        return String.format("pushmask_%s_%s", Long.valueOf(jCurrentTimeMillis), str);
    }

    public void a(Context context, int i, Notification notification) {
        if (m825a()) {
            if (a(context)) {
                try {
                    b(context, i, notification);
                } catch (Exception e) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("group notify handle restore error " + e);
                }
            }
            if (b(context)) {
                try {
                    a(context, i, notification, true);
                } catch (Exception e2) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("group notify handle auto error " + e2);
                }
            }
        }
    }
}
