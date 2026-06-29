package com.ut.mini.core.sign;

import android.content.Context;
import com.alibaba.mtl.log.b;
import com.alibaba.mtl.log.d.i;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class UTSecuritySDKRequestAuthentication implements IUTRequestAuthentication {
    private String ad;
    private String g;
    private Object b = null;
    private Object c = null;
    private Class a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Field f466a = null;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Field f468b = null;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private Field f469c = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Method f467a = null;
    private int z = 1;
    private boolean F = false;

    @Override // com.ut.mini.core.sign.IUTRequestAuthentication
    public String getAppkey() {
        return this.g;
    }

    public UTSecuritySDKRequestAuthentication(String str, String str2) {
        this.g = null;
        this.g = str;
        this.ad = str2;
    }

    private synchronized void D() {
        Class<?> cls;
        Method method;
        boolean zBooleanValue;
        if (this.F) {
            return;
        }
        Class<?> cls2 = null;
        try {
            cls = Class.forName("com.alibaba.wireless.security.open.SecurityGuardManager");
            try {
                this.b = cls.getMethod("getInstance", Context.class).invoke(null, b.a().getContext());
                this.c = cls.getMethod("getSecureSignatureComp", new Class[0]).invoke(this.b, new Object[0]);
            } catch (Throwable th) {
                th = th;
                i.a("initSecurityCheck", th.getMessage());
            }
        } catch (Throwable th2) {
            th = th2;
            cls = null;
        }
        if (cls != null) {
            try {
                Class<?> cls3 = Class.forName("com.alibaba.wireless.security.open.SecurityGuardParamContext");
                this.a = cls3;
                this.f466a = cls3.getDeclaredField("appKey");
                this.f468b = this.a.getDeclaredField("paramMap");
                this.f469c = this.a.getDeclaredField("requestType");
                try {
                    method = cls.getMethod("isOpen", new Class[0]);
                } catch (Throwable th3) {
                    i.a("initSecurityCheck", th3.getMessage());
                    method = null;
                }
                if (method != null) {
                    zBooleanValue = ((Boolean) method.invoke(this.b, new Object[0])).booleanValue();
                } else {
                    try {
                        cls2 = Class.forName("com.taobao.wireless.security.sdk.securitybody.ISecurityBodyComponent");
                    } catch (Throwable th4) {
                        i.a("initSecurityCheck", th4.getMessage());
                    }
                    zBooleanValue = cls2 == null;
                }
                this.z = zBooleanValue ? 1 : 12;
                this.f467a = Class.forName("com.alibaba.wireless.security.open.securesignature.ISecureSignatureComponent").getMethod("signRequest", this.a, String.class);
            } catch (Throwable th5) {
                i.a("initSecurityCheck", th5.getMessage());
            }
            this.F = true;
            return;
        }
        this.F = true;
        return;
    }

    @Override // com.ut.mini.core.sign.IUTRequestAuthentication
    public String getSign(String str) {
        Class cls;
        if (!this.F) {
            D();
        }
        if (this.g == null) {
            i.a("UTSecuritySDKRequestAuthentication:getSign", "There is no appkey,please check it!");
            return null;
        }
        if (str == null || this.b == null || (cls = this.a) == null || this.f466a == null || this.f468b == null || this.f469c == null || this.f467a == null || this.c == null) {
            return null;
        }
        try {
            Object objNewInstance = cls.newInstance();
            this.f466a.set(objNewInstance, this.g);
            ((Map) this.f468b.get(objNewInstance)).put("INPUT", str);
            this.f469c.set(objNewInstance, Integer.valueOf(this.z));
            return (String) this.f467a.invoke(this.c, objNewInstance, this.ad);
        } catch (IllegalAccessException e) {
            e.printStackTrace();
            return null;
        } catch (IllegalArgumentException e2) {
            e2.printStackTrace();
            return null;
        } catch (InstantiationException e3) {
            e3.printStackTrace();
            return null;
        } catch (InvocationTargetException e4) {
            e4.printStackTrace();
            return null;
        }
    }

    public String getAuthCode() {
        return this.ad;
    }
}
