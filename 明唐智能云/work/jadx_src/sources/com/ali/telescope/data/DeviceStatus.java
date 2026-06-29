package com.ali.telescope.data;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Environment;
import android.os.StatFs;
import android.support.v4.media.session.PlaybackStateCompat;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStatus {
    public static int getStatusBarHeight(Context context) {
        try {
            Class<?> cls = Class.forName("com.android.internal.R$dimen");
            return context.getResources().getDimensionPixelSize(Integer.parseInt(cls.getField("status_bar_height").get(cls.newInstance()).toString()));
        } catch (Exception unused) {
            return 75;
        }
    }

    public static long getDeviceTotalAvailMemory(Context context) {
        long j;
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getMemoryInfo(memoryInfo);
        if (DeviceInfoManager.instance().getApiLevel() >= 16) {
            try {
                j = (memoryInfo.availMem / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID;
            } catch (Throwable th) {
                th.printStackTrace();
                j = 0;
            }
        } else {
            j = 0;
        }
        return j == 0 ? DeviceInfoManager.getTotalMemFromFile() : j;
    }

    public static int getStoreFreeSize() {
        try {
            StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
            return (int) (((statFs.getBlockSizeLong() * statFs.getAvailableBlocksLong()) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) / PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID);
        } catch (Exception unused) {
            return 0;
        }
    }
}
