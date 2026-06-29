package com.ali.ha.fulltrace.dump;

import android.app.Application;
import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.ali.ha.fulltrace.FTHeader;
import com.ali.ha.fulltrace.FileUtils;
import com.ali.ha.fulltrace.FulltraceGlobal;
import com.ali.ha.fulltrace.IReportEvent;
import com.ali.ha.fulltrace.IReportRawByteEvent;
import com.ali.ha.fulltrace.ProtocolConstants;
import com.ali.ha.fulltrace.logger.Logger;
import java.io.File;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class DumpManager {
    public static final String LOG_PATH = "log";
    public static final String TAG = "FULLTRACE";
    private static volatile byte initState = -1;
    public static long session;
    private volatile boolean isInited;

    /* JADX INFO: Access modifiers changed from: private */
    public native void appendBytesBody(short s, long j, byte[] bArr);

    /* JADX INFO: Access modifiers changed from: private */
    public native void appendNoBody(short s, long j);

    private native boolean init(String str, String str2, HashMap<String, String> map, HashMap<String, String> map2, HashMap<String, String> map3);

    private native void trim(String str, String str2);

    private DumpManager() {
        this.isInited = false;
    }

    public static final DumpManager getInstance() {
        return SingleInstanceHolder.sInstance;
    }

    private static final class SingleInstanceHolder {
        private static final DumpManager sInstance = new DumpManager();

        private SingleInstanceHolder() {
        }
    }

    public void append(final IReportEvent iReportEvent) {
        if (initState == 1) {
            Logger.e(TAG, "Appending, but so was loaded failed!");
        } else {
            runInReportThread(new Runnable() { // from class: com.ali.ha.fulltrace.dump.DumpManager.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (iReportEvent instanceof IReportRawByteEvent) {
                            byte[] body = ((IReportRawByteEvent) iReportEvent).getBody();
                            long time = iReportEvent.getTime();
                            short type = iReportEvent.getType();
                            Logger.d(DumpManager.TAG, "send rawBody type: 0x" + Integer.toHexString(type) + ", time:" + time + ", Body:" + body);
                            if (body != null) {
                                DumpManager.this.appendBytesBody(type, time, body);
                            }
                        } else if (iReportEvent instanceof IReportEvent) {
                            Logger.d(DumpManager.TAG, "send nobody type: 0x" + Integer.toHexString(iReportEvent.getType()));
                            DumpManager.this.appendNoBody(iReportEvent.getType(), iReportEvent.getTime());
                        }
                    } catch (Throwable th) {
                        Logger.e("native method not found.\n" + th, new Object[0]);
                    }
                }
            });
        }
    }

    private void runInReportThread(Runnable runnable) {
        FulltraceGlobal.instance().dumpHandler().post(runnable);
    }

    public void initTraceLog(Application application, HashMap<String, String> map, HashMap<String, String> map2) {
        if (this.isInited) {
            return;
        }
        this.isInited = true;
        if (initState == 1) {
            Log.e(TAG, "initing, but so was loaded failed!");
            return;
        }
        HashMap<String, String> typeDescriptor = ProtocolConstants.getTypeDescriptor();
        String pathPrefix = getPathPrefix(application);
        String pathCachPrefix = getPathCachPrefix(application);
        session = System.currentTimeMillis();
        if (init(pathCachPrefix + File.separator + session, pathPrefix + File.separator + session, map, map2, typeDescriptor)) {
            initState = (byte) 0;
        } else {
            initState = (byte) 2;
        }
    }

    public void trimHotdataBeforeUpload(String str, String str2) {
        if (initState == 1) {
            Log.e(TAG, "Triming, but so was loaded failed!");
        } else {
            if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                return;
            }
            trim(str, str2);
        }
    }

    public static String getPathPrefix(Context context) {
        String strReplace = FTHeader.processName.replace(':', '.');
        if (TextUtils.isEmpty(strReplace)) {
            return "";
        }
        return FileUtils.getFulltraceCachePath(context, "log" + File.separator + strReplace);
    }

    public static String getPathCachPrefix(Context context) {
        String strReplace = FTHeader.processName.replace(':', '.');
        if (TextUtils.isEmpty(strReplace)) {
            return "";
        }
        return FileUtils.getFulltraceDataPath(context, "log" + File.separator + strReplace);
    }

    static {
        try {
            System.loadLibrary("fulltrace");
        } catch (Throwable th) {
            th.printStackTrace();
            initState = (byte) 1;
        }
    }
}
