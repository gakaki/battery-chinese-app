package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class dz {
    public static void a(Context context, String str, int i, String str2) {
        al.a(context).a(new ea(context, str, i, str2));
    }

    private static void a(Context context, HashMap<String, String> map) {
        eh ehVarM504a = ed.a(context).m504a();
        if (ehVarM504a != null) {
            ehVarM504a.a(context, map);
        }
    }

    private static void b(Context context, HashMap<String, String> map) {
        eh ehVarM504a = ed.a(context).m504a();
        if (ehVarM504a != null) {
            ehVarM504a.c(context, map);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(Context context, String str, int i, String str2) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        try {
            HashMap map = new HashMap();
            map.put("awake_info", str);
            map.put("event_type", String.valueOf(i));
            map.put(com.heytap.mcssdk.constant.b.i, str2);
            int iA = ed.a(context).a();
            if (iA == 1) {
                a(context, map);
            } else if (iA == 2) {
                c(context, map);
            } else if (iA == 3) {
                a(context, map);
                c(context, map);
            }
            b(context, map);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
        }
    }

    private static void c(Context context, HashMap<String, String> map) {
        eh ehVarM504a = ed.a(context).m504a();
        if (ehVarM504a != null) {
            ehVarM504a.b(context, map);
        }
    }
}
