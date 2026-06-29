package com.taobao.tao.log.upload;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.agoo.a.a.b;
import com.taobao.android.tlog.protocol.OpCode;
import com.taobao.android.tlog.protocol.TLogSecret;
import com.taobao.android.tlog.protocol.model.CommandInfo;
import com.taobao.android.tlog.protocol.model.reply.base.UploadTokenInfo;
import com.taobao.tao.log.CommandDataCenter;
import com.taobao.tao.log.TLog;
import com.taobao.tao.log.TLogConstant;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.TLogNative;
import com.taobao.tao.log.TLogUtils;
import com.taobao.tao.log.message.MessageInfo;
import com.taobao.tao.log.message.MessageReponse;
import com.taobao.tao.log.message.MessageSender;
import com.taobao.tao.log.monitor.TLogStage;
import com.taobao.tao.log.task.ApplyUploadCompleteRequestTask;
import com.taobao.tao.log.task.ApplyUploadFileRequestTask;
import com.taobao.tao.log.task.LogUploadReplyTask;
import com.taobao.tao.log.utils.SimpleCrypto;
import com.xiaomi.mipush.sdk.Constants;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class LogFileUploadManager {
    private static final int RENAME_FILE = 4;
    private static String TAG = "TLog.LogFileUploadManager";
    private static final int UPLOAD_CANCEL = 3;
    private static final int UPLOAD_FINISH = 2;
    private Context mContext;
    private JSONObject mExtData;
    private Handler mHandler;
    private HandlerThread mHandlerThread;
    public CommandInfo mParmas;
    public UploadTokenInfo[] tokenInfos;
    public String tokenType;
    public String uploadId;
    private boolean isUploading = false;
    public boolean isForceUpload = false;
    private List<String> mFiles = new ArrayList();

    @Deprecated
    public void uploadWithFilePrefix(String str, String str2, String str3, FileUploadListener fileUploadListener) {
    }

    public LogFileUploadManager(Context context) {
        this.mContext = context.getApplicationContext();
    }

    private Map<String, String> getTokenParam(String str) {
        UploadTokenInfo[] uploadTokenInfoArr = this.tokenInfos;
        if (uploadTokenInfoArr != null) {
            for (UploadTokenInfo uploadTokenInfo : uploadTokenInfoArr) {
                if (uploadTokenInfo.fileInfo != null && str.equals(uploadTokenInfo.fileInfo.absolutePath)) {
                    HashMap map = new HashMap();
                    for (Map.Entry<String, String> entry : uploadTokenInfo.entrySet()) {
                        map.put(entry.getKey(), entry.getValue());
                    }
                    return map;
                }
            }
        }
        uploadFailed(str, "unknown", "1", "404", "tokenNotFound");
        return null;
    }

    private String getFileContentType(String str) {
        UploadTokenInfo[] uploadTokenInfoArr = this.tokenInfos;
        if (uploadTokenInfoArr == null) {
            return null;
        }
        for (UploadTokenInfo uploadTokenInfo : uploadTokenInfoArr) {
            if (uploadTokenInfo.fileInfo != null && str.equals(uploadTokenInfo.fileInfo.absolutePath)) {
                return uploadTokenInfo.fileInfo.contentType;
            }
        }
        return null;
    }

    public void startUpload() {
        if (this.mFiles.size() > 0) {
            Handler handler = this.mHandler;
            if (handler == null || !handler.getLooper().getThread().isAlive()) {
                init();
            }
            TLogNative.appenderFlush(true);
            this.mHandler.sendEmptyMessage(2);
            return;
        }
        uploadFinish("There is not files to upload!", false, "3", "");
    }

    private void init() {
        HandlerThread handlerThread = new HandlerThread("tlog_uploadfiles", 19);
        this.mHandlerThread = handlerThread;
        handlerThread.start();
        this.mHandler = new Handler(this.mHandlerThread.getLooper()) { // from class: com.taobao.tao.log.upload.LogFileUploadManager.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                int i = message.what;
                if (i == 2) {
                    LogFileUploadManager.this.uploadFinishHandler();
                    return;
                }
                if (i == 3) {
                    LogFileUploadManager.this.uploadCancelHandler();
                } else {
                    if (i != 4) {
                        return;
                    }
                    LogFileUploadManager.this.mFiles.add((String) message.obj);
                    LogFileUploadManager.this.mHandler.sendEmptyMessage(2);
                }
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uploadCancelHandler() {
        LogUploader logUploader = TLogInitializer.getInstance().getLogUploader();
        if (logUploader != null) {
            logUploader.cancel();
        } else {
            Log.w(TAG, "you need impl file uploader ");
        }
        TLog.logi(TLogConstant.MODEL, TAG, "Cancel : the mCurrentUploadFileInfo is null !");
        persistTask();
        finish("网络状态变更，不符合上传日志条件停止上传！", false, "5", "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uploadFinishHandler() {
        String str;
        String str2;
        String str3;
        if (!checkNetworkIsWifi()) {
            persistTask();
            finish("网路状态不符合上传条件！", false, "5", "");
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：网路状态不符合上传条件,uploadId=" + this.uploadId + " isForceUpload:" + this.isForceUpload);
            return;
        }
        if (this.mFiles.size() <= 0) {
            return;
        }
        String str4 = null;
        String str5 = null;
        while (this.mFiles.size() > 0) {
            str5 = this.mFiles.get(0);
            File file = new File(str5);
            if (file.exists() && file.length() != 0) {
                break;
            }
            this.mFiles.remove(0);
            file.delete();
        }
        if (this.mFiles.size() == 0) {
            return;
        }
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD_COUNT, "MSG LOG UPLOAD COUNT", "文件上传：上传文件");
        LogUploader logUploader = TLogInitializer.getInstance().getLogUploader();
        if (logUploader != null) {
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：校验通过，开始执行文件上传,uploadId=" + this.uploadId);
            UploaderParam uploaderParam = new UploaderParam();
            uploaderParam.build(this.mParmas);
            uploaderParam.context = this.mContext;
            uploaderParam.appVersion = TLogInitializer.getInstance().getAppVersion();
            uploaderParam.logFilePathTmp = TLogInitializer.getInstance().getFileDir() + File.separator + TLogConstant.RUBBISH_DIR;
            uploaderParam.params = getTokenParam(str5);
            uploaderParam.fileContentType = getFileContentType(str5);
            if (logUploader.getUploadInfo().type.equals("oss")) {
                if (uploaderParam.params != null) {
                    str4 = uploaderParam.params.get("ossObjectKey");
                    str3 = uploaderParam.params.get("ossEndpoint");
                } else {
                    TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：oss->params is null, uploadId=" + this.uploadId);
                    str3 = null;
                }
                if (uploaderParam.params != null && !uploaderParam.params.containsKey(TLogConstant.TOKEN_OSS_BUCKET_NAME_KEY)) {
                    uploaderParam.params.put(TLogConstant.TOKEN_OSS_BUCKET_NAME_KEY, TLogInitializer.getInstance().ossBucketName);
                }
            } else if (logUploader.getUploadInfo().type.equals(TLogConstant.TOKEN_TYPE_ARUP)) {
                if (uploaderParam.params != null) {
                    str4 = uploaderParam.params.get("ossObjectKey");
                    str3 = uploaderParam.params.get("ossEndpoint");
                } else {
                    TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：arup->params is null, uploadId=" + this.uploadId);
                    str3 = null;
                }
                if (uploaderParam.params != null && !uploaderParam.params.containsKey(TLogConstant.TOKEN_OSS_BUCKET_NAME_KEY)) {
                    uploaderParam.params.put(TLogConstant.TOKEN_OSS_BUCKET_NAME_KEY, TLogInitializer.getInstance().ossBucketName);
                }
            } else {
                if (logUploader.getUploadInfo().type.equals(TLogConstant.TOKEN_TYPE_CEPH)) {
                    if (uploaderParam.params != null) {
                        str4 = uploaderParam.params.get("objectKey");
                        str3 = uploaderParam.params.get("endpoint");
                    } else {
                        TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：ceph->params is null, uploadId=" + this.uploadId);
                    }
                } else {
                    TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：not support this type:" + logUploader.getUploadInfo().type + ", uploadId=" + this.uploadId);
                }
                str = null;
                str2 = null;
                TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：校验通过，调用上传通道,uploadId=" + this.uploadId);
                logUploader.startUpload(uploaderParam, str5, new TLogUploadListener(str5, uploaderParam.fileContentType, str, str2));
            }
            str = str4;
            str2 = str3;
            TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：校验通过，调用上传通道,uploadId=" + this.uploadId);
            logUploader.startUpload(uploaderParam, str5, new TLogUploadListener(str5, uploaderParam.fileContentType, str, str2));
        } else {
            Log.w(TAG, "you need impl file uploader ");
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：没有实现文件上传通道,uploadId=" + this.uploadId);
        }
        this.mFiles.remove(0);
        TLog.logi(TLogConstant.MODEL, TAG, "Current upload task has finished and to upload next -->  " + str5);
    }

    public void addFiles(List<String> list) {
        if (this.mFiles == null) {
            this.mFiles = new ArrayList();
        }
        if (list == null || list.size() <= 0) {
            return;
        }
        for (String str : list) {
            if (!this.mFiles.contains(str)) {
                this.mFiles.add(str);
            }
        }
    }

    public void addFile(String str) {
        if (this.mFiles == null) {
            this.mFiles = new ArrayList();
        }
        if (TextUtils.isEmpty(str) || this.mFiles.contains(str)) {
            return;
        }
        this.mFiles.add(str);
    }

    public int getUploadTaskCount() {
        List<String> list = this.mFiles;
        if (list != null) {
            return list.size();
        }
        return 0;
    }

    private void finish(String str, boolean z, String str2, String str3) {
        HandlerThread handlerThread;
        List<String> list = this.mFiles;
        if (list != null) {
            list.clear();
        }
        uploadFinish(str, z, str2, str3);
        if (z && (handlerThread = this.mHandlerThread) != null && handlerThread.getLooper() != null) {
            this.mHandlerThread.getLooper().quit();
        }
        TLog.logi(TLogConstant.MODEL, TAG, str + " and quit the handlerThread!");
        this.isForceUpload = false;
        TLogUtils.cleanDir(new File(TLogInitializer.getInstance().getFileDir() + File.separator + TLogConstant.RUBBISH_DIR));
    }

    private void persistTask() {
        TLog.logi(TLogConstant.MODEL, TAG, "[persistTask] there is " + this.mFiles.size() + " task!");
        SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(TLogInitializer.getInstance().getContext()).edit();
        HashSet hashSet = new HashSet();
        int size = this.mFiles.size();
        if (size < 1) {
            return;
        }
        for (int i = 0; i < size; i++) {
            hashSet.add(this.mFiles.get(i));
        }
        editorEdit.putStringSet(TLogConstant.PERSIST_UPLOAD_FILES, hashSet);
        editorEdit.putString(TLogConstant.PERSIST_USER_ID, this.mParmas.userId);
        editorEdit.putString("serviceId", this.mParmas.serviceId);
        editorEdit.putString(TLogConstant.PERSIST_SERIAL_NUMBER, this.mParmas.sessionId + "");
        JSONObject jSONObject = this.mExtData;
        if (jSONObject != null) {
            editorEdit.putString(TLogConstant.PERSIST_EXTDATA, jSONObject.toJSONString());
        }
        editorEdit.commit();
    }

    private void remotePersistTask() {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(TLogInitializer.getInstance().getContext());
        SharedPreferences.Editor editorEdit = defaultSharedPreferences.edit();
        editorEdit.remove(TLogConstant.PERSIST_UPLOAD_FILES);
        editorEdit.remove(TLogConstant.PERSIST_USER_ID);
        editorEdit.remove("serviceId");
        editorEdit.remove(TLogConstant.PERSIST_SERIAL_NUMBER);
        editorEdit.remove(TLogConstant.PERSIST_TASK_ID);
        editorEdit.remove(TLogConstant.PERSIST_UPLOAD_TYPE);
        if (defaultSharedPreferences.contains(TLogConstant.PERSIST_EXTDATA)) {
            editorEdit.remove(TLogConstant.PERSIST_EXTDATA);
        }
        editorEdit.commit();
    }

    private boolean checkNetworkIsWifi() {
        if (this.isForceUpload) {
            return true;
        }
        return TLogUtils.checkNetworkIsWifi(this.mContext);
    }

    public boolean isUploading() {
        return this.isUploading;
    }

    public void flushFinish(boolean z) {
        Handler handler = this.mHandler;
        if (handler == null || !handler.getLooper().getThread().isAlive()) {
            return;
        }
        this.mHandler.sendEmptyMessage(2);
        this.isUploading = true;
    }

    public void cancelUploadTask() {
        if (this.isUploading) {
            if (this.mHandler.getLooper().getThread().isAlive()) {
                this.mHandler.sendEmptyMessage(3);
                TLog.logi(TLogConstant.MODEL, TAG, " The thread isAlive!");
            }
            TLog.logi(TLogConstant.MODEL, TAG, "The ConnectionChangeReceiver to sendEmptyMessage(UPLOAD_CANCEL)");
        }
    }

    public void renameFileNotification(boolean z, String str) {
        Handler handler = this.mHandler;
        if (handler == null || !handler.getLooper().getThread().isAlive()) {
            return;
        }
        Message messageObtain = Message.obtain();
        messageObtain.what = 4;
        messageObtain.obj = str;
        this.mHandler.sendMessage(messageObtain);
    }

    private String getPrefixName(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return str.substring(0, str.indexOf("_"));
    }

    public void uploadFailed(String str, String str2, String str3, String str4, String str5) {
        FileUploadListener fileUploadListenerPopListener;
        FileUploadListener fileUploadListenerPopListener2;
        StringBuilder sb = new StringBuilder();
        sb.append("文件上传：文件上传失败,uploadId=");
        String str6 = this.uploadId;
        String str7 = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        if (str6 == null) {
            str6 = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        }
        sb.append(str6);
        sb.append(" file path=");
        sb.append(str == null ? Constants.ACCEPT_TIME_SEPARATOR_SERVER : str);
        sb.append(" error info=");
        if (str5 != null) {
            str7 = str5;
        }
        sb.append(str7);
        TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, sb.toString());
        if (this.mParmas.opCode.equals(OpCode.APPLY_UPLOAD_TOKEN_REPLY)) {
            LogUploadReplyTask.executeFailure(this.mParmas, this.uploadId, str, str3, str4, str5, str2);
            if (this.uploadId != null && (fileUploadListenerPopListener2 = UploadQueue.getInstance().popListener(this.uploadId)) != null) {
                fileUploadListenerPopListener2.onError(str3, str5, str4);
            }
        } else {
            ApplyUploadCompleteRequestTask.executeFailure(this.mParmas, this.uploadId, str, str3, str4, str5, str2);
            if (this.mParmas.requestId != null && (fileUploadListenerPopListener = UploadQueue.getInstance().popListener(this.mParmas.requestId)) != null) {
                fileUploadListenerPopListener.onError(str3, str5, str4);
            }
        }
        TLog.logi(TLogConstant.MODEL, TAG, " upload remote file failure!");
        this.isForceUpload = false;
        TLogUtils.cleanDir(new File(TLogInitializer.getInstance().getFileDir() + File.separator + TLogConstant.RUBBISH_DIR));
    }

    public void uploadSuccessed(String str, String str2, String str3, String str4, String str5) {
        FileUploadListener fileUploadListenerPopListener;
        FileUploadListener fileUploadListenerPopListener2;
        String str6 = this.uploadId;
        if (str6 == null) {
            str6 = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        }
        this.uploadId = str6;
        if (str == null) {
            str = Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        }
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：文件上传成功,uploadId=" + this.uploadId + " file path=" + str);
        if (this.mParmas.opCode.equals(OpCode.APPLY_UPLOAD_TOKEN_REPLY)) {
            LogUploadReplyTask.executeSuccess(this.mParmas, this.uploadId, str, str3, str2, str4, str5);
            if (this.uploadId != null && (fileUploadListenerPopListener2 = UploadQueue.getInstance().popListener(this.uploadId)) != null) {
                fileUploadListenerPopListener2.onSucessed(str, str3);
            }
        } else {
            ApplyUploadCompleteRequestTask.executeSuccess(this.mParmas, this.uploadId, str, str3, str2, str4, str5);
            if (this.mParmas.requestId != null && (fileUploadListenerPopListener = UploadQueue.getInstance().popListener(this.mParmas.requestId)) != null) {
                fileUploadListenerPopListener.onSucessed(str, str3);
            }
        }
        TLog.logi(TLogConstant.MODEL, TAG, " upload remote file success!");
        this.isForceUpload = false;
        TLogUtils.cleanDir(new File(TLogInitializer.getInstance().getFileDir() + File.separator + TLogConstant.RUBBISH_DIR));
    }

    public void uploadFinish(String str, boolean z, String str2, String str3) {
        if (str != null) {
            if (!z) {
                TextUtils.isEmpty(str3);
            }
            this.mExtData = null;
        }
        synchronized (this) {
            this.isUploading = false;
        }
    }

    public class TLogUploadListener implements FileUploadListener {
        private String contentType;
        private String fileName;
        private String ossEndpoint;
        private String ossObjectKey;

        public TLogUploadListener(String str, String str2, String str3, String str4) {
            this.fileName = str;
            this.contentType = str2;
            this.ossObjectKey = str3;
            this.ossEndpoint = str4;
        }

        @Override // com.taobao.tao.log.upload.FileUploadListener
        public void onError(String str, String str2, String str3) {
            LogFileUploadManager.this.uploadFailed(this.fileName, this.contentType, str, str2, str3);
            if (LogFileUploadManager.this.mHandler.getLooper().getThread().isAlive()) {
                TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD_COUNT, "MSG LOG UPLOAD", "文件上传失败了：检测是否还有文件可上传  是否开启强制上传：" + LogFileUploadManager.this.isForceUpload);
                LogFileUploadManager.this.mHandler.sendEmptyMessage(2);
            }
        }

        @Override // com.taobao.tao.log.upload.FileUploadListener
        public void onSucessed(String str, String str2) {
            LogFileUploadManager.this.uploadSuccessed(str, this.contentType, str2, this.ossObjectKey, this.ossEndpoint);
            if (LogFileUploadManager.this.mHandler.getLooper().getThread().isAlive()) {
                LogFileUploadManager.this.isForceUpload = true;
                TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD_COUNT, "MSG LOG UPLOAD", "文件上传成功了：检测是否还有文件可上传  是否开启强制上传：" + LogFileUploadManager.this.isForceUpload);
                LogFileUploadManager.this.mHandler.sendEmptyMessage(2);
            }
        }
    }

    public void uploadWithFilePrefix(String str, String str2, Map<String, String> map, FileUploadListener fileUploadListener) {
        if (str2 == null) {
            Log.e(TAG, "you need set bizCode");
        } else if (str == null) {
            Log.e(TAG, "you need set bizType");
        } else {
            preFixUpload(str, str2, map, fileUploadListener);
        }
    }

    public void uploadWithFilePath(String str, String str2, String str3, String str4, Map<String, String> map, FileUploadListener fileUploadListener) {
        if (str == null) {
            Log.e(TAG, "you need set file path");
            return;
        }
        if (str2 == null) {
            Log.e(TAG, "you need set debugType");
            return;
        }
        if (str4 == null) {
            Log.e(TAG, "you need set bizCode");
        } else {
            if (str3 == null) {
                Log.e(TAG, "you need set bizType");
                return;
            }
            ArrayList arrayList = new ArrayList();
            arrayList.add(str);
            filePathUpload(arrayList, str2, str3, str4, map, fileUploadListener);
        }
    }

    private void preFixUpload(String str, String str2, Map<String, String> map, FileUploadListener fileUploadListener) {
        List<String> filePath = TLogUtils.getFilePath(TLogInitializer.getInstance().getNameprefix(), 1, null);
        if (filePath == null || filePath.isEmpty()) {
            Log.e(TAG, "uploadFile failure, file path is empty");
        } else {
            filePathUpload(filePath, TLogConstant.MODEL, str, str2, map, fileUploadListener);
        }
    }

    private void filePathUpload(List<String> list, String str, String str2, String str3, Map<String, String> map, FileUploadListener fileUploadListener) {
        if ("exception".equalsIgnoreCase(str2) || TextUtils.isEmpty(str)) {
            Log.w(TAG, "unSupport type :" + str + " " + str2);
            return;
        }
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_LOG_UPLOAD, TAG, "文件上传：触发主动上传文件，" + str2);
        ApplyUploadFileRequestTask.execute(list, str, str2, str3, map, fileUploadListener);
    }

    @Deprecated
    public void uploadWithFilePrefix(String str, String str2) {
        if (str == null) {
            str = TLogInitializer.getInstance().getNameprefix();
        }
        List<String> filePath = TLogUtils.getFilePath(str, 1, null);
        if (filePath == null || filePath.isEmpty()) {
            Log.e(TAG, "uploadFile: ,");
        } else {
            uploadWithFilePath(filePath.get(0), str2);
        }
    }

    @Deprecated
    public void uploadWithFilePath(String str, String str2) {
        if ("exception".equalsIgnoreCase(str2) || TextUtils.isEmpty(str2)) {
            Log.w(TAG, "unSupport type :" + str2);
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("version", "1.0");
            jSONObject.put("appkey", TLogInitializer.getInstance().getAppkey());
            jSONObject.put("appVersion", TLogInitializer.getInstance().getAppVersion());
            jSONObject.put("command", (Object) 65524);
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject2 = new JSONObject();
            jSONArray.add(jSONObject2);
            jSONObject2.put("filePath", (Object) str);
            jSONObject2.put("bizType", (Object) str2);
            jSONObject2.put("type", (Object) "client");
            jSONObject2.put("extData", (Object) new JSONObject());
            jSONObject.put("data", (Object) jSONArray);
            jSONObject.put("user", TLogInitializer.getInstance().getUserNick());
            jSONObject.put(b.JSON_SUCCESS, (Object) true);
            jSONObject.put("deviceId", TLogInitializer.getUTDID());
            String strEncrypt = SimpleCrypto.encrypt(jSONObject.toString(), TLogInitializer.getInstance().getSecurityKey());
            MessageInfo messageInfo = new MessageInfo();
            messageInfo.context = this.mContext;
            messageInfo.content = strEncrypt;
            messageInfo.appKey = TLogInitializer.getInstance().getAppkey();
            messageInfo.ttid = TLogInitializer.getInstance().getTtid();
            messageInfo.deviceId = TLogInitializer.getUTDID();
            messageInfo.publicKeyDigest = TLogSecret.getInstance().getRsaMd5Value();
            MessageSender messageSender = TLogInitializer.getInstance().getMessageSender();
            if (messageSender != null) {
                MessageReponse messageReponseSendMsg = messageSender.sendMsg(messageInfo);
                if (messageReponseSendMsg != null && messageReponseSendMsg.result != null) {
                    CommandDataCenter.getInstance().onData(messageReponseSendMsg.serviceId, messageReponseSendMsg.userId, messageReponseSendMsg.dataId, messageReponseSendMsg.result.getBytes());
                } else {
                    Log.e(TAG, "send request message error,result is null ");
                }
            } else {
                Log.e(TAG, "send request message error,you neee impl message sender ");
            }
        } catch (Exception e) {
            Log.e(TAG, "send request message error ", e);
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_LOG_UPLOAD, TAG, e);
        }
    }
}
