package com.taobao.monitor.impl.util;

import android.os.Process;
import java.io.File;

/* JADX INFO: compiled from: ProcessUtils.java */
/* JADX INFO: loaded from: classes2.dex */
public class d {
    public static long b() {
        File file = new File("/proc/" + Process.myPid() + "/comm");
        if (file.exists()) {
            return file.lastModified();
        }
        return -1L;
    }
}
