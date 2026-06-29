package com.taobao.weex.utils;

import android.text.TextUtils;
import android.util.Log;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.performance.WXStateRecord;
import io.dcloud.feature.uniapp.utils.AbsLogLevel;
import io.dcloud.weex.ConsoleLogUtils;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class WXLogUtils {
    private static final String CLAZZ_NAME_LOG_UTIL = "com.taobao.weex.devtools.common.LogUtil";
    public static final String WEEX_PERF_TAG = "weex_perf";
    public static final String WEEX_TAG = "weex";
    private static StringBuilder builder = new StringBuilder(50);
    private static HashMap<String, Class> clazzMaps;
    private static boolean isDebug;
    private static List<JsLogWatcher> jsLogWatcherList;
    private static LogWatcher sLogWatcher;

    public interface JsLogWatcher {
        void onJsLog(int i, String str);
    }

    public interface LogWatcher {
        void onLog(String str, String str2, String str3);
    }

    static {
        HashMap<String, Class> map = new HashMap<>(2);
        clazzMaps = map;
        isDebug = true;
        map.put(CLAZZ_NAME_LOG_UTIL, loadClass(CLAZZ_NAME_LOG_UTIL));
        jsLogWatcherList = new ArrayList();
    }

    /* JADX INFO: renamed from: d */
    public static void m5033d(String str) {
        m5034d("weex", str);
    }

    /* JADX INFO: renamed from: d */
    public static void m5034d(String str, String str2) {
        List<JsLogWatcher> list;
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        log(str, str2, LogLevel.DEBUG);
        if (!WXEnvironment.isApkDebugable() || !"jsLog".equals(str) || (list = jsLogWatcherList) == null || list.size() <= 0) {
            return;
        }
        for (JsLogWatcher jsLogWatcher : jsLogWatcherList) {
            String str3 = "__DEBUG";
            if (!str2.endsWith("__DEBUG")) {
                str3 = "__INFO";
                if (!str2.endsWith("__INFO")) {
                    str3 = "__WARN";
                    if (!str2.endsWith("__WARN")) {
                        str3 = "__ERROR";
                        if (!str2.endsWith("__ERROR")) {
                            jsLogWatcher.onJsLog(3, str2);
                        }
                    }
                }
            }
            jsLogWatcher.onJsLog(3, str2.replace(str3, ""));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m5035d(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            m5033d(str + getStackTrace(th));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m5036d(String str, byte[] bArr) {
        m5034d(str, new String(bArr));
    }

    /* JADX INFO: renamed from: e */
    public static void m5037e(String str) {
        m5038e("weex", str);
    }

    /* JADX INFO: renamed from: e */
    public static void m5038e(String str, String str2) {
        log(str, str2, LogLevel.ERROR);
    }

    /* JADX INFO: renamed from: e */
    public static void m5039e(String str, Throwable th) {
        m5037e(str + getStackTrace(th));
    }

    /* JADX INFO: renamed from: e */
    public static void m5040e(String str, byte[] bArr) {
        m5038e(str, new String(bArr));
    }

    public static void eTag(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            m5038e(str, getStackTrace(th));
        }
    }

    private static LogLevel getLogLevel(String str) {
        String strTrim = str.trim();
        strTrim.hashCode();
        strTrim.hashCode();
        switch (strTrim) {
            case "__INFO":
                return LogLevel.INFO;
            case "__WARN":
                return LogLevel.WARN;
            case "__LOG":
                return LogLevel.INFO;
            case "__DEBUG":
                return LogLevel.DEBUG;
            case "__ERROR":
                return LogLevel.ERROR;
            default:
                return LogLevel.DEBUG;
        }
    }

    public static String getStackTrace(Throwable th) throws Throwable {
        PrintWriter printWriter;
        if (th == null) {
            return "";
        }
        StringWriter stringWriter = null;
        try {
            StringWriter stringWriter2 = new StringWriter();
            try {
                printWriter = new PrintWriter(stringWriter2);
                try {
                    th.printStackTrace(printWriter);
                    printWriter.flush();
                    stringWriter2.flush();
                    try {
                        stringWriter2.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                    printWriter.close();
                    return stringWriter2.toString();
                } catch (Throwable th2) {
                    th = th2;
                    stringWriter = stringWriter2;
                    if (stringWriter != null) {
                        try {
                            stringWriter.close();
                        } catch (IOException e2) {
                            e2.printStackTrace();
                        }
                    }
                    if (printWriter == null) {
                        throw th;
                    }
                    printWriter.close();
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                printWriter = null;
            }
        } catch (Throwable th4) {
            th = th4;
            printWriter = null;
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m5041i(String str) {
        m5042i("weex", str);
    }

    /* JADX INFO: renamed from: i */
    public static void m5042i(String str, String str2) {
        log(str, str2, LogLevel.INFO);
    }

    /* JADX INFO: renamed from: i */
    public static void m5043i(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            info(str + getStackTrace(th));
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m5044i(String str, byte[] bArr) {
        m5042i(str, new String(bArr));
    }

    public static void info(String str) {
        m5042i("weex", str);
    }

    private static Class loadClass(String str) {
        try {
            Class<?> cls = Class.forName(str);
            try {
                clazzMaps.put(str, cls);
                return cls;
            } catch (ClassNotFoundException unused) {
                return cls;
            }
        } catch (ClassNotFoundException unused2) {
            return null;
        }
    }

    private static void log(String str, String str2, AbsLogLevel absLogLevel) {
        if (TextUtils.isEmpty(str2) || TextUtils.isEmpty(str) || absLogLevel == null || TextUtils.isEmpty(absLogLevel.getName()) || !isDebug) {
            return;
        }
        if (absLogLevel == LogLevel.ERROR && !TextUtils.isEmpty(str2) && str2.contains("IPCException")) {
            WXStateRecord.getInstance().recordIPCException("ipc", str2);
        }
        ConsoleLogUtils.consoleLog(str, str2, absLogLevel);
        LogWatcher logWatcher = sLogWatcher;
        if (logWatcher != null) {
            logWatcher.onLog(absLogLevel.getName(), str, str2);
        }
        if (WXEnvironment.isApkDebugable()) {
            if (absLogLevel.getValue() - WXEnvironment.sLogLevel.getValue() >= 0) {
                Log.println(absLogLevel.getPriority(), str, str2);
                writeConsoleLog(absLogLevel.getName(), str2);
                return;
            }
            return;
        }
        if (absLogLevel.getValue() - LogLevel.WARN.getValue() < 0 || absLogLevel.getValue() - WXEnvironment.sLogLevel.getValue() < 0) {
            return;
        }
        Log.println(absLogLevel.getPriority(), str, str2);
    }

    /* JADX INFO: renamed from: p */
    public static void m5045p(String str) {
        m5034d(WEEX_PERF_TAG, str);
    }

    /* JADX INFO: renamed from: p */
    public static void m5046p(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            m5045p(str + getStackTrace(th));
        }
    }

    public static void performance(String str, byte[] bArr) {
    }

    public static void renderPerformanceLog(String str, long j) {
        if (WXEnvironment.isApkDebugable()) {
            return;
        }
        WXEnvironment.isPerf();
    }

    public static void setIsDebug(boolean z) {
        isDebug = z;
    }

    public static void setJsLogWatcher(JsLogWatcher jsLogWatcher) {
        if (jsLogWatcherList.contains(jsLogWatcher)) {
            return;
        }
        jsLogWatcherList.add(jsLogWatcher);
    }

    public static void setLogWatcher(LogWatcher logWatcher) {
        sLogWatcher = logWatcher;
    }

    /* JADX INFO: renamed from: v */
    public static void m5047v(String str) {
        m5048v("weex", str);
    }

    /* JADX INFO: renamed from: v */
    public static void m5048v(String str, String str2) {
        log(str, str2, LogLevel.VERBOSE);
    }

    /* JADX INFO: renamed from: v */
    public static void m5049v(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            m5047v(str + getStackTrace(th));
        }
    }

    /* JADX INFO: renamed from: w */
    public static void m5050w(String str) {
        m5051w("weex", str);
    }

    /* JADX INFO: renamed from: w */
    public static void m5051w(String str, String str2) {
        log(str, str2, LogLevel.WARN);
    }

    /* JADX INFO: renamed from: w */
    public static void m5052w(String str, Throwable th) {
        m5050w(str + getStackTrace(th));
    }

    /* JADX INFO: renamed from: w */
    public static void m5053w(String str, byte[] bArr) {
        m5051w(str, new String(bArr));
    }

    private static void writeConsoleLog(String str, String str2) {
        if (WXEnvironment.isApkDebugable()) {
            try {
                Class cls = clazzMaps.get(CLAZZ_NAME_LOG_UTIL);
                if (cls != null) {
                    cls.getMethod("log", String.class, String.class).invoke(cls, str, str2);
                }
            } catch (Exception unused) {
                Log.d("weex", "LogUtil not found!");
            }
        }
    }

    public static void wtf(String str) {
        wtf("weex", str);
    }

    public static void wtf(String str, String str2) {
        log(str, str2, LogLevel.WTF);
    }

    public static void wtf(String str, Throwable th) {
        if (WXEnvironment.isApkDebugable()) {
            wtf(str + getStackTrace(th));
        }
    }
}
