package com.taobao.tao.log.godeye.memorydump.dump;

import android.os.Debug;

/* JADX INFO: loaded from: classes2.dex */
public class MemoryDump {

    public interface MemoryDumpCallBack {
        void dumpError();

        void dumpSuccess(String str);
    }

    public static synchronized void dumpHprof(String str, MemoryDumpCallBack memoryDumpCallBack) {
        if (str == null) {
            return;
        }
        try {
            MemoryFileZip.deleteFile(str);
            Debug.dumpHprofData(str);
            if (memoryDumpCallBack != null) {
                memoryDumpCallBack.dumpSuccess(str);
            }
        } catch (Throwable unused) {
            MemoryFileZip.deleteFile(str);
            if (memoryDumpCallBack != null) {
                memoryDumpCallBack.dumpError();
            }
        }
    }
}
