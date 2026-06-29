package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.push.Cif;
import com.xiaomi.push.hj;
import com.xiaomi.push.ht;
import com.xiaomi.push.ii;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class s {
    private static volatile s a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Context f546a;

    private s(Context context) {
        this.f546a = context.getApplicationContext();
    }

    private static s a(Context context) {
        if (a == null) {
            synchronized (s.class) {
                if (a == null) {
                    a = new s(context);
                }
            }
        }
        return a;
    }

    public static void a(Context context, Cif cif) {
        a(context).a(cif, 0, true);
    }

    public static void a(Context context, Cif cif, boolean z) {
        a(context).a(cif, 1, z);
    }

    private void a(Cif cif, int i, boolean z) {
        if (com.xiaomi.push.m.m768a(this.f546a) || !com.xiaomi.push.m.m767a() || cif == null || cif.f1086a != hj.SendMessage || cif.m671a() == null || !z) {
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("click to start activity result:" + String.valueOf(i));
        ii iiVar = new ii(cif.m671a().m637a(), false);
        iiVar.c(ht.SDK_START_ACTIVITY.f966a);
        iiVar.b(cif.m672a());
        iiVar.d(cif.f1093b);
        iiVar.f1105a = new HashMap();
        iiVar.f1105a.put("result", String.valueOf(i));
        ao.a(this.f546a).a(iiVar, hj.Notification, false, false, null, true, cif.f1093b, cif.f1089a, true, false);
    }

    public static void b(Context context, Cif cif, boolean z) {
        a(context).a(cif, 2, z);
    }

    public static void c(Context context, Cif cif, boolean z) {
        a(context).a(cif, 3, z);
    }

    public static void d(Context context, Cif cif, boolean z) {
        a(context).a(cif, 4, z);
    }

    public static void e(Context context, Cif cif, boolean z) {
        s sVarA;
        int i;
        b bVarM278a = b.m278a(context);
        if (TextUtils.isEmpty(bVarM278a.m286c()) || TextUtils.isEmpty(bVarM278a.d())) {
            sVarA = a(context);
            i = 6;
        } else {
            boolean zM290f = bVarM278a.m290f();
            sVarA = a(context);
            i = zM290f ? 7 : 5;
        }
        sVarA.a(cif, i, z);
    }
}
