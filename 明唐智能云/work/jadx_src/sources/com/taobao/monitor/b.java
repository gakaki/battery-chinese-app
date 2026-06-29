package com.taobao.monitor;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.taobao.android.tlog.protocol.Constants;
import com.taobao.monitor.procedure.Header;
import com.taobao.monitor.procedure.ProcedureFactoryProxy;
import com.taobao.monitor.procedure.ProcedureManagerProxy;
import com.umeng.commonsdk.framework.UMModuleRegister;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: compiled from: ProcedureLauncher.java */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    private static boolean a = false;

    /* JADX INFO: compiled from: ProcedureLauncher.java */
    private interface a<T> {
        T call();
    }

    public static void a(Context context, Map<String, Object> map) {
        if (a) {
            return;
        }
        a = true;
        com.taobao.monitor.a.a().a(context);
        b(context, map);
        ProcedureManagerProxy.PROXY.setReal(com.taobao.monitor.a.f337a);
        ProcedureFactoryProxy.PROXY.setReal(com.taobao.monitor.a.a);
    }

    private static void b(Context context, Map<String, Object> map) {
        Header.appId = context.getPackageName();
        Header.appKey = a(map.get("onlineAppKey"), "12278902");
        Header.appBuild = a(map.get(Constants.KEY_APP_BUILD), "");
        Header.appVersion = a(map.get("appVersion"), new a<String>() { // from class: com.taobao.monitor.b.1
            @Override // com.taobao.monitor.b.a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public String call() {
                Context context2 = com.taobao.monitor.a.a().context();
                try {
                    return context2.getPackageManager().getPackageInfo(context2.getPackageName(), 0).versionName;
                } catch (Exception e) {
                    e.printStackTrace();
                    return "unknown";
                }
            }
        });
        Header.appPatch = a(map.get("appPatch"), "");
        Header.channel = a(map.get("channel"), "");
        Header.utdid = a(map.get("deviceId"), "");
        Header.brand = Build.BRAND;
        Header.deviceModel = Build.MODEL;
        String[] strArrA = a();
        if (!TextUtils.isEmpty(strArrA[0])) {
            Header.osVersion = strArrA[0];
            Header.os = strArrA[1];
        } else {
            Header.osVersion = Build.VERSION.RELEASE;
            Header.os = DispatchConstants.ANDROID;
        }
        Header.processName = a(map.get(UMModuleRegister.PROCESS), new a<String>() { // from class: com.taobao.monitor.b.2
            @Override // com.taobao.monitor.b.a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public String call() {
                return com.taobao.monitor.e.a.b();
            }
        });
        Header.session = String.valueOf(System.currentTimeMillis());
        Header.ttid = a(map.get(com.taobao.accs.common.Constants.KEY_TTID), "");
    }

    private static String a(Object obj, String str) {
        if (obj instanceof String) {
            String str2 = (String) obj;
            if (!TextUtils.isEmpty(str2)) {
                return str2;
            }
        }
        return str;
    }

    private static String a(Object obj, a<String> aVar) {
        if (obj instanceof String) {
            String str = (String) obj;
            if (!TextUtils.isEmpty(str)) {
                return str;
            }
        }
        return aVar.call();
    }

    private static String[] a() {
        String str;
        String str2 = null;
        try {
            Method method = Class.forName("android.os.SystemProperties").getMethod("get", String.class);
            str = (String) method.invoke(null, "ro.yunos.version");
            try {
                str2 = (String) method.invoke(null, "java.vm.name");
            } catch (Exception e) {
                e = e;
                e.printStackTrace();
            }
        } catch (Exception e2) {
            e = e2;
            str = null;
        }
        return new String[]{str, str2};
    }
}
