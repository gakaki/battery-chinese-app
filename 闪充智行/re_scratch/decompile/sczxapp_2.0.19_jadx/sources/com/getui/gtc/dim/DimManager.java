package com.getui.gtc.dim;

import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.ProcessSwitchContract;
import com.getui.gtc.base.publish.Broker;
import com.getui.gtc.base.publish.Subscriber;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.dim.DimRequest;
import com.getui.gtc.dim.a;
import com.getui.gtc.dim.b.g;
import com.getui.gtc.dim.e.b;
import com.getui.gtc.dim.e.c;
import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class DimManager implements Subscriber {
    private static String methodName;

    static class a {
        private static final DimManager a = new DimManager();
    }

    private DimManager() {
    }

    private Bundle createBundle() {
        Bundle bundle = new Bundle();
        bundle.putString(ProcessSwitchContract.CLASS_NAME, getClass().getName());
        bundle.putString(ProcessSwitchContract.GET_INSTANCE, methodName);
        return bundle;
    }

    public static DimManager getInstance() {
        methodName = Thread.currentThread().getStackTrace()[2].getMethodName();
        return a.a;
    }

    private void notifyGdiLoadSuccess(Class<?> cls) {
        g gVarD = g.d();
        if (cls != null) {
            try {
                if (cls.getName().equals(new String(Base64.decode("Y29tLmdldHVpLmd0Yy5leHRlbnNpb24uZGlzdHJpYnV0aW9uLmdkaS5zdHViLlB1c2hFeHRlbnNpb24=", 2)))) {
                    gVarD.g = cls.getDeclaredMethod("get", Bundle.class);
                    gVarD.h = cls.getDeclaredMethod("updateRuntimeData", String.class);
                    return;
                }
            } catch (Throwable th) {
                b.b(th);
                return;
            }
        }
        throw new IllegalArgumentException("not support class:".concat(String.valueOf(cls)));
    }

    public Object get(DimRequest dimRequest) {
        if (!CommonUtil.isGtcProcess()) {
            Bundle bundleCreateBundle = createBundle();
            bundleCreateBundle.putString(ProcessSwitchContract.METHOD_NAME, "dim-1-1-1");
            bundleCreateBundle.putParcelable("dim-1-1-2", dimRequest);
            Object obj = Broker.getInstance().subscribe(bundleCreateBundle).get(ProcessSwitchContract.METHOD_RETURN);
            if (!(obj instanceof File)) {
                return obj;
            }
            try {
                byte[] bArrA = c.a((File) obj);
                ((File) obj).delete();
                return c.a(bArrA);
            } catch (Throwable unused) {
                return null;
            }
        }
        Object objA = a.C0063a.a.a(dimRequest, true);
        try {
            if ((objA instanceof String) && "dim-2-1-5-1".equals(dimRequest.getKey())) {
                String str = (String) objA;
                if ("HONOR".equalsIgnoreCase(Build.MANUFACTURER) && str.contains("#")) {
                    String[] strArrSplit = str.split("#");
                    if (strArrSplit.length == 2) {
                        if (!TextUtils.isEmpty(strArrSplit[1])) {
                            return strArrSplit[1];
                        }
                        if (!TextUtils.isEmpty(strArrSplit[0])) {
                            return strArrSplit[0];
                        }
                    }
                }
            }
            return objA;
        } catch (Throwable th) {
            b.a(th);
            return objA;
        }
    }

    @Deprecated
    public Object get(String str) {
        return get(new DimRequest.Builder().key(str).build());
    }

    public int getCallers() {
        if (CommonUtil.isGtcProcess()) {
            return g.d().c();
        }
        Bundle bundleCreateBundle = createBundle();
        bundleCreateBundle.putString(ProcessSwitchContract.METHOD_NAME, "dim-1-3-1");
        return Broker.getInstance().subscribe(bundleCreateBundle).getInt(ProcessSwitchContract.METHOD_RETURN);
    }

    public Object getSetting(String str, String str2) {
        if (CommonUtil.isGtcProcess()) {
            return a.C0063a.a.b(str, str2);
        }
        Bundle bundleCreateBundle = createBundle();
        bundleCreateBundle.putString(ProcessSwitchContract.METHOD_NAME, "dim-1-5-1");
        bundleCreateBundle.putString("dim-1-5-2", str);
        bundleCreateBundle.putString("dim-1-5-3", str2);
        return Broker.getInstance().subscribe(bundleCreateBundle).getSerializable(ProcessSwitchContract.METHOD_RETURN);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Incorrect condition in loop: B:45:0x0100 */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0102 A[DONT_GENERATE, LOOP:0: B:44:0x00fc->B:46:0x0102, LOOP_END] */
    @Override // com.getui.gtc.base.publish.Subscriber
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void receive(android.os.Bundle r6, android.os.Bundle r7) {
        /*
            Method dump skipped, instruction units count: 346
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.DimManager.receive(android.os.Bundle, android.os.Bundle):void");
    }

    public void set(String str, String str2, String str3) {
        if (CommonUtil.isGtcProcess()) {
            a.C0063a.a.a(str, str3);
            return;
        }
        Bundle bundleCreateBundle = createBundle();
        bundleCreateBundle.putString(ProcessSwitchContract.METHOD_NAME, "dim-1-2-1");
        bundleCreateBundle.putString("dim-1-2-2", str);
        bundleCreateBundle.putString("dim-1-2-3", str2);
        bundleCreateBundle.putString("dim-1-2-4", str3);
        Broker.getInstance().subscribe(bundleCreateBundle);
    }

    public boolean setAppDataProvider(Context context, AppDataProvider appDataProvider) {
        if (context == null) {
            Log.e("DimManager", "setAppDataProvider failed,because context==null");
            return false;
        }
        GtcProvider.setContext(context);
        g.d().a(appDataProvider);
        return true;
    }

    public boolean setSetting(Context context, String str, String str2, String str3) {
        if (context == null || str == null) {
            return false;
        }
        if (CommonUtil.isGtcProcess()) {
            return a.C0063a.a.a(str, str2, str3);
        }
        GtcProvider.setContext(context);
        Bundle bundleCreateBundle = createBundle();
        bundleCreateBundle.putString(ProcessSwitchContract.METHOD_NAME, "dim-1-4-1");
        bundleCreateBundle.putString("dim-1-4-2", str);
        bundleCreateBundle.putString("dim-1-4-3", str2);
        bundleCreateBundle.putString("dim-1-4-4", str3);
        return Broker.getInstance().subscribe(bundleCreateBundle).getBoolean(ProcessSwitchContract.METHOD_RETURN);
    }
}
