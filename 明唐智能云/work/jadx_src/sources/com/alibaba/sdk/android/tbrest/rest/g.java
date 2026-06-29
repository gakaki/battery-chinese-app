package com.alibaba.sdk.android.tbrest.rest;

import android.content.Context;
import com.alibaba.sdk.android.tbrest.utils.LogUtil;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: compiled from: RestSecuritySDKRequestAuthentication.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private String f286b;
    private Context mContext;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Object f284a = null;
    private Object b = null;
    private Class a = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Field f285a = null;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Field f287b = null;
    private Field c = null;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Method f288b = null;
    private int h = 1;
    private boolean e = false;

    public g(Context context, String str) {
        this.f286b = null;
        this.mContext = context;
        this.f286b = str;
    }

    private synchronized void g() {
        Class<?> cls;
        Method method;
        boolean zBooleanValue;
        if (this.e) {
            return;
        }
        Class<?> cls2 = null;
        try {
            cls = Class.forName("com.taobao.wireless.security.sdk.SecurityGuardManager");
        } catch (Throwable unused) {
            cls = null;
        }
        try {
            this.f284a = cls.getMethod("getInstance", Context.class).invoke(null, this.mContext);
            this.b = cls.getMethod("getSecureSignatureComp", new Class[0]).invoke(this.f284a, new Object[0]);
        } catch (Throwable unused2) {
            LogUtil.i("initSecurityCheck failure, It's ok ");
        }
        if (cls != null) {
            try {
                Class<?> cls3 = Class.forName("com.taobao.wireless.security.sdk.SecurityGuardParamContext");
                this.a = cls3;
                this.f285a = cls3.getDeclaredField("appKey");
                this.f287b = this.a.getDeclaredField("paramMap");
                this.c = this.a.getDeclaredField("requestType");
                try {
                    method = cls.getMethod("isOpen", new Class[0]);
                } catch (Throwable unused3) {
                    LogUtil.i("initSecurityCheck failure, It's ok");
                    method = null;
                }
                if (method != null) {
                    zBooleanValue = ((Boolean) method.invoke(this.f284a, new Object[0])).booleanValue();
                } else {
                    try {
                        cls2 = Class.forName("com.taobao.wireless.security.sdk.securitybody.ISecurityBodyComponent");
                    } catch (Throwable unused4) {
                        LogUtil.i("initSecurityCheck failure, It's ok");
                    }
                    zBooleanValue = cls2 == null;
                }
                this.h = zBooleanValue ? 1 : 12;
                this.f288b = Class.forName("com.taobao.wireless.security.sdk.securesignature.ISecureSignatureComponent").getMethod("signRequest", this.a);
            } catch (Throwable unused5) {
                LogUtil.i("initSecurityCheck failure, It's ok");
            }
            this.e = true;
            return;
        }
        this.e = true;
        return;
    }

    public String b(String str) {
        Class cls;
        if (!this.e) {
            g();
        }
        if (this.f286b == null) {
            LogUtil.e("RestSecuritySDKRequestAuthentication:getSign There is no appkey,please check it!");
            return null;
        }
        if (str == null || this.f284a == null || (cls = this.a) == null || this.f285a == null || this.f287b == null || this.c == null || this.f288b == null || this.b == null) {
            return null;
        }
        try {
            Object objNewInstance = cls.newInstance();
            this.f285a.set(objNewInstance, this.f286b);
            ((Map) this.f287b.get(objNewInstance)).put("INPUT", str);
            this.c.set(objNewInstance, Integer.valueOf(this.h));
            return (String) this.f288b.invoke(this.b, objNewInstance);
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
}
