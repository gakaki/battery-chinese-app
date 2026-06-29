package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.push.Cif;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ag {
    private static a a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static b f1347a;

    public interface a {
        Map<String, String> a(Context context, Cif cif);

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        void m809a(Context context, Cif cif);

        boolean a(Context context, Cif cif, boolean z);
    }

    public interface b {
        void a(Cif cif);

        void a(String str);

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        boolean m810a(Cif cif);
    }

    public static Map<String, String> a(Context context, Cif cif) {
        a aVar = a;
        if (aVar != null && cif != null) {
            return aVar.a(context, cif);
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("pepa listener or container is null");
        return null;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static void m807a(Context context, Cif cif) {
        a aVar = a;
        if (aVar == null || cif == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("handle msg wrong");
        } else {
            aVar.m809a(context, cif);
        }
    }

    public static void a(Cif cif) {
        b bVar = f1347a;
        if (bVar == null || cif == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("pepa clearMessage is null");
        } else {
            bVar.a(cif);
        }
    }

    public static void a(String str) {
        b bVar = f1347a;
        if (bVar == null || str == null) {
            com.xiaomi.channel.commonutils.logger.b.m235a("pepa clearMessage is null");
        } else {
            bVar.a(str);
        }
    }

    public static boolean a(Context context, Cif cif, boolean z) {
        a aVar = a;
        if (aVar != null && cif != null) {
            return aVar.a(context, cif, z);
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("pepa judement listener or container is null");
        return false;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m808a(Cif cif) {
        b bVar = f1347a;
        if (bVar != null && cif != null) {
            return bVar.m810a(cif);
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("pepa handleReceiveMessage is null");
        return false;
    }
}
