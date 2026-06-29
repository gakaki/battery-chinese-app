package com.g.gysdk.a;

import android.content.Context;
import com.getui.gtc.dim.Caller;
import com.getui.gtc.dim.DimManager;
import com.getui.gtc.dim.DimRequest;

/* JADX INFO: loaded from: classes.dex */
public class am {
    public static String a() {
        try {
            Class<?> cls = Class.forName("com.igexin.sdk.PushManager");
            Object objInvoke = cls.getDeclaredMethod("getClientid", Context.class).invoke(cls.getDeclaredMethod("getInstance", null).invoke(null, null), d.c());
            return objInvoke != null ? (String) objInvoke : "";
        } catch (Throwable unused) {
            return "";
        }
    }

    public static String a(String str) {
        String str2 = (String) DimManager.getInstance().get(new DimRequest.Builder().key(str).useExpiredCacheForReserve(true).caller(Caller.GY).build());
        return str2 == null ? "" : str2;
    }

    public static String b() {
        try {
            Class<?> cls = Class.forName("com.getui.oneid.OneIDManager");
            Object objInvoke = cls.getDeclaredMethod("getOneResponse", null).invoke(cls.getDeclaredMethod("getInstance", null).invoke(null, null), null);
            if (objInvoke == null) {
                return "";
            }
            Object objInvoke2 = Class.forName("com.getui.oneid.OneResponse").getDeclaredMethod("getOneAID", null).invoke(objInvoke, null);
            return objInvoke2 instanceof String ? (String) objInvoke2 : "";
        } catch (Throwable unused) {
            return "";
        }
    }
}
