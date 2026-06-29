package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.push.ba;
import com.xiaomi.push.bp;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.hw;
import com.xiaomi.push.ii;
import com.xiaomi.push.service.bd;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
final class aw implements Runnable {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ boolean f528a;

    aw(Context context, boolean z) {
        this.a = context;
        this.f528a = z;
    }

    @Override // java.lang.Runnable
    public void run() {
        Map<String, String> map;
        String strD;
        String str;
        com.xiaomi.channel.commonutils.logger.b.m235a("do sync info");
        ii iiVar = new ii(bd.a(), false);
        b bVarM278a = b.m278a(this.a);
        iiVar.c(ht.SyncInfo.f966a);
        iiVar.b(bVarM278a.m279a());
        iiVar.d(this.a.getPackageName());
        iiVar.f1105a = new HashMap();
        Map<String, String> map2 = iiVar.f1105a;
        Context context = this.a;
        com.xiaomi.push.n.a(map2, "app_version", com.xiaomi.push.h.m590a(context, context.getPackageName()));
        Map<String, String> map3 = iiVar.f1105a;
        Context context2 = this.a;
        com.xiaomi.push.n.a(map3, Constants.EXTRA_KEY_APP_VERSION_CODE, Integer.toString(com.xiaomi.push.h.a(context2, context2.getPackageName())));
        com.xiaomi.push.n.a(iiVar.f1105a, "push_sdk_vn", "4_9_1");
        com.xiaomi.push.n.a(iiVar.f1105a, "push_sdk_vc", Integer.toString(40091));
        com.xiaomi.push.n.a(iiVar.f1105a, "token", bVarM278a.b());
        if (!com.xiaomi.push.m.m773d()) {
            String strA = bp.a(com.xiaomi.push.j.d(this.a));
            String strF = com.xiaomi.push.j.f(this.a);
            if (!TextUtils.isEmpty(strF)) {
                strA = strA + Constants.ACCEPT_TIME_SEPARATOR_SP + strF;
            }
            if (!TextUtils.isEmpty(strA)) {
                com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_IMEI_MD5, strA);
            }
        }
        ba.a(this.a).a(iiVar.f1105a);
        com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_REG_ID, bVarM278a.m286c());
        com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_REG_SECRET, bVarM278a.d());
        com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_ACCEPT_TIME, MiPushClient.getAcceptTime(this.a).replace(Constants.ACCEPT_TIME_SEPARATOR_SP, Constants.ACCEPT_TIME_SEPARATOR_SERVER));
        if (this.f528a) {
            com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_ALIASES_MD5, av.c(MiPushClient.getAllAlias(this.a)));
            com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_TOPICS_MD5, av.c(MiPushClient.getAllTopic(this.a)));
            map = iiVar.f1105a;
            strD = av.c(MiPushClient.getAllUserAccount(this.a));
            str = Constants.EXTRA_KEY_ACCOUNTS_MD5;
        } else {
            com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_ALIASES, av.d(MiPushClient.getAllAlias(this.a)));
            com.xiaomi.push.n.a(iiVar.f1105a, Constants.EXTRA_KEY_TOPICS, av.d(MiPushClient.getAllTopic(this.a)));
            map = iiVar.f1105a;
            strD = av.d(MiPushClient.getAllUserAccount(this.a));
            str = Constants.EXTRA_KEY_ACCOUNTS;
        }
        com.xiaomi.push.n.a(map, str, strD);
        ao.a(this.a).a(iiVar, hj.Notification, false, (hw) null);
    }
}
