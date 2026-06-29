package com.alibaba.ha.adapter.service.tlog;

import android.content.Context;
import android.util.Log;
import com.alibaba.ha.adapter.AliHaAdapter;
import com.alibaba.ha.adapter.service.bizError.BizErrorInfo;
import com.alibaba.ha.adapter.service.bizError.BizErrorService;
import com.alibaba.ha.bizerrorreporter.module.AggregationType;
import com.alibaba.ha.bizerrorreporter.module.BizErrorModule;
import com.alibaba.mtl.appmonitor.AppMonitor;
import com.alibaba.mtl.appmonitor.model.DimensionSet;
import com.alibaba.mtl.appmonitor.model.DimensionValueSet;
import com.alibaba.mtl.appmonitor.model.MeasureSet;
import com.alibaba.mtl.appmonitor.model.MeasureValueSet;
import com.taobao.tao.log.monitor.TLogMonitor;
import com.taobao.tao.log.monitor.TLogStage;

/* JADX INFO: loaded from: classes.dex */
public class TLogMonitorImpl implements TLogMonitor {
    public static String BIZ_ERROR_TYPE = "TLOG_MONITOR";
    public static String MONITOR_POINTER = "TLOG_MONITOR_STAGE";
    public static String PAGE = "TLOG_MONITOR";
    public static String TAG = "AliHaAdapter.TLogMonitorImpl";
    public static String TLOG_MODEL = "TLOG_MONITOR";
    public static String dim_stage = "stage";
    public static String mea_errorCount = "errorStageCount";
    public static String mea_totalCount = "totalStageCount";
    public Context mContext = null;

    public void init() {
        this.mContext = AliHaAdapter.getInstance().context;
        registMonitorStage();
    }

    private void registMonitorStage() {
        try {
            DimensionSet dimensionSetCreate = DimensionSet.create();
            dimensionSetCreate.addDimension(dim_stage);
            MeasureSet measureSetCreate = MeasureSet.create();
            measureSetCreate.addMeasure(mea_totalCount);
            measureSetCreate.addMeasure(mea_errorCount);
            AppMonitor.register(PAGE, MONITOR_POINTER, measureSetCreate, dimensionSetCreate, true);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageInfo(String str, String str2, String str3) {
        try {
            TLogService.logi(TLOG_MODEL, str, buildInfo(str2, str3));
            Log.w(TAG, str + ":" + str2 + ":" + str3);
            if (!str.equals(TLogStage.MSG_SEND) && !str.equals(TLogStage.MSG_LOG_UPLOAD) && !str.equals(TLogStage.MSG_REVEIVE)) {
                str = null;
            }
            if (str != null) {
                DimensionValueSet dimensionValueSetCreate = DimensionValueSet.create();
                dimensionValueSetCreate.setValue(dim_stage, str);
                MeasureValueSet measureValueSetCreate = MeasureValueSet.create();
                measureValueSetCreate.setValue(mea_totalCount, 1.0d);
                measureValueSetCreate.setValue(mea_errorCount, 0.0d);
                AppMonitor.Stat.commit(PAGE, MONITOR_POINTER, dimensionValueSetCreate, measureValueSetCreate);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageError(String str, String str2, String str3) {
        try {
            TLogService.logw(TLOG_MODEL, str, buildInfo(str2, str3));
            Log.e(TAG, str + ":" + str2 + ":" + str3);
            BizErrorInfo bizErrorInfo = new BizErrorInfo();
            ((BizErrorModule) bizErrorInfo).aggregationType = AggregationType.CONTENT;
            ((BizErrorModule) bizErrorInfo).businessType = BIZ_ERROR_TYPE;
            ((BizErrorModule) bizErrorInfo).exceptionCode = str;
            ((BizErrorModule) bizErrorInfo).exceptionId = str2;
            ((BizErrorModule) bizErrorInfo).exceptionDetail = str3;
            ((BizErrorModule) bizErrorInfo).exceptionVersion = "1.0.0.0";
            BizErrorService.sendBizError(this.mContext, bizErrorInfo);
            monitorStageError(str);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.tao.log.monitor.TLogMonitor
    public void stageError(String str, String str2, Throwable th) {
        try {
            TLogService.loge(TLOG_MODEL, str, th);
            Context context = AliHaAdapter.getInstance().context;
            Log.e(TAG, str + ":" + str2, th);
            BizErrorInfo bizErrorInfo = new BizErrorInfo();
            ((BizErrorModule) bizErrorInfo).aggregationType = AggregationType.STACK;
            ((BizErrorModule) bizErrorInfo).businessType = BIZ_ERROR_TYPE;
            ((BizErrorModule) bizErrorInfo).exceptionCode = str;
            ((BizErrorModule) bizErrorInfo).exceptionId = str2;
            ((BizErrorModule) bizErrorInfo).exceptionVersion = "1.0.0.0";
            ((BizErrorModule) bizErrorInfo).throwable = th;
            BizErrorService.sendBizError(context, bizErrorInfo);
            monitorStageError(str);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void monitorStageError(String str) {
        DimensionValueSet dimensionValueSetCreate = DimensionValueSet.create();
        dimensionValueSetCreate.setValue(dim_stage, str);
        MeasureValueSet measureValueSetCreate = MeasureValueSet.create();
        measureValueSetCreate.setValue(mea_totalCount, 0.0d);
        measureValueSetCreate.setValue(mea_errorCount, 1.0d);
        AppMonitor.Stat.commit(PAGE, MONITOR_POINTER, dimensionValueSetCreate, measureValueSetCreate);
    }

    private String buildInfo(String str, String str2) {
        return str + " : " + str2;
    }
}
