package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.text.TextUtils;
import com.bun.miitmdid.core.ErrorCode;
import io.dcloud.p058h.p059a.p064e.C2477e;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Objects;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.g */
/* JADX INFO: loaded from: classes.dex */
public class C2467g {

    /* JADX INFO: renamed from: a */
    private static C2467g f6313a;

    /* JADX INFO: renamed from: b */
    private String f6314b = "";

    /* JADX INFO: renamed from: io.dcloud.h.a.d.b.g$a */
    private class a implements InvocationHandler {

        /* JADX INFO: renamed from: a */
        Context f6315a;

        public a(Context context) {
            this.f6315a = context;
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) {
            if (method.getName().equalsIgnoreCase("OnSupport") && objArr != null && objArr.length > 0) {
                ((Boolean) objArr[0]).booleanValue();
                Object obj2 = objArr.length > 1 ? objArr[1] : null;
                if (obj2 != null) {
                    Object objM6511a = C2467g.m6511a(obj2, "getOAID", null, new Object[0]);
                    Object objM6511a2 = C2467g.m6511a(obj2, "getVAID", null, new Object[0]);
                    Object objM6511a3 = C2467g.m6511a(obj2, "getAAID", null, new Object[0]);
                    Objects.toString(objM6511a == null ? "" : objM6511a);
                    if (objM6511a2 == null) {
                        objM6511a2 = "";
                    }
                    Objects.toString(objM6511a2);
                    if (objM6511a3 == null) {
                        objM6511a3 = "";
                    }
                    Objects.toString(objM6511a3);
                    C2467g.this.f6314b = String.valueOf(objM6511a);
                    Context context = this.f6315a;
                    if (context != null) {
                        C2477e.m6556a(context, "dcloud-ads", "oaid", String.valueOf(objM6511a));
                    }
                }
            }
            return null;
        }
    }

    private C2467g() {
    }

    /* JADX INFO: renamed from: b */
    private boolean m6513b(Context context) throws ClassNotFoundException {
        int iM6509a = m6509a(context);
        return (iM6509a == 1008612 || iM6509a == 1008613 || iM6509a == 1008611 || iM6509a != 1008614) ? false : true;
    }

    /* JADX INFO: renamed from: c */
    public String m6514c(Context context) {
        if (TextUtils.isEmpty(this.f6314b)) {
            if (!m6513b(context)) {
                return "";
            }
            if (context != null) {
                this.f6314b = C2477e.m6555a(context, "dcloud-ads", "oaid");
            }
        }
        return this.f6314b;
    }

    /* JADX INFO: renamed from: a */
    public static C2467g m6510a() {
        if (f6313a == null) {
            synchronized (C2467g.class) {
                if (f6313a == null) {
                    f6313a = new C2467g();
                }
            }
        }
        return f6313a;
    }

    /* JADX INFO: renamed from: a */
    private int m6509a(Context context) throws ClassNotFoundException {
        Class<?> cls;
        try {
            Class<?> cls2 = Class.forName("com.bun.miitmdid.core.MdidSdkHelper");
            try {
                cls = Class.forName("com.bun.supplier.IIdentifierListener");
            } catch (Exception unused) {
                cls = Class.forName("com.bun.miitmdid.interfaces.IIdentifierListener");
            }
            Object objNewProxyInstance = Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{cls}, new a(context));
            Method declaredMethod = cls2.getDeclaredMethod("InitSdk", Context.class, Boolean.TYPE, cls);
            Object objInvoke = null;
            if (declaredMethod != null) {
                declaredMethod.setAccessible(true);
                objInvoke = declaredMethod.invoke(null, context, Boolean.TRUE, objNewProxyInstance);
            }
            if (objInvoke instanceof Integer) {
                return ((Integer) objInvoke).intValue();
            }
        } catch (ClassNotFoundException | Exception unused2) {
        }
        return ErrorCode.INIT_HELPER_CALL_ERROR;
    }

    /* JADX INFO: renamed from: a */
    public static Object m6511a(Object obj, String str, Class<?>[] clsArr, Object... objArr) {
        if (obj == null) {
            return null;
        }
        try {
            Method method = obj.getClass().getMethod(str, clsArr);
            method.setAccessible(true);
            if (objArr.length == 0) {
                objArr = null;
            }
            return method.invoke(obj, objArr);
        } catch (Throwable unused) {
            return null;
        }
    }
}
