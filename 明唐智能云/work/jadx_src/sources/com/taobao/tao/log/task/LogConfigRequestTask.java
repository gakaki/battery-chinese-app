package com.taobao.tao.log.task;

import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.util.Log;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.request.LogConfigRequest;
import com.taobao.tao.log.LogLevel;
import com.taobao.tao.log.TLogConstant;
import com.taobao.tao.log.TLogController;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.TLogUtils;
import com.taobao.tao.log.monitor.TLogStage;
import java.io.File;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class LogConfigRequestTask implements ICommandTask {
    private String TAG = "TLOG.LogConfigRequestTask";

    @Override // com.taobao.tao.log.task.ICommandTask
    public ICommandTask execute(CommandInfo commandInfo) {
        Boolean bool;
        Boolean bool2;
        String str;
        String str2;
        SharedPreferences.Editor editorEdit;
        try {
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_HANDLE, this.TAG, "消息处理：请求修改日志配置消息");
            LogConfigRequest logConfigRequest = new LogConfigRequest();
            logConfigRequest.parse(commandInfo.data, commandInfo);
            bool = logConfigRequest.enable;
            bool2 = logConfigRequest.destroy;
            str = logConfigRequest.level;
            str2 = logConfigRequest.module;
            editorEdit = PreferenceManager.getDefaultSharedPreferences(TLogInitializer.getInstance().getContext()).edit();
            editorEdit.putString(TLogConstant.REMOTE_DEBUGER_LOG_VERSION, TLogInitializer.getInstance().getAppVersion()).apply();
        } catch (Exception e) {
            Log.e(this.TAG, "execute error", e);
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, this.TAG, e);
        }
        if (bool2 != null && bool2.booleanValue()) {
            TLogController.getInstance().closeLog();
            TLogUtils.cleanDir(new File(TLogInitializer.getInstance().getFileDir()));
            editorEdit.putBoolean(TLogConstant.REMOTE_DEBUGER_LOG_SWITCH, bool.booleanValue()).apply();
            return this;
        }
        if (bool != null && !bool.booleanValue()) {
            TLogController.getInstance().closeLog();
            editorEdit.putBoolean(TLogConstant.REMOTE_DEBUGER_LOG_SWITCH, bool.booleanValue()).apply();
        }
        LogLevel logLevelConvertLogLevel = TLogUtils.convertLogLevel(str);
        editorEdit.putString(TLogConstant.REMOTE_DEBUGER_LOG_LEVEL, str).apply();
        TLogController.getInstance().setLogLevel(logLevelConvertLogLevel);
        if (TLogConstant.TLOG_MODULE_OFF.equals(str2)) {
            TLogController.getInstance().cleanModuleFilter();
            editorEdit.remove(TLogConstant.REMOTE_DEBUGER_LOG_MODULE).apply();
        } else {
            Map<String, LogLevel> mapMakeModule = TLogUtils.makeModule(str2);
            if (mapMakeModule != null && mapMakeModule.size() > 0) {
                TLogController.getInstance().addModuleFilter(mapMakeModule);
                editorEdit.putString(TLogConstant.REMOTE_DEBUGER_LOG_MODULE, str2).apply();
            }
        }
        LogConfigureReplyTask.execute(commandInfo);
        return this;
    }
}
