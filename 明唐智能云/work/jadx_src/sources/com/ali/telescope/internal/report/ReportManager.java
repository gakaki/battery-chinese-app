package com.ali.telescope.internal.report;

import android.app.Application;
import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.ali.telescope.base.report.IReportBean;
import com.ali.telescope.base.report.IReportErrorBean;
import com.ali.telescope.base.report.IReportRawByteBean;
import com.ali.telescope.base.report.IReportStringBean;
import com.ali.telescope.internal.b.a;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.c;
import com.ali.telescope.util.e;
import com.ali.telescope.util.h;
import java.io.File;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class ReportManager {
    public static final String LOG_PATH = "log";
    public static final String TAG = "ReportManager";
    private static volatile byte initState = -1;
    public static long session;
    private volatile boolean isInited;

    /* JADX INFO: Access modifiers changed from: private */
    public native void appendBytesBody(short s, long j, byte[] bArr);

    /* JADX INFO: Access modifiers changed from: private */
    public native void appendNoBody(short s, long j);

    /* JADX INFO: Access modifiers changed from: private */
    public native void appendStringBody(short s, long j, String str);

    /* JADX INFO: Access modifiers changed from: private */
    public native boolean init(String str, String str2, HashMap<String, String> map, HashMap<String, String> map2, HashMap<String, String> map3);

    private native void trim(String str, String str2);

    private ReportManager() {
        this.isInited = false;
    }

    public static final ReportManager getInstance() {
        return SingleInstanceHolder.sInstance;
    }

    private static final class SingleInstanceHolder {
        private static final ReportManager sInstance = new ReportManager();

        private SingleInstanceHolder() {
        }
    }

    public void append(final IReportBean iReportBean) {
        if (initState == 1) {
            Log.e(TAG, "Appending, but so was loaded failed!");
        } else {
            runInReportThread(new Runnable() { // from class: com.ali.telescope.internal.report.ReportManager.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (iReportBean instanceof IReportStringBean) {
                            TelescopeLog.v(ReportManager.TAG, "send type: 0x" + Integer.toHexString(iReportBean.getType()) + ", time:" + iReportBean.getTime() + ", Body:" + ((IReportStringBean) iReportBean).getBody());
                            if (!TextUtils.isEmpty(((IReportStringBean) iReportBean).getBody())) {
                                ReportManager.this.appendStringBody(iReportBean.getType(), iReportBean.getTime(), ((IReportStringBean) iReportBean).getBody());
                            }
                        } else if (iReportBean instanceof IReportRawByteBean) {
                            TelescopeLog.v(ReportManager.TAG, "send type: 0x" + Integer.toHexString(iReportBean.getType()) + ", time:" + iReportBean.getTime() + ", Body:" + ((IReportRawByteBean) iReportBean).getBody());
                            if (((IReportRawByteBean) iReportBean).getBody() != null) {
                                ReportManager.this.appendBytesBody(iReportBean.getType(), iReportBean.getTime(), ((IReportRawByteBean) iReportBean).getBody());
                            }
                        } else if (iReportBean instanceof IReportErrorBean) {
                            if (((IReportErrorBean) iReportBean).getBody() != null) {
                                ErrorReportManager.adapter((IReportErrorBean) iReportBean);
                            }
                        } else {
                            TelescopeLog.e(ReportManager.TAG, "You should pick a right concrete Bean interface, type: 0x" + Integer.toHexString(iReportBean.getType()));
                            ReportManager.this.appendNoBody(iReportBean.getType(), iReportBean.getTime());
                        }
                    } catch (Throwable th) {
                        TelescopeLog.e("native method not found.\n" + th, new Object[0]);
                    }
                }
            });
        }
    }

    private void runInReportThread(Runnable runnable) {
        if (Thread.currentThread() == a.m7b().getThread()) {
            runnable.run();
        } else {
            a.b().post(runnable);
        }
    }

    public void initSuperLog(final Application application, final HashMap<String, String> map, final HashMap<String, String> map2) {
        if (this.isInited) {
            return;
        }
        this.isInited = true;
        runInReportThread(new Runnable() { // from class: com.ali.telescope.internal.report.ReportManager.2
            @Override // java.lang.Runnable
            public void run() {
                if (ReportManager.initState == 1) {
                    Log.e(ReportManager.TAG, "initing, but so was loaded failed!");
                    return;
                }
                HashMap<String, String> typeDescriptor = ProtocolConstants.getTypeDescriptor();
                String pathPrefix = ReportManager.getPathPrefix(application);
                String pathCachPrefix = ReportManager.getPathCachPrefix(application);
                ReportManager.session = System.currentTimeMillis();
                if (ReportManager.this.init(pathCachPrefix + File.separator + ReportManager.session, pathPrefix + File.separator + ReportManager.session, map, map2, typeDescriptor)) {
                    byte unused = ReportManager.initState = (byte) 0;
                } else {
                    byte unused2 = ReportManager.initState = (byte) 2;
                }
            }
        });
    }

    public void trimHotdataBeforeUpload(String str, String str2) {
        if (initState == 1) {
            Log.e(TAG, "Triming, but so was loaded failed!");
        } else {
            if (h.isEmpty(str) || h.isEmpty(str2)) {
                return;
            }
            trim(str, str2);
        }
    }

    public static String getPathPrefix(Context context) {
        String strReplace = e.getProcessName(context).replace(':', '.');
        if (TextUtils.isEmpty(strReplace)) {
            return "";
        }
        return c.b(context, "log" + File.separator + strReplace);
    }

    public static String getPathCachPrefix(Context context) {
        String strReplace = e.getProcessName(context).replace(':', '.');
        if (TextUtils.isEmpty(strReplace)) {
            return "";
        }
        return c.c(context, "log" + File.separator + strReplace);
    }

    static {
        try {
            System.loadLibrary("superlog");
        } catch (Throwable th) {
            th.printStackTrace();
            initState = (byte) 1;
        }
    }
}
