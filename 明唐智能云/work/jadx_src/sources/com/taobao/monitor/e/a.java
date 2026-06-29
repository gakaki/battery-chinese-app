package com.taobao.monitor.e;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import java.io.FileInputStream;
import java.util.Iterator;
import java.util.List;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: ProcessUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public final class a {
    private static String j;

    public static String b() throws Throwable {
        Context context = com.taobao.monitor.a.a().context();
        if (TextUtils.isEmpty(j)) {
            String strC = c();
            if (TextUtils.isEmpty(strC) && context != null) {
                strC = a(context);
            }
            j = strC;
        }
        return j;
    }

    private static String c() throws Throwable {
        FileInputStream fileInputStream;
        int i;
        byte[] bArr = new byte[1024];
        FileInputStream fileInputStream2 = null;
        try {
            fileInputStream = new FileInputStream("/proc/" + Process.myPid() + "/cmdline");
        } catch (Exception unused) {
            fileInputStream = null;
        } catch (Throwable th) {
            th = th;
        }
        try {
            i = fileInputStream.read(bArr);
            try {
                fileInputStream.close();
            } catch (Exception unused2) {
            }
        } catch (Exception unused3) {
            if (fileInputStream != null) {
                try {
                    fileInputStream.close();
                } catch (Exception unused4) {
                }
            }
            i = 0;
        } catch (Throwable th2) {
            th = th2;
            fileInputStream2 = fileInputStream;
            if (fileInputStream2 != null) {
                try {
                    fileInputStream2.close();
                } catch (Exception unused5) {
                }
            }
            throw th;
        }
        if (i > 0) {
            return new String(bArr, 0, i).trim();
        }
        return null;
    }

    private static String a(Context context) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        if (context == null) {
            return null;
        }
        String str = j;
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
                j = next.processName;
                break;
            }
        }
        return j;
    }
}
