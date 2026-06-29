package com.alibaba.motu.tbrest.rest;

import android.content.Context;
import com.alibaba.motu.tbrest.utils.LogUtil;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class RestSecuritySDKRequestAuthentication {
    private String mAppkey;
    private Context mContext;
    private Object s_securityGuardManagerObj = null;
    private Object s_secureSignatureCompObj = null;
    private Class s_securityGuardParamContextClz = null;
    private Field s_securityGuardParamContext_appKey = null;
    private Field s_securityGuardParamContext_paramMap = null;
    private Field s_securityGuardParamContext_requestType = null;
    private Method s_signRequestMethod = null;
    private int s_secureIndex = 1;
    private boolean mBInitSecurityCheck = false;

    public String getAppkey() {
        return this.mAppkey;
    }

    public RestSecuritySDKRequestAuthentication(Context context, String str) {
        this.mAppkey = null;
        this.mContext = context;
        this.mAppkey = str;
    }

    private synchronized void _initSecurityCheck() {
        Class<?> cls;
        Method method;
        boolean zBooleanValue;
        if (this.mBInitSecurityCheck) {
            return;
        }
        Class<?> cls2 = null;
        try {
            cls = Class.forName("com.taobao.wireless.security.sdk.SecurityGuardManager");
        } catch (Throwable unused) {
            cls = null;
        }
        try {
            this.s_securityGuardManagerObj = cls.getMethod("getInstance", Context.class).invoke(null, this.mContext);
            this.s_secureSignatureCompObj = cls.getMethod("getSecureSignatureComp", new Class[0]).invoke(this.s_securityGuardManagerObj, new Object[0]);
        } catch (Throwable unused2) {
            LogUtil.i("initSecurityCheck failure, It's ok ");
        }
        if (cls != null) {
            try {
                Class<?> cls3 = Class.forName("com.taobao.wireless.security.sdk.SecurityGuardParamContext");
                this.s_securityGuardParamContextClz = cls3;
                this.s_securityGuardParamContext_appKey = cls3.getDeclaredField("appKey");
                this.s_securityGuardParamContext_paramMap = this.s_securityGuardParamContextClz.getDeclaredField("paramMap");
                this.s_securityGuardParamContext_requestType = this.s_securityGuardParamContextClz.getDeclaredField("requestType");
                try {
                    method = cls.getMethod("isOpen", new Class[0]);
                } catch (Throwable unused3) {
                    LogUtil.i("initSecurityCheck failure, It's ok");
                    method = null;
                }
                if (method != null) {
                    zBooleanValue = ((Boolean) method.invoke(this.s_securityGuardManagerObj, new Object[0])).booleanValue();
                } else {
                    try {
                        cls2 = Class.forName("com.taobao.wireless.security.sdk.securitybody.ISecurityBodyComponent");
                    } catch (Throwable unused4) {
                        LogUtil.i("initSecurityCheck failure, It's ok");
                    }
                    zBooleanValue = cls2 == null;
                }
                this.s_secureIndex = zBooleanValue ? 1 : 12;
                this.s_signRequestMethod = Class.forName("com.taobao.wireless.security.sdk.securesignature.ISecureSignatureComponent").getMethod("signRequest", this.s_securityGuardParamContextClz);
            } catch (Throwable unused5) {
                LogUtil.i("initSecurityCheck failure, It's ok");
            }
            this.mBInitSecurityCheck = true;
            return;
        }
        this.mBInitSecurityCheck = true;
        return;
    }

    public String getSign(String str) {
        Class cls;
        if (!this.mBInitSecurityCheck) {
            _initSecurityCheck();
        }
        if (this.mAppkey == null) {
            LogUtil.e("RestSecuritySDKRequestAuthentication:getSign There is no appkey,please check it!");
            return null;
        }
        if (str == null || this.s_securityGuardManagerObj == null || (cls = this.s_securityGuardParamContextClz) == null || this.s_securityGuardParamContext_appKey == null || this.s_securityGuardParamContext_paramMap == null || this.s_securityGuardParamContext_requestType == null || this.s_signRequestMethod == null || this.s_secureSignatureCompObj == null) {
            return null;
        }
        try {
            Object objNewInstance = cls.newInstance();
            this.s_securityGuardParamContext_appKey.set(objNewInstance, this.mAppkey);
            ((Map) this.s_securityGuardParamContext_paramMap.get(objNewInstance)).put("INPUT", str);
            this.s_securityGuardParamContext_requestType.set(objNewInstance, Integer.valueOf(this.s_secureIndex));
            return (String) this.s_signRequestMethod.invoke(this.s_secureSignatureCompObj, objNewInstance);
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
