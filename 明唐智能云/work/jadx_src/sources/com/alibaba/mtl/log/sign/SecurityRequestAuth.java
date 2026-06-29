package com.alibaba.mtl.log.sign;

import android.content.Context;
import com.alibaba.mtl.log.a;
import com.alibaba.mtl.log.d.i;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class SecurityRequestAuth implements IRequestAuth {
    private String ad;
    private String g;
    private Object b = null;
    private Object c = null;
    private Class a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Field f172a = null;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Field f174b = null;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private Field f175c = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Method f173a = null;
    private int z = 1;
    private boolean F = false;

    @Override // com.alibaba.mtl.log.sign.IRequestAuth
    public String getAppkey() {
        return this.g;
    }

    public SecurityRequestAuth(String str, String str2) {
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
                this.b = cls.getMethod("getInstance", Context.class).invoke(null, a.getContext());
                this.c = cls.getMethod("getSecureSignatureComp", new Class[0]).invoke(this.b, new Object[0]);
            } catch (Throwable th) {
                th = th;
                i.a("SecurityRequestAuth", "initSecurityCheck", th);
            }
        } catch (Throwable th2) {
            th = th2;
            cls = null;
        }
        if (cls != null) {
            try {
                Class<?> cls3 = Class.forName("com.alibaba.wireless.security.open.SecurityGuardParamContext");
                this.a = cls3;
                this.f172a = cls3.getDeclaredField("appKey");
                this.f174b = this.a.getDeclaredField("paramMap");
                this.f175c = this.a.getDeclaredField("requestType");
                try {
                    method = cls.getMethod("isOpen", new Class[0]);
                } catch (Throwable th3) {
                    i.a("SecurityRequestAuth", "initSecurityCheck", th3);
                    method = null;
                }
                if (method != null) {
                    zBooleanValue = ((Boolean) method.invoke(this.b, new Object[0])).booleanValue();
                } else {
                    try {
                        cls2 = Class.forName("com.taobao.wireless.security.sdk.securitybody.ISecurityBodyComponent");
                    } catch (Throwable th4) {
                        i.a("SecurityRequestAuth", "initSecurityCheck", th4);
                    }
                    zBooleanValue = cls2 == null;
                }
                this.z = zBooleanValue ? 1 : 12;
                this.f173a = Class.forName("com.alibaba.wireless.security.open.securesignature.ISecureSignatureComponent").getMethod("signRequest", this.a, String.class);
            } catch (Throwable th5) {
                i.a("SecurityRequestAuth", "initSecurityCheck", th5);
            }
            this.F = true;
            return;
        }
        this.F = true;
        return;
    }

    @Override // com.alibaba.mtl.log.sign.IRequestAuth
    public String getSign(String str) {
        Class cls;
        if (!this.F) {
            D();
        }
        if (this.g == null) {
            i.a("SecurityRequestAuth", "There is no appkey,please check it!");
            return null;
        }
        if (str == null || this.b == null || (cls = this.a) == null || this.f172a == null || this.f174b == null || this.f175c == null || this.f173a == null || this.c == null) {
            return null;
        }
        try {
            Object objNewInstance = cls.newInstance();
            this.f172a.set(objNewInstance, this.g);
            ((Map) this.f174b.get(objNewInstance)).put("INPUT", str);
            this.f175c.set(objNewInstance, Integer.valueOf(this.z));
            return (String) this.f173a.invoke(this.c, objNewInstance, this.ad);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
