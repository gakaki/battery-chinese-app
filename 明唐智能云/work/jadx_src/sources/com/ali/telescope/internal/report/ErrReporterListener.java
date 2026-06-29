package com.ali.telescope.internal.report;

import android.content.Context;
import com.ali.telescope.interfaces.ErrReporter;
import com.ali.telescope.interfaces.TelescopeErrReporter;
import com.alibaba.ha.bizerrorreporter.BizErrorReporter;
import com.alibaba.ha.bizerrorreporter.module.AggregationType;
import com.alibaba.ha.bizerrorreporter.module.BizErrorModule;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ErrReporterListener implements TelescopeErrReporter {
    @Override // com.ali.telescope.interfaces.TelescopeErrReporter
    public void report(Context context, ErrReporter errReporter) {
        try {
            BizErrorModule bizErrorModule = new BizErrorModule();
            bizErrorModule.businessType = errReporter.errorType;
            bizErrorModule.aggregationType = AggregationType.valueOf(errReporter.aggregationType);
            bizErrorModule.exceptionCode = errReporter.errorAggregationCode;
            bizErrorModule.exceptionId = errReporter.errorId;
            bizErrorModule.exceptionDetail = errReporter.errorDetail;
            bizErrorModule.throwable = errReporter.throwable;
            bizErrorModule.thread = errReporter.thread;
            bizErrorModule.exceptionVersion = errReporter.version;
            bizErrorModule.exceptionArg1 = errReporter.arg1;
            bizErrorModule.exceptionArg2 = errReporter.arg2;
            bizErrorModule.exceptionArg3 = errReporter.arg3;
            if (errReporter.args != null) {
                HashMap map = new HashMap();
                for (Map.Entry<String, String> entry : errReporter.args.entrySet()) {
                    bizErrorModule.exceptionArgs.put(entry.getKey(), entry.getValue());
                }
                bizErrorModule.exceptionArgs = map;
            }
            BizErrorReporter.getInstance().send(context, bizErrorModule);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
