package com.xiaomi.mipush.sdk;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.text.TextUtils;
import anetwork.channel.util.RequestConstant;
import com.aliyun.ams.emas.push.AgooMessageReceiver;
import com.xiaomi.mipush.sdk.PushMessageHandler;
import com.xiaomi.push.Cif;
import com.xiaomi.push.bp;
import com.xiaomi.push.bx;
import com.xiaomi.push.eo;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.hv;
import com.xiaomi.push.hw;
import com.xiaomi.push.hx;
import com.xiaomi.push.hz;
import com.xiaomi.push.ia;
import com.xiaomi.push.ii;
import com.xiaomi.push.im;
import com.xiaomi.push.it;
import com.xiaomi.push.iu;
import com.xiaomi.push.iz;
import com.xiaomi.push.service.ay;
import com.xiaomi.push.service.br;
import com.xiaomi.push.w;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.TimeZone;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class am {
    private static am a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static Object f512a = new Object();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static Queue<String> f513a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f514a;

    private am(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f514a = applicationContext;
        if (applicationContext == null) {
            this.f514a = context;
        }
    }

    public static Intent a(Context context, String str, Map<String, String> map, int i) {
        return com.xiaomi.push.service.al.b(context, str, map, i);
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x016c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.xiaomi.mipush.sdk.PushMessageHandler.a a(com.xiaomi.push.Cif r21, boolean r22, byte[] r23, java.lang.String r24, int r25, android.content.Intent r26) {
        /*
            Method dump skipped, instruction units count: 2856
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.mipush.sdk.am.a(com.xiaomi.push.if, boolean, byte[], java.lang.String, int, android.content.Intent):com.xiaomi.mipush.sdk.PushMessageHandler$a");
    }

    private PushMessageHandler.a a(Cif cif, byte[] bArr) {
        String str;
        String str2 = null;
        try {
            iu iuVarA = ai.a(this.f514a, cif);
            if (iuVarA == null) {
                com.xiaomi.channel.commonutils.logger.b.d("message arrived: receiving an un-recognized message. " + cif.f1086a);
                return null;
            }
            hj hjVarA = cif.a();
            com.xiaomi.channel.commonutils.logger.b.m235a("message arrived: processing an arrived message, action=" + hjVarA);
            if (an.a[hjVarA.ordinal()] != 1) {
                return null;
            }
            if (cif.m679b()) {
                im imVar = (im) iuVarA;
                hv hvVarA = imVar.a();
                if (hvVarA != null) {
                    if (cif.f1087a != null && cif.f1087a.m638a() != null) {
                        str2 = cif.f1087a.f1001a.get("jobkey");
                    }
                    MiPushMessage miPushMessageGenerateMessage = PushMessageHelper.generateMessage(imVar, cif.m671a(), false);
                    miPushMessageGenerateMessage.setArrivedMessage(true);
                    com.xiaomi.channel.commonutils.logger.b.m235a("message arrived: receive a message, msgid=" + hvVarA.m629a() + ", jobkey=" + str2);
                    return miPushMessageGenerateMessage;
                }
                str = "message arrived: receive an empty message without push content, drop it";
            } else {
                str = "message arrived: receiving an un-encrypt message(SendMessage).";
            }
        } catch (u e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
            str = "message arrived: receive a message but decrypt failed. report when click.";
        } catch (iz e2) {
            com.xiaomi.channel.commonutils.logger.b.a(e2);
            str = "message arrived: receive a message which action string is not valid. is the reg expired?";
        }
        com.xiaomi.channel.commonutils.logger.b.d(str);
        return null;
    }

    public static am a(Context context) {
        if (a == null) {
            a = new am(context);
        }
        return a;
    }

    private void a() {
        SharedPreferences sharedPreferences = this.f514a.getSharedPreferences("mipush_extra", 0);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (Math.abs(jCurrentTimeMillis - sharedPreferences.getLong(Constants.SP_KEY_LAST_REINITIALIZE, 0L)) > 1800000) {
            MiPushClient.reInitialize(this.f514a, hx.PackageUnregistered);
            sharedPreferences.edit().putLong(Constants.SP_KEY_LAST_REINITIALIZE, jCurrentTimeMillis).commit();
        }
    }

    public static void a(Context context, String str) {
        synchronized (f512a) {
            f513a.remove(str);
            b.m278a(context);
            SharedPreferences sharedPreferencesA = b.a(context);
            String strA = bp.a(f513a, Constants.ACCEPT_TIME_SEPARATOR_SP);
            SharedPreferences.Editor editorEdit = sharedPreferencesA.edit();
            editorEdit.putString("pref_msg_ids", strA);
            com.xiaomi.push.t.a(editorEdit);
        }
    }

    private void a(ia iaVar) {
        String strA = iaVar.a();
        com.xiaomi.channel.commonutils.logger.b.b("receive ack " + strA);
        Map<String, String> mapM652a = iaVar.m652a();
        if (mapM652a != null) {
            String str = mapM652a.get("real_source");
            if (TextUtils.isEmpty(str)) {
                return;
            }
            com.xiaomi.channel.commonutils.logger.b.b("receive ack : messageId = " + strA + "  realSource = " + str);
            bx.a(this.f514a).a(strA, str, Boolean.valueOf(iaVar.f1044a == 0));
        }
    }

    private void a(Cif cif) {
        com.xiaomi.channel.commonutils.logger.b.m235a("receive a message but decrypt failed. report now.");
        ii iiVar = new ii(cif.m671a().f999a, false);
        iiVar.c(ht.DecryptMessageFail.f966a);
        iiVar.b(cif.m672a());
        iiVar.d(cif.f1093b);
        iiVar.f1105a = new HashMap();
        iiVar.f1105a.put("regid", MiPushClient.getRegId(this.f514a));
        ao.a(this.f514a).a(iiVar, hj.Notification, false, (hw) null);
    }

    private void a(ii iiVar) {
        ia iaVar = new ia();
        iaVar.c(ht.CancelPushMessageACK.f966a);
        iaVar.a(iiVar.m686a());
        iaVar.a(iiVar.a());
        iaVar.b(iiVar.b());
        iaVar.e(iiVar.c());
        iaVar.a(0L);
        iaVar.d("success clear push message.");
        ao.a(this.f514a).a(iaVar, hj.Notification, false, true, null, false, this.f514a.getPackageName(), b.m278a(this.f514a).m279a(), false);
    }

    private void a(im imVar, Cif cif) {
        hw hwVarM671a = cif.m671a();
        if (hwVarM671a != null) {
            hwVarM671a = br.a(hwVarM671a.m636a());
        }
        hz hzVar = new hz();
        hzVar.b(imVar.b());
        hzVar.a(imVar.m709a());
        hzVar.a(imVar.a().a());
        if (!TextUtils.isEmpty(imVar.c())) {
            hzVar.c(imVar.c());
        }
        if (!TextUtils.isEmpty(imVar.d())) {
            hzVar.d(imVar.d());
        }
        hzVar.a(it.a(this.f514a, cif));
        ao.a(this.f514a).a(hzVar, hj.AckMessage, hwVarM671a);
    }

    private void a(String str, long j, e eVar) {
        au auVarA = l.a(eVar);
        if (auVarA == null) {
            return;
        }
        if (j == 0) {
            synchronized (af.class) {
                if (af.a(this.f514a).m257a(str)) {
                    af.a(this.f514a).c(str);
                    if ("syncing".equals(af.a(this.f514a).a(auVarA))) {
                        af.a(this.f514a).a(auVarA, "synced");
                    }
                }
            }
            return;
        }
        if (!"syncing".equals(af.a(this.f514a).a(auVarA))) {
            af.a(this.f514a).c(str);
            return;
        }
        synchronized (af.class) {
            if (af.a(this.f514a).m257a(str)) {
                if (af.a(this.f514a).a(str) < 10) {
                    af.a(this.f514a).b(str);
                    ao.a(this.f514a).a(str, auVarA, eVar);
                } else {
                    af.a(this.f514a).c(str);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static boolean m258a(Context context, String str) {
        synchronized (f512a) {
            b.m278a(context);
            SharedPreferences sharedPreferencesA = b.a(context);
            if (f513a == null) {
                String[] strArrSplit = sharedPreferencesA.getString("pref_msg_ids", "").split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                f513a = new LinkedList();
                for (String str2 : strArrSplit) {
                    f513a.add(str2);
                }
            }
            if (f513a.contains(str)) {
                return true;
            }
            f513a.add(str);
            if (f513a.size() > 25) {
                f513a.poll();
            }
            String strA = bp.a(f513a, Constants.ACCEPT_TIME_SEPARATOR_SP);
            SharedPreferences.Editor editorEdit = sharedPreferencesA.edit();
            editorEdit.putString("pref_msg_ids", strA);
            com.xiaomi.push.t.a(editorEdit);
            return false;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private boolean m259a(Cif cif) {
        Map<String, String> mapM638a = cif.m671a() == null ? null : cif.m671a().m638a();
        if (mapM638a == null) {
            return false;
        }
        String str = mapM638a.get(Constants.EXTRA_KEY_PUSH_SERVER_ACTION);
        return TextUtils.equals(str, Constants.EXTRA_VALUE_HYBRID_MESSAGE) || TextUtils.equals(str, Constants.EXTRA_VALUE_PLATFORM_MESSAGE);
    }

    private void b(ia iaVar) {
        long j;
        e eVar;
        com.xiaomi.channel.commonutils.logger.b.c("ASSEMBLE_PUSH : " + iaVar.toString());
        String strA = iaVar.a();
        Map<String, String> mapM652a = iaVar.m652a();
        if (mapM652a != null) {
            String str = mapM652a.get(Constants.ASSEMBLE_PUSH_REG_INFO);
            if (TextUtils.isEmpty(str)) {
                return;
            }
            if (str.contains("brand:" + ag.FCM.name())) {
                com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive fcm token sync ack");
                i.b(this.f514a, e.ASSEMBLE_PUSH_FCM, str);
                j = iaVar.f1044a;
                eVar = e.ASSEMBLE_PUSH_FCM;
            } else {
                if (str.contains("brand:" + ag.HUAWEI.name())) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive hw token sync ack");
                    i.b(this.f514a, e.ASSEMBLE_PUSH_HUAWEI, str);
                    j = iaVar.f1044a;
                    eVar = e.ASSEMBLE_PUSH_HUAWEI;
                } else {
                    if (str.contains("brand:" + ag.OPPO.name())) {
                        com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive COS token sync ack");
                        i.b(this.f514a, e.ASSEMBLE_PUSH_COS, str);
                        j = iaVar.f1044a;
                        eVar = e.ASSEMBLE_PUSH_COS;
                    } else {
                        if (!str.contains("brand:" + ag.VIVO.name())) {
                            return;
                        }
                        com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive FTOS token sync ack");
                        i.b(this.f514a, e.ASSEMBLE_PUSH_FTOS, str);
                        j = iaVar.f1044a;
                        eVar = e.ASSEMBLE_PUSH_FTOS;
                    }
                }
            }
            a(strA, j, eVar);
        }
    }

    private void b(Cif cif) {
        hw hwVarM671a = cif.m671a();
        if (hwVarM671a != null) {
            hwVarM671a = br.a(hwVarM671a.m636a());
        }
        hz hzVar = new hz();
        hzVar.b(cif.m672a());
        hzVar.a(hwVarM671a.m637a());
        hzVar.a(hwVarM671a.m635a());
        if (!TextUtils.isEmpty(hwVarM671a.m642b())) {
            hzVar.c(hwVarM671a.m642b());
        }
        hzVar.a(it.a(this.f514a, cif));
        ao.a(this.f514a).a(hzVar, hj.AckMessage, false, hwVarM671a);
    }

    private void b(ii iiVar) {
        String str;
        Map<String, String> mapM687a = iiVar.m687a();
        if (mapM687a == null) {
            str = "detect failed because null";
        } else {
            String str2 = (String) ay.a(mapM687a, "pkgList", (Object) null);
            if (!TextUtils.isEmpty(str2)) {
                try {
                    List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) this.f514a.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getRunningAppProcesses();
                    if (com.xiaomi.push.w.a(runningAppProcesses)) {
                        com.xiaomi.channel.commonutils.logger.b.m235a("detect failed because params illegal");
                        return;
                    }
                    String[] strArrSplit = str2.split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                    HashMap map = new HashMap();
                    for (String str3 : strArrSplit) {
                        String[] strArrSplit2 = str3.split(Constants.WAVE_SEPARATOR);
                        if (strArrSplit2.length >= 2) {
                            map.put(strArrSplit2[1], strArrSplit2[0]);
                        }
                    }
                    w.a aVar = new w.a(Constants.WAVE_SEPARATOR, Constants.ACCEPT_TIME_SEPARATOR_SP);
                    for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
                        if (map.containsKey(runningAppProcessInfo.processName)) {
                            aVar.a((String) map.get(runningAppProcessInfo.processName), String.valueOf(runningAppProcessInfo.importance));
                            map.remove(runningAppProcessInfo.processName);
                        }
                    }
                    if (aVar.toString().length() <= 0) {
                        com.xiaomi.channel.commonutils.logger.b.b("detect failed because no alive process");
                        return;
                    }
                    ii iiVar2 = new ii();
                    iiVar2.a(iiVar.m686a());
                    iiVar2.b(iiVar.b());
                    iiVar2.d(iiVar.c());
                    iiVar2.c(ht.DetectAppAliveResult.f966a);
                    iiVar2.f1105a = new HashMap();
                    iiVar2.f1105a.put("alive", aVar.toString());
                    if (Boolean.parseBoolean((String) ay.a(mapM687a, "reportNotAliveApp", RequestConstant.FALSE)) && map.size() > 0) {
                        w.a aVar2 = new w.a("", Constants.ACCEPT_TIME_SEPARATOR_SP);
                        Iterator it = map.keySet().iterator();
                        while (it.hasNext()) {
                            aVar2.a((String) map.get((String) it.next()), "");
                        }
                        iiVar2.f1105a.put("notAlive", aVar2.toString());
                    }
                    ao.a(this.f514a).a(iiVar2, hj.Notification, false, (hw) null);
                    return;
                } catch (Throwable th) {
                    com.xiaomi.channel.commonutils.logger.b.m235a("detect failed " + th);
                    return;
                }
            }
            str = "detect failed because empty";
        }
        com.xiaomi.channel.commonutils.logger.b.m235a(str);
    }

    public PushMessageHandler.a a(Intent intent) {
        String str;
        eo eoVarA;
        String packageName;
        String str2;
        eo eoVarA2;
        String packageName2;
        String str3;
        String action = intent.getAction();
        com.xiaomi.channel.commonutils.logger.b.m235a("receive an intent from server, action=" + action);
        String stringExtra = intent.getStringExtra("mrt");
        if (stringExtra == null) {
            stringExtra = Long.toString(System.currentTimeMillis());
        }
        String stringExtra2 = intent.getStringExtra(AgooMessageReceiver.MESSAGE_ID);
        int intExtra = intent.getIntExtra("eventMessageType", -1);
        if ("com.xiaomi.mipush.RECEIVE_MESSAGE".equals(action)) {
            byte[] byteArrayExtra = intent.getByteArrayExtra("mipush_payload");
            boolean booleanExtra = intent.getBooleanExtra("mipush_notified", false);
            if (byteArrayExtra == null) {
                com.xiaomi.channel.commonutils.logger.b.d("receiving an empty message, drop");
                eo.a(this.f514a).a(this.f514a.getPackageName(), intent, AgooConstants.ACK_PACK_NULL);
                return null;
            }
            Cif cif = new Cif();
            try {
                it.a(cif, byteArrayExtra);
                b bVarM278a = b.m278a(this.f514a);
                hw hwVarM671a = cif.m671a();
                if (cif.a() == hj.SendMessage && hwVarM671a != null && !bVarM278a.m289e() && !booleanExtra) {
                    hwVarM671a.a("mrt", stringExtra);
                    hwVarM671a.a("mat", Long.toString(System.currentTimeMillis()));
                    if (m259a(cif)) {
                        com.xiaomi.channel.commonutils.logger.b.b("this is a mina's message, ack later");
                        hwVarM671a.a(Constants.EXTRA_KEY_HYBRID_MESSAGE_TS, String.valueOf(hwVarM671a.m635a()));
                        hwVarM671a.a(Constants.EXTRA_KEY_HYBRID_DEVICE_STATUS, String.valueOf((int) it.a(this.f514a, cif)));
                    } else {
                        b(cif);
                    }
                }
                if (cif.a() == hj.SendMessage && !cif.m679b()) {
                    if (com.xiaomi.push.service.al.m816a(cif)) {
                        Object[] objArr = new Object[2];
                        objArr[0] = cif.b();
                        objArr[1] = hwVarM671a != null ? hwVarM671a.m637a() : "";
                        com.xiaomi.channel.commonutils.logger.b.m235a(String.format("drop an un-encrypted wake-up messages. %1$s, %2$s", objArr));
                        eoVarA2 = eo.a(this.f514a);
                        packageName2 = this.f514a.getPackageName();
                        str3 = String.format("13: %1$s", cif.b());
                    } else {
                        Object[] objArr2 = new Object[2];
                        objArr2[0] = cif.b();
                        objArr2[1] = hwVarM671a != null ? hwVarM671a.m637a() : "";
                        com.xiaomi.channel.commonutils.logger.b.m235a(String.format("drop an un-encrypted messages. %1$s, %2$s", objArr2));
                        eoVarA2 = eo.a(this.f514a);
                        packageName2 = this.f514a.getPackageName();
                        str3 = String.format("14: %1$s", cif.b());
                    }
                    eoVarA2.a(packageName2, intent, str3);
                    s.a(this.f514a, cif, booleanExtra);
                    return null;
                }
                if (cif.a() == hj.SendMessage && cif.m679b() && com.xiaomi.push.service.al.m816a(cif) && (!booleanExtra || hwVarM671a == null || hwVarM671a.m638a() == null || !hwVarM671a.m638a().containsKey("notify_effect"))) {
                    Object[] objArr3 = new Object[2];
                    objArr3[0] = cif.b();
                    objArr3[1] = hwVarM671a != null ? hwVarM671a.m637a() : "";
                    com.xiaomi.channel.commonutils.logger.b.m235a(String.format("drop a wake-up messages which not has 'notify_effect' attr. %1$s, %2$s", objArr3));
                    eo.a(this.f514a).a(this.f514a.getPackageName(), intent, String.format("25: %1$s", cif.b()));
                    s.b(this.f514a, cif, booleanExtra);
                    return null;
                }
                if (bVarM278a.m287c() || cif.f1086a == hj.Registration) {
                    if (!bVarM278a.m287c() || !bVarM278a.m290f()) {
                        return a(cif, booleanExtra, byteArrayExtra, stringExtra2, intExtra, intent);
                    }
                    if (cif.f1086a != hj.UnRegistration) {
                        s.e(this.f514a, cif, booleanExtra);
                        MiPushClient.unregisterPush(this.f514a);
                    } else if (cif.m679b()) {
                        bVarM278a.m280a();
                        MiPushClient.clearExtras(this.f514a);
                        PushMessageHandler.a();
                    } else {
                        com.xiaomi.channel.commonutils.logger.b.d("receiving an un-encrypt unregistration message");
                    }
                } else {
                    if (com.xiaomi.push.service.al.m816a(cif)) {
                        return a(cif, booleanExtra, byteArrayExtra, stringExtra2, intExtra, intent);
                    }
                    s.e(this.f514a, cif, booleanExtra);
                    boolean zM288d = bVarM278a.m288d();
                    com.xiaomi.channel.commonutils.logger.b.d("receive message without registration. need re-register!registered?" + zM288d);
                    eo.a(this.f514a).a(this.f514a.getPackageName(), intent, AgooConstants.ACK_PACK_ERROR);
                    if (zM288d) {
                        a();
                    }
                }
            } catch (iz e) {
                e = e;
                eoVarA = eo.a(this.f514a);
                packageName = this.f514a.getPackageName();
                str2 = "16";
                eoVarA.a(packageName, intent, str2);
                com.xiaomi.channel.commonutils.logger.b.a(e);
            } catch (Exception e2) {
                e = e2;
                eoVarA = eo.a(this.f514a);
                packageName = this.f514a.getPackageName();
                str2 = "17";
                eoVarA.a(packageName, intent, str2);
                com.xiaomi.channel.commonutils.logger.b.a(e);
            }
        } else {
            if ("com.xiaomi.mipush.ERROR".equals(action)) {
                MiPushCommandMessage miPushCommandMessage = new MiPushCommandMessage();
                Cif cif2 = new Cif();
                try {
                    byte[] byteArrayExtra2 = intent.getByteArrayExtra("mipush_payload");
                    if (byteArrayExtra2 != null) {
                        it.a(cif2, byteArrayExtra2);
                    }
                } catch (iz unused) {
                }
                miPushCommandMessage.setCommand(String.valueOf(cif2.a()));
                miPushCommandMessage.setResultCode(intent.getIntExtra("mipush_error_code", 0));
                miPushCommandMessage.setReason(intent.getStringExtra("mipush_error_msg"));
                com.xiaomi.channel.commonutils.logger.b.d("receive a error message. code = " + intent.getIntExtra("mipush_error_code", 0) + ", msg= " + intent.getStringExtra("mipush_error_msg"));
                return miPushCommandMessage;
            }
            if ("com.xiaomi.mipush.MESSAGE_ARRIVED".equals(action)) {
                byte[] byteArrayExtra3 = intent.getByteArrayExtra("mipush_payload");
                if (byteArrayExtra3 == null) {
                    com.xiaomi.channel.commonutils.logger.b.d("message arrived: receiving an empty message, drop");
                    return null;
                }
                Cif cif3 = new Cif();
                try {
                    it.a(cif3, byteArrayExtra3);
                    b bVarM278a2 = b.m278a(this.f514a);
                    if (com.xiaomi.push.service.al.m816a(cif3)) {
                        str = "message arrived: receive ignore reg message, ignore!";
                    } else if (!bVarM278a2.m287c()) {
                        str = "message arrived: receive message without registration. need unregister or re-register!";
                    } else {
                        if (!bVarM278a2.m287c() || !bVarM278a2.m290f()) {
                            return a(cif3, byteArrayExtra3);
                        }
                        str = "message arrived: app info is invalidated";
                    }
                    com.xiaomi.channel.commonutils.logger.b.d(str);
                } catch (Exception e3) {
                    com.xiaomi.channel.commonutils.logger.b.d("fail to deal with arrived message. " + e3);
                }
            }
        }
        return null;
    }

    public List<String> a(TimeZone timeZone, TimeZone timeZone2, List<String> list) {
        if (timeZone.equals(timeZone2)) {
            return list;
        }
        long rawOffset = ((timeZone.getRawOffset() - timeZone2.getRawOffset()) / 1000) / 60;
        long j = ((((Long.parseLong(list.get(0).split(":")[0]) * 60) + Long.parseLong(list.get(0).split(":")[1])) - rawOffset) + 1440) % 1440;
        long j2 = ((((Long.parseLong(list.get(1).split(":")[0]) * 60) + Long.parseLong(list.get(1).split(":")[1])) - rawOffset) + 1440) % 1440;
        ArrayList arrayList = new ArrayList();
        arrayList.add(String.format("%1$02d:%2$02d", Long.valueOf(j / 60), Long.valueOf(j % 60)));
        arrayList.add(String.format("%1$02d:%2$02d", Long.valueOf(j2 / 60), Long.valueOf(j2 % 60)));
        return arrayList;
    }
}
