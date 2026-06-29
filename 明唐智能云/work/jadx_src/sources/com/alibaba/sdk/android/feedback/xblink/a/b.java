package com.alibaba.sdk.android.feedback.xblink.a;

import android.os.Build;
import android.util.LruCache;
import com.huawei.hms.utils.FileUtil;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static b a;
    private LruCache b;

    public b() {
        int iMaxMemory = (int) (Runtime.getRuntime().maxMemory() / FileUtil.LOCAL_REPORT_FILE_MAX_SIZE);
        if (Build.VERSION.SDK_INT > 11) {
            this.b = new c(this, iMaxMemory);
        }
    }

    public static synchronized b a() {
        if (a == null) {
            a = new b();
        }
        return a;
    }

    public void b() {
        LruCache lruCache = this.b;
        if (lruCache != null) {
            lruCache.evictAll();
        }
    }
}
