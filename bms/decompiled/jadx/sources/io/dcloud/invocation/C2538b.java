package io.dcloud.invocation;

import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.StringUtil;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.invocation.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2538b implements InvocationHandler {

    /* JADX INFO: renamed from: a */
    String f6678a = null;

    /* JADX INFO: renamed from: b */
    Object f6679b = null;

    /* JADX INFO: renamed from: c */
    Class f6680c;

    /* JADX INFO: renamed from: d */
    IWebview f6681d;

    /* JADX INFO: renamed from: e */
    String f6682e;

    /* JADX INFO: renamed from: f */
    ArrayList<String> f6683f;

    public C2538b(IWebview iWebview, String str, JSONArray jSONArray, String str2) {
        this.f6680c = null;
        this.f6683f = null;
        try {
            this.f6681d = iWebview;
            this.f6682e = str2;
            this.f6683f = new ArrayList<>();
            for (int i = 0; i < jSONArray.length(); i++) {
                this.f6683f.add(JSONUtil.getString(jSONArray, i));
            }
            this.f6680c = Class.forName(str);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public Object m7069a(JSONArray jSONArray) {
        Object objNewProxyInstance = Proxy.newProxyInstance(this.f6680c.getClassLoader(), new Class[]{this.f6680c}, this);
        this.f6679b = objNewProxyInstance;
        return objNewProxyInstance;
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        String name = method.getName();
        if (this.f6683f.contains(name)) {
            if (objArr != null) {
                int length = objArr.length;
                for (int i = 0; i < length; i++) {
                    Object obj2 = objArr[i];
                    if (obj2 == null) {
                        stringBuffer.append(Constants.Name.UNDEFINED);
                    } else {
                        stringBuffer.append(C2537a.m7063b(this.f6681d, obj2));
                    }
                    if (i != length - 1) {
                        stringBuffer.append(",");
                    }
                }
            }
            stringBuffer.append(Operators.ARRAY_END_STR);
            Deprecated_JSUtil.execCallback(this.f6681d, this.f6682e, StringUtil.format("{method:'%s',arguments:%s}", method.getName(), stringBuffer.toString()), JSUtil.f5263OK, true, true);
            return null;
        }
        if ("hashCode".equals(name)) {
            return Integer.valueOf(hashCode());
        }
        if ("equals".equals(name)) {
            return Boolean.valueOf(equals(objArr));
        }
        if ("getClass".equals(name)) {
            return this.f6680c;
        }
        if ("finalize".equals(name)) {
            finalize();
        } else if ("notify".equals(name)) {
            notify();
        } else if ("notifyAll".equals(name)) {
            notifyAll();
        } else {
            if ("toString".equals(name)) {
                return this.f6678a + this.f6680c.toString();
            }
            if (!"wait".equals(name)) {
                try {
                    return method.invoke(this.f6679b, objArr);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else if (objArr.length == 0) {
                wait();
            } else if (objArr.length == 1) {
                wait(Long.parseLong(String.valueOf(objArr[0])));
            } else if (objArr.length == 2) {
                wait(Long.parseLong(String.valueOf(objArr[0])), Integer.parseInt(String.valueOf(objArr[0])));
            }
        }
        return null;
    }
}
