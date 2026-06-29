package com.xiaomi.push.service;

import android.content.Context;
import android.net.Uri;
import android.provider.Settings;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class bn {
    private static bn a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private int f1404a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f1405a;

    private bn(Context context) {
        this.f1405a = context.getApplicationContext();
    }

    public static bn a(Context context) {
        if (a == null) {
            a = new bn(context);
        }
        return a;
    }

    public int a() {
        int i = this.f1404a;
        if (i != 0) {
            return i;
        }
        try {
            this.f1404a = Settings.Global.getInt(this.f1405a.getContentResolver(), "device_provisioned", 0);
        } catch (Exception unused) {
        }
        return this.f1404a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Uri m851a() {
        return Settings.Global.getUriFor("device_provisioned");
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m852a() {
        return com.xiaomi.push.ae.f553a.contains("xmsf") || com.xiaomi.push.ae.f553a.contains(AgooConstants.MESSAGE_SYSTEM_SOURCE_XIAOMI) || com.xiaomi.push.ae.f553a.contains("miui");
    }
}
