package com.xiaomi.push.service;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.text.TextUtils;
import anetwork.channel.util.RequestConstant;
import com.xiaomi.push.Cif;
import com.xiaomi.push.eo;
import com.xiaomi.push.fl;
import com.xiaomi.push.gh;
import com.xiaomi.push.gk;
import com.xiaomi.push.gm;
import com.xiaomi.push.gn;
import com.xiaomi.push.hb;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.hw;
import com.xiaomi.push.hz;
import com.xiaomi.push.ii;
import com.xiaomi.push.it;
import com.xiaomi.push.service.al;
import com.xiaomi.push.service.bg;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class y {
    public static Intent a(byte[] bArr, long j) {
        Cif cifA = a(bArr);
        if (cifA == null) {
            return null;
        }
        Intent intent = new Intent("com.xiaomi.mipush.RECEIVE_MESSAGE");
        intent.putExtra("mipush_payload", bArr);
        intent.putExtra("mrt", Long.toString(j));
        intent.setPackage(cifA.f1093b);
        return intent;
    }

    public static Cif a(Context context, Cif cif) {
        return a(context, cif, (Map<String, String>) null);
    }

    public static Cif a(Context context, Cif cif, Map<String, String> map) {
        hz hzVar = new hz();
        hzVar.b(cif.m672a());
        hw hwVarM671a = cif.m671a();
        if (hwVarM671a != null) {
            hzVar.a(hwVarM671a.m637a());
            hzVar.a(hwVarM671a.m635a());
            if (!TextUtils.isEmpty(hwVarM671a.m642b())) {
                hzVar.c(hwVarM671a.m642b());
            }
        }
        hzVar.a(it.a(context, cif));
        Cif cifA = ah.a(cif.b(), cif.m672a(), hzVar, hj.AckMessage);
        hw hwVarM671a2 = cif.m671a();
        if (hwVarM671a2 != null) {
            hwVarM671a2 = br.a(hwVarM671a2.m636a());
        }
        hwVarM671a2.a("mat", Long.toString(System.currentTimeMillis()));
        if (map != null) {
            try {
                if (map.size() > 0) {
                    for (String str : map.keySet()) {
                        hwVarM671a2.a(str, map.get(str));
                    }
                }
            } catch (Throwable unused) {
            }
        }
        cifA.a(hwVarM671a2);
        return cifA;
    }

    public static Cif a(byte[] bArr) {
        Cif cif = new Cif();
        try {
            it.a(cif, bArr);
            return cif;
        } catch (Throwable th) {
            com.xiaomi.channel.commonutils.logger.b.a(th);
            return null;
        }
    }

    public static void a(Context context, Cif cif, byte[] bArr) {
        try {
            al.a(cif);
            cif.m671a();
            al.c cVarM812a = al.m812a(context, cif, bArr);
            if (cVarM812a.a > 0 && !TextUtils.isEmpty(cVarM812a.f1356a)) {
                hb.a(context, cVarM812a.f1356a, cVarM812a.a, true, false, System.currentTimeMillis());
            }
            if (!com.xiaomi.push.m.m768a(context) || !ag.a(context, cif, cVarM812a.f1357a)) {
                b(context, cif, bArr);
            } else {
                ag.m807a(context, cif);
                com.xiaomi.channel.commonutils.logger.b.m235a("consume this broadcast by tts");
            }
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("notify push msg error " + e);
            e.printStackTrace();
        }
    }

    private static void a(XMPushService xMPushService, Cif cif) {
        xMPushService.a(new z(4, xMPushService, cif));
    }

    private static void a(XMPushService xMPushService, Cif cif, ii iiVar) {
        xMPushService.a(new af(4, iiVar, cif, xMPushService));
    }

    private static void a(XMPushService xMPushService, Cif cif, String str) {
        xMPushService.a(new ad(4, xMPushService, cif, str));
    }

    private static void a(XMPushService xMPushService, Cif cif, String str, String str2) {
        xMPushService.a(new ae(4, xMPushService, cif, str, str2));
    }

    /* JADX WARN: Removed duplicated region for block: B:149:0x042a  */
    /* JADX WARN: Removed duplicated region for block: B:151:0x042d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(com.xiaomi.push.service.XMPushService r19, java.lang.String r20, byte[] r21, android.content.Intent r22) {
        /*
            Method dump skipped, instruction units count: 1211
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.service.y.a(com.xiaomi.push.service.XMPushService, java.lang.String, byte[], android.content.Intent):void");
    }

    private static void a(XMPushService xMPushService, byte[] bArr, long j) {
        Map<String, String> mapM638a;
        Cif cifA = a(bArr);
        if (cifA == null) {
            return;
        }
        if (TextUtils.isEmpty(cifA.f1093b)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("receive a mipush message without package name");
            return;
        }
        Long lValueOf = Long.valueOf(System.currentTimeMillis());
        Intent intentA = a(bArr, lValueOf.longValue());
        String strA = al.a(cifA);
        hb.a(xMPushService, strA, j, true, true, System.currentTimeMillis());
        hw hwVarM671a = cifA.m671a();
        if (hwVarM671a != null && hwVarM671a.m637a() != null) {
            com.xiaomi.channel.commonutils.logger.b.e(String.format("receive a message. appid=%1$s, msgid= %2$s, action=%3$s", cifA.m672a(), bd.a(hwVarM671a.m637a()), cifA.a()));
        }
        if (hwVarM671a != null) {
            hwVarM671a.a("mrt", Long.toString(lValueOf.longValue()));
        }
        String strM637a = "";
        if (hj.SendMessage == cifA.a() && v.a(xMPushService).m891a(cifA.f1093b) && !al.m816a(cifA)) {
            if (hwVarM671a != null) {
                strM637a = hwVarM671a.m637a();
                if (al.e(cifA)) {
                    eo.a(xMPushService.getApplicationContext()).a(cifA.b(), al.b(cifA), strM637a, "1");
                }
            }
            com.xiaomi.channel.commonutils.logger.b.m235a("Drop a message for unregistered, msgid=" + strM637a);
            a(xMPushService, cifA, cifA.f1093b);
            return;
        }
        if (hj.SendMessage == cifA.a() && v.a(xMPushService).m893c(cifA.f1093b) && !al.m816a(cifA)) {
            if (hwVarM671a != null) {
                strM637a = hwVarM671a.m637a();
                if (al.e(cifA)) {
                    eo.a(xMPushService.getApplicationContext()).a(cifA.b(), al.b(cifA), strM637a, "2");
                }
            }
            com.xiaomi.channel.commonutils.logger.b.m235a("Drop a message for push closed, msgid=" + strM637a);
            a(xMPushService, cifA, cifA.f1093b);
            return;
        }
        if (hj.SendMessage == cifA.a() && !TextUtils.equals(xMPushService.getPackageName(), "com.xiaomi.xmsf") && !TextUtils.equals(xMPushService.getPackageName(), cifA.f1093b)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Receive a message with wrong package name, expect " + xMPushService.getPackageName() + ", received " + cifA.f1093b);
            a(xMPushService, cifA, "unmatched_package", "package should be " + xMPushService.getPackageName() + ", but got " + cifA.f1093b);
            if (hwVarM671a == null || !al.e(cifA)) {
                return;
            }
            eo.a(xMPushService.getApplicationContext()).a(cifA.b(), al.b(cifA), hwVarM671a.m637a(), "3");
            return;
        }
        if (hj.SendMessage != cifA.a() || com.xiaomi.push.j.a() != 999 || !com.xiaomi.push.j.a(xMPushService, strA)) {
            if (hwVarM671a == null || (mapM638a = hwVarM671a.m638a()) == null || !mapM638a.containsKey("hide") || !RequestConstant.TRUE.equalsIgnoreCase(mapM638a.get("hide"))) {
                a(xMPushService, strA, bArr, intentA);
                return;
            } else {
                b(xMPushService, cifA);
                return;
            }
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("Receive the uninstalled dual app message");
        try {
            ah.a(xMPushService, ah.a(strA, cifA.m672a()));
            com.xiaomi.channel.commonutils.logger.b.m235a("uninstall " + strA + " msg sent");
        } catch (gh e) {
            com.xiaomi.channel.commonutils.logger.b.d("Fail to send Message: " + e.getMessage());
            xMPushService.a(10, e);
        }
        al.m813a((Context) xMPushService, strA);
    }

    private static boolean a(Context context, Intent intent) {
        try {
            List<ResolveInfo> listQueryBroadcastReceivers = context.getPackageManager().queryBroadcastReceivers(intent, 32);
            if (listQueryBroadcastReceivers != null) {
                if (!listQueryBroadcastReceivers.isEmpty()) {
                    return true;
                }
            }
            return false;
        } catch (Exception unused) {
            return true;
        }
    }

    private static boolean a(Context context, String str) {
        Intent intent = new Intent("com.xiaomi.mipush.miui.CLICK_MESSAGE");
        intent.setPackage(str);
        Intent intent2 = new Intent("com.xiaomi.mipush.miui.RECEIVE_MESSAGE");
        intent2.setPackage(str);
        PackageManager packageManager = context.getPackageManager();
        try {
            List<ResolveInfo> listQueryBroadcastReceivers = packageManager.queryBroadcastReceivers(intent2, 32);
            List<ResolveInfo> listQueryIntentServices = packageManager.queryIntentServices(intent, 32);
            if (listQueryBroadcastReceivers.isEmpty()) {
                if (listQueryIntentServices.isEmpty()) {
                    return false;
                }
            }
            return true;
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            return false;
        }
    }

    public static boolean a(Context context, String str, byte[] bArr) {
        if (!com.xiaomi.push.h.m592a(context, str)) {
            return false;
        }
        Intent intent = new Intent("com.xiaomi.mipush.MESSAGE_ARRIVED");
        intent.putExtra("mipush_payload", bArr);
        intent.setPackage(str);
        try {
            if (context.getPackageManager().queryBroadcastReceivers(intent, 0).isEmpty()) {
                return false;
            }
            com.xiaomi.channel.commonutils.logger.b.m235a("broadcast message arrived.");
            context.sendBroadcast(intent, ah.a(str));
            return true;
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("meet error when broadcast message arrived. " + e);
            return false;
        }
    }

    private static boolean a(Cif cif) {
        return "com.xiaomi.xmsf".equals(cif.f1093b) && cif.m671a() != null && cif.m671a().m638a() != null && cif.m671a().m638a().containsKey("miui_package_name");
    }

    private static boolean a(XMPushService xMPushService, String str, Cif cif, hw hwVar) {
        boolean z = true;
        if (hwVar != null && hwVar.m638a() != null && hwVar.m638a().containsKey("__check_alive") && hwVar.m638a().containsKey("__awake")) {
            ii iiVar = new ii();
            iiVar.b(cif.m672a());
            iiVar.d(str);
            iiVar.c(ht.AwakeSystemApp.f966a);
            iiVar.a(hwVar.m637a());
            iiVar.f1105a = new HashMap();
            boolean zM592a = com.xiaomi.push.h.m592a(xMPushService.getApplicationContext(), str);
            iiVar.f1105a.put("app_running", Boolean.toString(zM592a));
            if (!zM592a) {
                boolean z2 = Boolean.parseBoolean(hwVar.m638a().get("__awake"));
                iiVar.f1105a.put("awaked", Boolean.toString(z2));
                if (!z2) {
                    z = false;
                }
            }
            try {
                ah.a(xMPushService, ah.a(cif.b(), cif.m672a(), iiVar, hj.Notification));
            } catch (gh e) {
                com.xiaomi.channel.commonutils.logger.b.a(e);
            }
        }
        return z;
    }

    private static void b(Context context, Cif cif, byte[] bArr) {
        if (al.m816a(cif)) {
            return;
        }
        String strA = al.a(cif);
        if (TextUtils.isEmpty(strA) || a(context, strA, bArr)) {
            return;
        }
        eo.a(context).b(strA, al.b(cif), cif.m671a().m637a(), "1");
    }

    private static void b(XMPushService xMPushService, Cif cif) {
        xMPushService.a(new aa(4, xMPushService, cif));
    }

    private static boolean b(Cif cif) {
        Map<String, String> mapM638a = cif.m671a().m638a();
        return mapM638a != null && mapM638a.containsKey("notify_effect");
    }

    private static void c(XMPushService xMPushService, Cif cif) {
        xMPushService.a(new ab(4, xMPushService, cif));
    }

    private static boolean c(Cif cif) {
        if (cif.m671a() == null || cif.m671a().m638a() == null) {
            return false;
        }
        return "1".equals(cif.m671a().m638a().get("obslete_ads_message"));
    }

    private static void d(XMPushService xMPushService, Cif cif) {
        xMPushService.a(new ac(4, xMPushService, cif));
    }

    public void a(Context context, bg.b bVar, boolean z, int i, String str) {
        t tVarM887a;
        if (z || (tVarM887a = u.m887a(context)) == null || !"token-expired".equals(str)) {
            return;
        }
        u.a(context, tVarM887a.f, tVarM887a.d, tVarM887a.e);
    }

    public void a(XMPushService xMPushService, fl flVar, bg.b bVar) {
        try {
            a(xMPushService, flVar.m542a(bVar.h), flVar.c());
        } catch (IllegalArgumentException e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
        }
    }

    public void a(XMPushService xMPushService, gn gnVar, bg.b bVar) {
        if (!(gnVar instanceof gm)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("not a mipush message");
            return;
        }
        gm gmVar = (gm) gnVar;
        gk gkVarA = gmVar.a(com.umeng.analytics.pro.ak.aB);
        if (gkVarA != null) {
            try {
                a(xMPushService, bp.a(bp.a(bVar.h, gmVar.j()), gkVarA.c()), hb.a(gnVar.mo575a()));
            } catch (IllegalArgumentException e) {
                com.xiaomi.channel.commonutils.logger.b.a(e);
            }
        }
    }
}
