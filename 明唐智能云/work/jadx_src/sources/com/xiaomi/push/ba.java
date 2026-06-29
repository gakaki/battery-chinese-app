package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ba implements au {
    private static volatile ba a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private int f589a = az.a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private au f590a;

    private ba(Context context) {
        this.f590a = az.a(context);
        com.xiaomi.channel.commonutils.logger.b.m235a("create id manager is: " + this.f589a);
    }

    public static ba a(Context context) {
        if (a == null) {
            synchronized (ba.class) {
                if (a == null) {
                    a = new ba(context.getApplicationContext());
                }
            }
        }
        return a;
    }

    private String a(String str) {
        return str == null ? "" : str;
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a */
    public String mo319a() {
        return a(this.f590a.mo319a());
    }

    public void a() {
    }

    public void a(Map<String, String> map) {
        if (map == null) {
            return;
        }
        String strB = b();
        if (!TextUtils.isEmpty(strB)) {
            map.put("udid", strB);
        }
        String strMo319a = mo319a();
        if (!TextUtils.isEmpty(strMo319a)) {
            map.put("oaid", strMo319a);
        }
        String strC = c();
        if (!TextUtils.isEmpty(strC)) {
            map.put("vaid", strC);
        }
        String strD = d();
        if (!TextUtils.isEmpty(strD)) {
            map.put("aaid", strD);
        }
        map.put("oaid_type", String.valueOf(this.f589a));
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a */
    public boolean mo320a() {
        return this.f590a.mo320a();
    }

    public String b() {
        return null;
    }

    public String c() {
        return null;
    }

    public String d() {
        return null;
    }
}
