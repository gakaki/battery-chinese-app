package com.xiaomi.push.service;

import com.xiaomi.push.ii;

/* JADX INFO: loaded from: classes2.dex */
public class i {
    private static a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static b f1441a;

    public interface a {
        boolean a(ii iiVar);
    }

    public interface b {
    }

    public static void a(b bVar) {
        f1441a = bVar;
    }

    public static boolean a(ii iiVar) {
        String str;
        if (a == null || iiVar == null) {
            str = "rc params is null, not cpra";
        } else {
            if (com.xiaomi.push.m.m768a(com.xiaomi.push.v.m894a())) {
                return a.a(iiVar);
            }
            str = "rc app not permission to cpra";
        }
        com.xiaomi.channel.commonutils.logger.b.m235a(str);
        return false;
    }
}
