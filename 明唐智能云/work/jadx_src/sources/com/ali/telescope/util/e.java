package com.ali.telescope.util;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import java.io.FileInputStream;
import java.util.Iterator;
import java.util.List;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: ProcessUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class e {
    private static String p;

    public static String getProcessName(Context context) throws Throwable {
        if (TextUtils.isEmpty(p)) {
            String strD = d(context);
            if (TextUtils.isEmpty(strD)) {
                strD = a();
            }
            p = strD;
        }
        return p;
    }

    public static String c(Context context) throws Throwable {
        String processName = getProcessName(context);
        return !TextUtils.isEmpty(processName) ? processName.replace(context.getPackageName(), "").replace(":", "") : "";
    }

    private static String d(Context context) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        if (context == null) {
            return null;
        }
        String str = p;
        if (str != null) {
            return str;
        }
        int iMyPid = Process.myPid();
        ActivityManager activityManager = (ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME);
        if (activityManager == null || (runningAppProcesses = activityManager.getRunningAppProcesses()) == null) {
            return null;
        }
        Iterator<ActivityManager.RunningAppProcessInfo> it = runningAppProcesses.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            ActivityManager.RunningAppProcessInfo next = it.next();
            if (next != null && next.pid == iMyPid) {
                p = next.processName;
                break;
            }
        }
        return p;
    }

    private static String a() throws Throwable {
        FileInputStream fileInputStream;
        int i;
        byte[] bArr = new byte[1024];
        FileInputStream fileInputStream2 = null;
        try {
            fileInputStream = new FileInputStream("/proc/" + Process.myPid() + "/cmdline");
            try {
                try {
                    i = fileInputStream.read(bArr);
                    d.closeQuietly(fileInputStream);
                } catch (Exception e) {
                    e = e;
                    TelescopeLog.w("ProcessUtils", e);
                    d.closeQuietly(fileInputStream);
                    i = 0;
                }
            } catch (Throwable th) {
                th = th;
                fileInputStream2 = fileInputStream;
                d.closeQuietly(fileInputStream2);
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            fileInputStream = null;
        } catch (Throwable th2) {
            th = th2;
            d.closeQuietly(fileInputStream2);
            throw th;
        }
        if (i > 0) {
            return new String(bArr, 0, i).trim();
        }
        return null;
    }
}
