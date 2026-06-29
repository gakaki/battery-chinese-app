package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kb */
/* JADX INFO: compiled from: NativeCrashHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0764kb {

    /* JADX INFO: renamed from: com.amap.api.col.3sl.kb$a */
    /* JADX INFO: compiled from: NativeCrashHandler.java */
    static class a {

        /* JADX INFO: renamed from: a */
        public static C0764kb f1965a = new C0764kb();
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0067  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean m2948a(Context context, String str, String str2, List<C0728it> list, boolean z, C0728it c0728it) {
        String string;
        C0728it c0728it2 = null;
        if (str2 != null) {
            for (Thread thread : Thread.getAllStackTraces().keySet()) {
                if (thread != null && !TextUtils.isEmpty(thread.getName()) && (str2.contains(thread.getName()) || thread.getName().contains(str2))) {
                    StackTraceElement[] stackTrace = thread.getStackTrace();
                    if (stackTrace == null) {
                        string = "";
                    } else {
                        StringBuffer stringBuffer = new StringBuffer();
                        for (StackTraceElement stackTraceElement : stackTrace) {
                            stringBuffer.append("at ");
                            stringBuffer.append(stackTraceElement);
                            stringBuffer.append("<br />");
                        }
                        string = stringBuffer.toString();
                    }
                }
            }
            string = null;
        }
        if (!TextUtils.isEmpty(string)) {
            int i = 0;
            loop2: while (true) {
                if (list == null || i >= list.size()) {
                    break;
                }
                C0728it c0728it3 = list.get(i);
                if (c0728it3 != null) {
                    String[] strArrM2639f = c0728it3.m2639f();
                    for (String str3 : strArrM2639f) {
                        if (!TextUtils.isEmpty(strArrM2639f[i]) && string.contains(str3)) {
                            c0728it2 = c0728it3;
                            break loop2;
                        }
                    }
                }
                i++;
            }
        }
        if (z && c0728it2 == null) {
            return false;
        }
        String str4 = str + "<br />" + string;
        if (str2 == null) {
            str2 = "";
        }
        String[] strArr = {"AMapPboRenderThread", "GLThread", "AMapGlRenderThread", "AMapThreadUtil", "GNaviMap", "main"};
        JSONArray jSONArray = new JSONArray();
        for (Thread thread2 : Thread.getAllStackTraces().keySet()) {
            if (thread2 != null && !str2.equals(thread2.getName())) {
                for (int i2 = 0; i2 < 6; i2++) {
                    String str5 = strArr[i2];
                    String name = thread2.getName();
                    if (!TextUtils.isEmpty(str5) && !TextUtils.isEmpty(name) && ((str5.contains(name) || name.contains(str5)) && m2947a(thread2) != null)) {
                        jSONArray.put(m2947a(thread2));
                    }
                }
            }
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("crashStack", str4);
            jSONObject.put("backStacks", jSONArray);
        } catch (Throwable unused) {
        }
        String string2 = jSONObject.toString();
        if (TextUtils.isEmpty(string2)) {
            return false;
        }
        if (z || c0728it2 != null) {
            C0759jx.m2887a(context, c0728it2, string2, "NATIVE_CRASH_CLS_NAME", "NATIVE_CRASH_MHD_NAME");
            return true;
        }
        C0759jx.m2892b(context, c0728it, string2, "NATIVE_APP_CRASH_CLS_NAME", "NATIVE_CRASH_MHD_NAME");
        return true;
    }

    /* JADX INFO: renamed from: a */
    private static JSONObject m2947a(Thread thread) {
        if (thread == null || thread.getStackTrace() == null) {
            return null;
        }
        StackTraceElement[] stackTrace = thread.getStackTrace();
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("threadId", thread.getId());
            jSONObject.put("threadName", thread.getName());
            jSONObject.put("threadGroup", thread.getThreadGroup());
            StringBuffer stringBuffer = new StringBuffer();
            for (StackTraceElement stackTraceElement : stackTrace) {
                stringBuffer.append(stackTraceElement);
                stringBuffer.append("<br />");
            }
            jSONObject.put("stacks", stringBuffer.toString());
        } catch (Throwable unused) {
        }
        return jSONObject;
    }
}
