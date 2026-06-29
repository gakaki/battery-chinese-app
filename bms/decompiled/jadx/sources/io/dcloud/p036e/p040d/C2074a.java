package io.dcloud.p036e.p040d;

import android.content.Context;
import com.bun.miitmdid.core.ErrorCode;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.PdrUtil;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* JADX INFO: renamed from: io.dcloud.e.d.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2074a {

    /* JADX INFO: renamed from: a */
    private b f5555a;

    /* JADX INFO: renamed from: io.dcloud.e.d.a$b */
    public interface b {
        /* JADX INFO: renamed from: a */
        void mo5236a(String str, boolean z);
    }

    /* JADX INFO: renamed from: io.dcloud.e.d.a$c */
    private class c implements InvocationHandler {
        private c() {
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) {
            if (method.getName().equalsIgnoreCase("OnSupport") && objArr != null && objArr.length > 0) {
                boolean zBooleanValue = ((Boolean) objArr[0]).booleanValue();
                Object obj2 = objArr.length > 1 ? objArr[1] : null;
                StringBuilder sb = new StringBuilder();
                if (obj2 == null) {
                    sb.append(Operators.f4653OR);
                } else {
                    Object objInvokeMethod = PlatformUtil.invokeMethod(obj2, "getOAID", null, new Object[0]);
                    Object objInvokeMethod2 = PlatformUtil.invokeMethod(obj2, "getVAID", null, new Object[0]);
                    Object objInvokeMethod3 = PlatformUtil.invokeMethod(obj2, "getAAID", null, new Object[0]);
                    if (objInvokeMethod == null) {
                        objInvokeMethod = "";
                    }
                    sb.append(objInvokeMethod);
                    sb.append("|");
                    if (objInvokeMethod2 == null) {
                        objInvokeMethod2 = "";
                    }
                    sb.append(objInvokeMethod2);
                    sb.append("|");
                    if (objInvokeMethod3 == null) {
                        objInvokeMethod3 = "";
                    }
                    sb.append(objInvokeMethod3);
                }
                if (C2074a.this.f5555a != null) {
                    C2074a.this.f5555a.mo5236a(sb.toString(), zBooleanValue);
                }
            }
            return null;
        }
    }

    public C2074a(b bVar) {
        this.f5555a = bVar;
    }

    /* JADX INFO: renamed from: b */
    public boolean m5806b(Context context) {
        int iM5804a;
        return (PdrUtil.checkIntl() || (iM5804a = m5804a(context)) == 1008612 || iM5804a == 1008613 || iM5804a == 1008611 || iM5804a != 1008614) ? false : true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    private int m5804a(Context context) {
        Class<?> cls;
        try {
            Class<?> cls2 = Class.forName("com.bun.miitmdid.core.MdidSdkHelper");
            try {
                try {
                    cls = Class.forName("com.bun.supplier.IIdentifierListener");
                } catch (Exception unused) {
                    cls = Class.forName("com.bun.miitmdid.interfaces.IIdentifierListener");
                }
                Object objInvoke = null;
                Object objNewProxyInstance = Proxy.newProxyInstance(getClass().getClassLoader(), new Class[]{cls}, new c());
                Method declaredMethod = cls2.getDeclaredMethod("InitSdk", Context.class, Boolean.TYPE, cls);
                if (declaredMethod != null) {
                    declaredMethod.setAccessible(true);
                    objInvoke = declaredMethod.invoke(null, context, Boolean.TRUE, objNewProxyInstance);
                }
                return objInvoke instanceof Integer ? ((Integer) objInvoke).intValue() : ErrorCode.INIT_HELPER_CALL_ERROR;
            } catch (Exception unused2) {
                return ErrorCode.INIT_HELPER_CALL_ERROR;
            }
        } catch (ClassNotFoundException unused3) {
            return ErrorCode.INIT_ERROR_DEVICE_NOSUPPORT;
        }
    }
}
