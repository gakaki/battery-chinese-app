package c.t.m.g;

import android.content.Context;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class l1 {
    public Context a;
    public Class b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f138c;
    public Method d;

    public l1(Context context) {
        this.a = context;
        try {
            Class<?> cls = Class.forName("com.android.id.impl.IdProviderImpl");
            this.b = cls;
            this.f138c = cls.newInstance();
        } catch (Exception e) {
            u4.a("XiaomiDeviceIDHelper", "constructor", e);
        }
        try {
            this.d = this.b.getMethod("getOAID", Context.class);
        } catch (Exception e2) {
            u4.a("XiaomiDeviceIDHelper", "constructor", e2);
        }
    }

    public final String a(Context context, Method method) {
        Object obj = this.f138c;
        if (obj == null || method == null) {
            return null;
        }
        try {
            return (String) method.invoke(obj, context);
        } catch (Exception e) {
            u4.a("XiaomiDeviceIDHelper", "invoke", e);
            return null;
        }
    }

    public String a() {
        return a(this.a, this.d);
    }
}
