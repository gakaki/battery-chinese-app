package com.ali.telescope.internal.plugins.d;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Debug;
import android.os.Process;
import com.ali.telescope.data.DeviceInfoManager;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.m;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: MemoryTracker.java */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public static volatile c a;

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static c m24a(Context context) {
        Debug.MemoryInfo memoryInfoA = a(context);
        if (memoryInfoA != null) {
            c cVar = new c();
            cVar.a = m.getTime();
            cVar.o = memoryInfoA.getTotalPss() / 1024;
            int i = memoryInfoA.dalvikPss / 1024;
            if (i == 0) {
                i = (((int) Runtime.getRuntime().totalMemory()) / 1024) / 1024;
            }
            cVar.dalvikPss = i;
            int nativeHeapSize = memoryInfoA.nativePss / 1024;
            if (nativeHeapSize == 0) {
                nativeHeapSize = (((int) Debug.getNativeHeapSize()) / 1024) / 1024;
            }
            cVar.nativePss = nativeHeapSize;
            TelescopeLog.i("memory", "memoryRecord.dalvikPss:", Integer.valueOf(cVar.dalvikPss), "memoryRecord.nativePss:", Integer.valueOf(cVar.nativePss), "memoryRecord.totalPss:", Integer.valueOf(cVar.o));
            a = cVar;
            return cVar;
        }
        a = null;
        return null;
    }

    public static c a() {
        return a;
    }

    private static Debug.MemoryInfo a(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME);
        if (activityManager == null) {
            return null;
        }
        if (DeviceInfoManager.instance().getApiLevel() >= 23) {
            Debug.MemoryInfo[] processMemoryInfo = activityManager.getProcessMemoryInfo(new int[]{Process.myPid()});
            if (processMemoryInfo != null) {
                return processMemoryInfo[0];
            }
            return null;
        }
        Debug.MemoryInfo memoryInfo = new Debug.MemoryInfo();
        Debug.getMemoryInfo(memoryInfo);
        if (memoryInfo.getTotalPrivateDirty() != 0) {
            return memoryInfo;
        }
        Debug.getMemoryInfo(memoryInfo);
        return memoryInfo;
    }
}
