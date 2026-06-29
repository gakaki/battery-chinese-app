package io.dcloud.p036e;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Environment;
import android.os.StatFs;

/* JADX INFO: renamed from: io.dcloud.e.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2054a {

    /* JADX INFO: renamed from: io.dcloud.e.a$a */
    public static class a {

        /* JADX INFO: renamed from: a */
        public long f5272a;

        /* JADX INFO: renamed from: b */
        public long f5273b;

        /* JADX INFO: renamed from: c */
        public long f5274c;

        /* JADX INFO: renamed from: d */
        public long f5275d;
    }

    /* JADX INFO: renamed from: a */
    public static long m5610a() {
        StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
        return ((long) statFs.getAvailableBlocks()) * ((long) statFs.getBlockSize());
    }

    /* JADX INFO: renamed from: b */
    public static long m5612b() {
        StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
        return ((long) statFs.getBlockCount()) * ((long) statFs.getBlockSize());
    }

    /* JADX INFO: renamed from: a */
    public static a m5611a(Context context) {
        a aVar = new a();
        try {
            ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            aVar.f5273b = memoryInfo.availMem;
            aVar.f5272a = memoryInfo.totalMem;
            aVar.f5274c = m5610a();
            aVar.f5275d = m5612b();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return aVar;
    }
}
