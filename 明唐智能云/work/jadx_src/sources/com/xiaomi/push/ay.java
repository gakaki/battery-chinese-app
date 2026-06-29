package com.xiaomi.push;

import android.content.Context;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes2.dex */
class ay implements au {
    private Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Class<?> f584a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Object f585a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Method f586a = null;
    private Method b = null;
    private Method c = null;
    private Method d = null;

    public ay(Context context) {
        this.a = context;
        a(context);
    }

    private String a(Context context, Method method) {
        Object obj = this.f585a;
        if (obj == null || method == null) {
            return null;
        }
        try {
            Object objInvoke = method.invoke(obj, context);
            if (objInvoke != null) {
                return (String) objInvoke;
            }
            return null;
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a("miui invoke error", e);
            return null;
        }
    }

    private void a(Context context) {
        try {
            Class<?> clsA = v.a(context, "com.android.id.impl.IdProviderImpl");
            this.f584a = clsA;
            this.f585a = clsA.newInstance();
            this.f586a = this.f584a.getMethod("getUDID", Context.class);
            this.b = this.f584a.getMethod("getOAID", Context.class);
            this.c = this.f584a.getMethod("getVAID", Context.class);
            this.d = this.f584a.getMethod("getAAID", Context.class);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a("miui load class error", e);
        }
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a */
    public String mo319a() {
        return a(this.a, this.b);
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a */
    public boolean mo320a() {
        return (this.f584a == null || this.f585a == null) ? false : true;
    }
}
