package com.ali.telescope.internal.report;

import android.content.Context;
import com.ali.telescope.base.report.IReportErrorBean;
import com.ali.telescope.interfaces.ErrReporter;
import com.ali.telescope.interfaces.TelescopeErrReporter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ErrorReportManager {
    static Context sContext;
    private static List<TelescopeErrReporter> sErrorReporter;

    public static void addTelescopeErrorReporter(TelescopeErrReporter telescopeErrReporter) {
        if (sErrorReporter == null) {
            sErrorReporter = new ArrayList();
        }
        sErrorReporter.add(telescopeErrReporter);
    }

    public static void initContext(Context context) {
        sContext = context;
    }

    public static void adapter(IReportErrorBean iReportErrorBean) {
        List<TelescopeErrReporter> list = sErrorReporter;
        if (list == null || list.size() <= 0) {
            return;
        }
        Iterator<TelescopeErrReporter> it = sErrorReporter.iterator();
        while (it.hasNext()) {
            try {
                report(iReportErrorBean, it.next());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    private static void report(IReportErrorBean iReportErrorBean, TelescopeErrReporter telescopeErrReporter) {
        ErrReporter errReporter = new ErrReporter();
        errReporter.errorType = iReportErrorBean.getErrorType();
        if (iReportErrorBean.getThrowable() != null) {
            errReporter.aggregationType = "STACK";
        } else {
            errReporter.aggregationType = "CONTENT";
        }
        errReporter.errorAggregationCode = iReportErrorBean.getKey();
        errReporter.errorId = iReportErrorBean.getErrorType() + "_" + iReportErrorBean.getTime();
        errReporter.errorDetail = iReportErrorBean.getBody();
        errReporter.throwable = iReportErrorBean.getThrowable();
        errReporter.thread = null;
        errReporter.version = "1.0.0.0";
        errReporter.arg1 = "arg1";
        errReporter.arg2 = "arg2";
        errReporter.arg3 = "arg3";
        telescopeErrReporter.report(sContext, errReporter);
    }
}
