package anet.channel;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Process;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import anet.channel.entity.ENV;
import anet.channel.strategy.StrategyCenter;
import anet.channel.strategy.dispatch.AmdcRuntimeInfo;
import anet.channel.strategy.dispatch.DispatchConstants;
import anet.channel.util.ALog;
import anet.channel.util.Utils;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class GlobalAppRuntimeInfo {
    private static Context a;
    private static String e;
    private static String f;
    private static String g;
    private static volatile long k;
    private static String l;
    private static ENV b = ENV.ONLINE;
    private static String c = "";
    private static String d = "";
    private static volatile boolean h = true;
    private static SharedPreferences i = null;
    private static volatile CopyOnWriteArrayList<String> j = null;

    public static void setContext(Context context) {
        a = context;
        if (context != null) {
            if (TextUtils.isEmpty(d)) {
                d = Utils.getProcessName(context, Process.myPid());
            }
            if (TextUtils.isEmpty(c)) {
                c = Utils.getMainProcessName(context);
            }
            if (i == null) {
                SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
                i = defaultSharedPreferences;
                f = defaultSharedPreferences.getString("UserId", null);
            }
            ALog.e("awcn.GlobalAppRuntimeInfo", "", null, "CurrentProcess", d, "TargetProcess", c);
        }
    }

    public static Context getContext() {
        return a;
    }

    public static void setTargetProcess(String str) {
        c = str;
    }

    public static boolean isTargetProcess() {
        if (TextUtils.isEmpty(c) || TextUtils.isEmpty(d)) {
            return true;
        }
        return c.equalsIgnoreCase(d);
    }

    public static boolean isTargetProcess(String str) {
        if (TextUtils.isEmpty(c) || TextUtils.isEmpty(str)) {
            return true;
        }
        return c.equalsIgnoreCase(str);
    }

    public static String getCurrentProcess() {
        return d;
    }

    public static void setCurrentProcess(String str) {
        d = str;
    }

    public static void setEnv(ENV env) {
        b = env;
    }

    public static ENV getEnv() {
        return b;
    }

    public static void setTtid(String str) {
        e = str;
        try {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            int iIndexOf = str.indexOf("@");
            String strSubstring = null;
            String strSubstring2 = iIndexOf != -1 ? str.substring(0, iIndexOf) : null;
            String strSubstring3 = str.substring(iIndexOf + 1);
            int iLastIndexOf = strSubstring3.lastIndexOf("_");
            if (iLastIndexOf != -1) {
                String strSubstring4 = strSubstring3.substring(0, iLastIndexOf);
                strSubstring = strSubstring3.substring(iLastIndexOf + 1);
                strSubstring3 = strSubstring4;
            }
            l = strSubstring;
            AmdcRuntimeInfo.setAppInfo(strSubstring3, strSubstring, strSubstring2);
        } catch (Exception unused) {
        }
    }

    public static String getTtid() {
        return e;
    }

    public static void setUserId(String str) {
        String str2 = f;
        if (str2 == null || !str2.equals(str)) {
            f = str;
            StrategyCenter.getInstance().forceRefreshStrategy(DispatchConstants.getAmdcServerDomain());
            SharedPreferences sharedPreferences = i;
            if (sharedPreferences != null) {
                sharedPreferences.edit().putString("UserId", str).apply();
            }
        }
    }

    public static String getUserId() {
        return f;
    }

    public static void setUtdid(String str) {
        String str2 = g;
        if (str2 == null || !str2.equals(str)) {
            g = str;
        }
    }

    public static String getUtdid() {
        Context context;
        if (g == null && (context = a) != null) {
            g = Utils.getDeviceId(context);
        }
        return g;
    }

    public static void setBackground(boolean z) {
        h = z;
    }

    public static boolean isAppBackground() {
        if (a == null) {
            return true;
        }
        return h;
    }

    public static void addBucketInfo(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || str.length() > 32 || str2.length() > 32) {
            return;
        }
        synchronized (GlobalAppRuntimeInfo.class) {
            if (j == null) {
                j = new CopyOnWriteArrayList<>();
            }
            j.add(str);
            j.add(str2);
        }
    }

    public static CopyOnWriteArrayList<String> getBucketInfo() {
        return j;
    }

    @Deprecated
    public static void setInitTime(long j2) {
        k = j2;
    }

    @Deprecated
    public static long getInitTime() {
        return k;
    }

    @Deprecated
    public static int getStartType() {
        anet.channel.fulltrace.b sceneInfo = anet.channel.fulltrace.a.a().getSceneInfo();
        if (sceneInfo != null) {
            return sceneInfo.a;
        }
        return -1;
    }
}
