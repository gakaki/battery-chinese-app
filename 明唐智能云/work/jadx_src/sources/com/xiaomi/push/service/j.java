package com.xiaomi.push.service;

import android.content.Context;
import android.content.Intent;
import android.os.Message;
import android.os.RemoteException;
import android.os.SystemClock;
import android.text.TextUtils;
import com.xiaomi.push.fl;
import com.xiaomi.push.gl;
import com.xiaomi.push.gm;
import com.xiaomi.push.gn;
import com.xiaomi.push.gp;
import com.xiaomi.push.hi;
import com.xiaomi.push.service.bg;
import java.util.Collection;
import java.util.Iterator;
import org.android.agoo.common.AgooConstants;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class j {
    private y a = new y();

    public static String a(bg.b bVar) {
        StringBuilder sb;
        String str;
        if (MessageService.MSG_ACCS_NOTIFY_DISMISS.equals(bVar.g)) {
            sb = new StringBuilder();
            sb.append(bVar.f1394a);
            str = ".permission.MIMC_RECEIVE";
        } else {
            sb = new StringBuilder();
            sb.append(bVar.f1394a);
            str = ".permission.MIPUSH_RECEIVE";
        }
        sb.append(str);
        return sb.toString();
    }

    private static void a(Context context, Intent intent, bg.b bVar) {
        if ("com.xiaomi.xmsf".equals(context.getPackageName())) {
            context.sendBroadcast(intent);
        } else {
            context.sendBroadcast(intent, a(bVar));
        }
    }

    bg.b a(fl flVar) {
        Collection<bg.b> collectionM844a = bg.a().m844a(Integer.toString(flVar.a()));
        if (collectionM844a.isEmpty()) {
            return null;
        }
        Iterator<bg.b> it = collectionM844a.iterator();
        if (collectionM844a.size() == 1) {
            return it.next();
        }
        String strG = flVar.g();
        while (it.hasNext()) {
            bg.b next = it.next();
            if (TextUtils.equals(strG, next.f1397b)) {
                return next;
            }
        }
        return null;
    }

    bg.b a(gn gnVar) {
        Collection<bg.b> collectionM844a = bg.a().m844a(gnVar.k());
        if (collectionM844a.isEmpty()) {
            return null;
        }
        Iterator<bg.b> it = collectionM844a.iterator();
        if (collectionM844a.size() == 1) {
            return it.next();
        }
        String strM = gnVar.m();
        String strL = gnVar.l();
        while (it.hasNext()) {
            bg.b next = it.next();
            if (TextUtils.equals(strM, next.f1397b) || TextUtils.equals(strL, next.f1397b)) {
                return next;
            }
        }
        return null;
    }

    public void a(Context context) {
        Intent intent = new Intent();
        intent.setAction("com.xiaomi.push.service_started");
        if (com.xiaomi.push.m.m772c()) {
            intent.addFlags(16777216);
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("[Bcst] send ***.push.service_started broadcast to inform push service has started.");
        context.sendBroadcast(intent);
    }

    public void a(Context context, bg.b bVar, int i) {
        if ("5".equalsIgnoreCase(bVar.g)) {
            return;
        }
        Intent intent = new Intent();
        intent.setAction("com.xiaomi.push.channel_closed");
        intent.setPackage(bVar.f1394a);
        intent.putExtra(bk.t, bVar.g);
        intent.putExtra("ext_reason", i);
        intent.putExtra(bk.q, bVar.f1397b);
        intent.putExtra(bk.F, bVar.i);
        if (bVar.f1388a == null || !MessageService.MSG_ACCS_NOTIFY_DISMISS.equals(bVar.g)) {
            com.xiaomi.channel.commonutils.logger.b.m235a(String.format("[Bcst] notify channel closed. %s,%s,%d", bVar.g, bVar.f1394a, Integer.valueOf(i)));
            a(context, intent, bVar);
            return;
        }
        try {
            bVar.f1388a.send(Message.obtain(null, 17, intent));
        } catch (RemoteException unused) {
            bVar.f1388a = null;
            com.xiaomi.channel.commonutils.logger.b.m235a("peer may died: " + bVar.f1397b.substring(bVar.f1397b.lastIndexOf(64)));
        }
    }

    public void a(Context context, bg.b bVar, String str, String str2) {
        if (bVar == null) {
            com.xiaomi.channel.commonutils.logger.b.d("error while notify kick by server!");
            return;
        }
        if ("5".equalsIgnoreCase(bVar.g)) {
            com.xiaomi.channel.commonutils.logger.b.d("mipush kicked by server");
            return;
        }
        Intent intent = new Intent();
        intent.setAction("com.xiaomi.push.kicked");
        intent.setPackage(bVar.f1394a);
        intent.putExtra("ext_kick_type", str);
        intent.putExtra("ext_kick_reason", str2);
        intent.putExtra("ext_chid", bVar.g);
        intent.putExtra(bk.q, bVar.f1397b);
        intent.putExtra(bk.F, bVar.i);
        com.xiaomi.channel.commonutils.logger.b.m235a(String.format("[Bcst] notify packet(blob) arrival. %s,%s,%s", bVar.g, bVar.f1394a, str2));
        a(context, intent, bVar);
    }

    public void a(Context context, bg.b bVar, boolean z, int i, String str) {
        if ("5".equalsIgnoreCase(bVar.g)) {
            this.a.a(context, bVar, z, i, str);
            return;
        }
        Intent intent = new Intent();
        intent.setAction("com.xiaomi.push.channel_opened");
        intent.setPackage(bVar.f1394a);
        intent.putExtra("ext_succeeded", z);
        if (!z) {
            intent.putExtra("ext_reason", i);
        }
        if (!TextUtils.isEmpty(str)) {
            intent.putExtra("ext_reason_msg", str);
        }
        intent.putExtra("ext_chid", bVar.g);
        intent.putExtra(bk.q, bVar.f1397b);
        intent.putExtra(bk.F, bVar.i);
        com.xiaomi.channel.commonutils.logger.b.m235a(String.format("[Bcst] notify channel open result. %s,%s,%b,%d", bVar.g, bVar.f1394a, Boolean.valueOf(z), Integer.valueOf(i)));
        a(context, intent, bVar);
    }

    public void a(XMPushService xMPushService, String str, fl flVar) {
        bg.b bVarA = a(flVar);
        if (bVarA == null) {
            com.xiaomi.channel.commonutils.logger.b.d("error while notify channel closed! channel " + str + " not registered");
            return;
        }
        if ("5".equalsIgnoreCase(str)) {
            this.a.a(xMPushService, flVar, bVarA);
            return;
        }
        String str2 = bVarA.f1394a;
        Intent intent = new Intent();
        intent.setAction("com.xiaomi.push.new_msg");
        intent.setPackage(str2);
        intent.putExtra("ext_rcv_timestamp", SystemClock.elapsedRealtime());
        intent.putExtra("ext_chid", str);
        intent.putExtra("ext_raw_packet", flVar.m542a(bVarA.h));
        intent.putExtra(bk.F, bVarA.i);
        intent.putExtra(bk.x, bVarA.h);
        if (bVarA.f1388a != null) {
            try {
                bVarA.f1388a.send(Message.obtain(null, 17, intent));
                com.xiaomi.channel.commonutils.logger.b.m235a("message was sent by messenger for chid=" + str);
                return;
            } catch (RemoteException unused) {
                bVarA.f1388a = null;
                com.xiaomi.channel.commonutils.logger.b.m235a("peer may died: " + bVarA.f1397b.substring(bVarA.f1397b.lastIndexOf(64)));
            }
        }
        if ("com.xiaomi.xmsf".equals(str2)) {
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a(String.format("[Bcst] notify packet(blob) arrival. %s,%s,%s", bVarA.g, bVarA.f1394a, flVar.e()));
        a(xMPushService, intent, bVarA);
        if (!AgooConstants.ACK_REMOVE_PACKAGE.equals(str) || flVar.f833a == null) {
            return;
        }
        flVar.f833a.d = System.currentTimeMillis();
        if (hi.a(xMPushService, 1)) {
            bz.a("category_coord_down", "coord_down", "com.xiaomi.xmsf", flVar.f833a);
        }
    }

    public void a(XMPushService xMPushService, String str, gn gnVar) {
        String str2;
        String str3;
        bg.b bVarA = a(gnVar);
        if (bVarA != null) {
            if ("5".equalsIgnoreCase(str)) {
                this.a.a(xMPushService, gnVar, bVarA);
                return;
            }
            String str4 = bVarA.f1394a;
            if (gnVar instanceof gm) {
                str3 = "com.xiaomi.push.new_msg";
            } else if (gnVar instanceof gl) {
                str3 = "com.xiaomi.push.new_iq";
            } else if (gnVar instanceof gp) {
                str3 = "com.xiaomi.push.new_pres";
            } else {
                str2 = "unknown packet type, drop it";
            }
            Intent intent = new Intent();
            intent.setAction(str3);
            intent.setPackage(str4);
            intent.putExtra("ext_chid", str);
            intent.putExtra("ext_packet", gnVar.a());
            intent.putExtra(bk.F, bVarA.i);
            intent.putExtra(bk.x, bVarA.h);
            com.xiaomi.channel.commonutils.logger.b.m235a(String.format("[Bcst] notify packet arrival. %s,%s,%s", bVarA.g, bVarA.f1394a, gnVar.j()));
            a(xMPushService, intent, bVarA);
            return;
        }
        str2 = "error while notify channel closed! channel " + str + " not registered";
        com.xiaomi.channel.commonutils.logger.b.d(str2);
    }
}
