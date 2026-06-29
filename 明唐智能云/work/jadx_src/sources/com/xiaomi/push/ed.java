package com.xiaomi.push;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class ed {
    private static volatile ed a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private int f763a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f764a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private eh f765a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f766a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private HashMap<ef, eg> f767a;
    private String b;

    private ed(Context context) {
        HashMap<ef, eg> map = new HashMap<>();
        this.f767a = map;
        this.f764a = context;
        map.put(ef.SERVICE_ACTION, new ej());
        this.f767a.put(ef.SERVICE_COMPONENT, new ek());
        this.f767a.put(ef.ACTIVITY, new eb());
        this.f767a.put(ef.PROVIDER, new ei());
    }

    public static ed a(Context context) {
        if (a == null) {
            synchronized (ed.class) {
                if (a == null) {
                    a = new ed(context);
                }
            }
        }
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(ef efVar, Context context, ec ecVar) {
        this.f767a.get(efVar).a(context, ecVar);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m503a(Context context) {
        return com.xiaomi.push.service.al.m814a(context, context.getPackageName());
    }

    public int a() {
        return this.f763a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public eh m504a() {
        return this.f765a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m505a() {
        return this.f766a;
    }

    public void a(int i) {
        this.f763a = i;
    }

    public void a(Context context, String str, int i, String str2, String str3) {
        if (context != null && !TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3)) {
            a(i);
            al.a(this.f764a).a(new ee(this, str, context, str2, str3));
        } else {
            dz.a(context, "" + str, 1008, "A receive a incorrect message");
        }
    }

    public void a(ef efVar, Context context, Intent intent, String str) {
        if (efVar != null) {
            this.f767a.get(efVar).a(context, intent, str);
        } else {
            dz.a(context, "null", 1008, "A receive a incorrect message with empty type");
        }
    }

    public void a(eh ehVar) {
        this.f765a = ehVar;
    }

    public void a(String str) {
        this.f766a = str;
    }

    public void a(String str, String str2, int i, eh ehVar) {
        a(str);
        b(str2);
        a(i);
        a(ehVar);
    }

    public String b() {
        return this.b;
    }

    public void b(String str) {
        this.b = str;
    }
}
