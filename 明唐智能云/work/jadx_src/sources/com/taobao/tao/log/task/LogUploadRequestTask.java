package com.taobao.tao.log.task;

import android.util.Log;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.request.LogUploadRequest;
import com.taobao.android.tlog.protocol.model.request.base.LogFeature;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.TLogNative;
import com.taobao.tao.log.TLogUtils;
import com.taobao.tao.log.monitor.TLogStage;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public class LogUploadRequestTask implements ICommandTask {
    private String TAG = "TLOG.LogUploadRequestTask";

    @Override // com.taobao.tao.log.task.ICommandTask
    public ICommandTask execute(CommandInfo commandInfo) {
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_HANDLE, this.TAG, "消息处理：服务端请求上传文件");
        TLogNative.appenderFlushData(false);
        try {
            LogUploadRequest logUploadRequest = new LogUploadRequest();
            logUploadRequest.parse(commandInfo.data, commandInfo);
            String str = logUploadRequest.uploadId;
            LogFeature[] logFeatureArr = logUploadRequest.logFeatures;
            Boolean bool = logUploadRequest.allowNotWifi;
            if (bool != null && !bool.booleanValue() && !Boolean.valueOf(TLogUtils.checkNetworkIsWifi(TLogInitializer.getInstance().getContext())).booleanValue()) {
                LogUploadReplyTask.executeFailure(commandInfo, str, null, "1", "405", "NotWifi", null);
                return this;
            }
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_HANDLE, this.TAG, "消息处理：服务端请求上传文件,是否允许非wifi上传：" + bool);
            List<String> listFindFile = findFile(logFeatureArr);
            if (listFindFile == null || listFindFile.size() <= 0) {
                return null;
            }
            ApplyTokenRequestTask.execute(str, listFindFile, "application/x-tlog");
            return null;
        } catch (Exception e) {
            Log.e(this.TAG, "execute error", e);
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_HANDLE, this.TAG, e);
            return null;
        }
    }

    private List<String> findFile(LogFeature[] logFeatureArr) {
        List<String> filePath;
        ArrayList arrayList = new ArrayList();
        List<String> list = null;
        if (logFeatureArr == null) {
            Log.e(this.TAG, "log features is null ");
            return null;
        }
        int length = logFeatureArr.length;
        int i = 0;
        while (i < length) {
            LogFeature logFeature = logFeatureArr[i];
            String nameprefix = logFeature.appenderName;
            if (nameprefix == null) {
                nameprefix = TLogInitializer.getInstance().getNameprefix();
            }
            String str = logFeature.suffix;
            Integer num = logFeature.maxHistory;
            List<String> filePath2 = str != null ? TLogUtils.getFilePath(str, num) : list;
            if (nameprefix != null) {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMdd", Locale.CHINA);
                String[] strArr = new String[num.intValue()];
                for (int iIntValue = num.intValue() - 1; iIntValue >= 0; iIntValue--) {
                    strArr[iIntValue] = simpleDateFormat.format(new Date(logFeature.endTime.longValue() - (((long) iIntValue) * 86400000)));
                }
                filePath = TLogUtils.getFilePath(nameprefix, num.intValue(), strArr);
            } else {
                filePath = null;
            }
            if (filePath2 != null) {
                for (String str2 : filePath2) {
                    if (!arrayList.contains(str2)) {
                        arrayList.add(str2);
                    }
                }
            }
            if (filePath != null) {
                for (String str3 : filePath) {
                    if (!arrayList.contains(str3)) {
                        arrayList.add(str3);
                    }
                }
            }
            i++;
            list = null;
        }
        return arrayList;
    }
}
