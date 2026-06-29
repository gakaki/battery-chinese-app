package io.dcloud.p;

import com.taobao.weex.common.Constants;
import com.taobao.weex.el.parse.Operators;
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

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class x2 implements InvocationHandler {
    String a = null;
    Object b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Class f813c;
    IWebview d;
    String e;
    ArrayList f;

    public x2(IWebview iWebview, String str, JSONArray jSONArray, String str2) {
        this.f813c = null;
        this.f = null;
        try {
            this.d = iWebview;
            this.e = str2;
            this.f = new ArrayList();
            for (int i = 0; i < jSONArray.length(); i++) {
                this.f.add(JSONUtil.getString(jSONArray, i));
            }
            this.f813c = Class.forName(str);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            e2.printStackTrace();
        }
    }

    public Object a(JSONArray jSONArray) {
        Object objNewProxyInstance = Proxy.newProxyInstance(this.f813c.getClassLoader(), new Class[]{this.f813c}, this);
        this.b = objNewProxyInstance;
        return objNewProxyInstance;
    }

    @Override // java.lang.reflect.InvocationHandler
    public Object invoke(Object obj, Method method, Object[] objArr) throws Throwable {
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        String name = method.getName();
        if (this.f.contains(name)) {
            if (objArr != null) {
                int length = objArr.length;
                for (int i = 0; i < length; i++) {
                    Object obj2 = objArr[i];
                    if (obj2 == null) {
                        stringBuffer.append(Constants.Name.UNDEFINED);
                    } else {
                        stringBuffer.append(w2.b(this.d, obj2));
                    }
                    if (i != length - 1) {
                        stringBuffer.append(",");
                    }
                }
            }
            stringBuffer.append(Operators.ARRAY_END_STR);
            Deprecated_JSUtil.execCallback(this.d, this.e, StringUtil.format("{method:'%s',arguments:%s}", method.getName(), stringBuffer.toString()), JSUtil.OK, true, true);
            return null;
        }
        if ("hashCode".equals(name)) {
            return Integer.valueOf(hashCode());
        }
        if ("equals".equals(name)) {
            return Boolean.valueOf(equals(objArr));
        }
        if ("getClass".equals(name)) {
            return this.f813c;
        }
        if ("finalize".equals(name)) {
            finalize();
        } else if ("notify".equals(name)) {
            notify();
        } else if ("notifyAll".equals(name)) {
            notifyAll();
        } else {
            if ("toString".equals(name)) {
                return this.a + this.f813c.toString();
            }
            if (!"wait".equals(name)) {
                try {
                    return method.invoke(this.b, objArr);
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
