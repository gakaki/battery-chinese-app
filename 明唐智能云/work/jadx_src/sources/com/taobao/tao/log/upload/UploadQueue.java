package com.taobao.tao.log.upload;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public class UploadQueue {
    private String TAG;
    private Map<String, FileUploadListener> fileUploadListenerMap;

    private UploadQueue() {
        this.TAG = "TLOG.UploadQueue";
        this.fileUploadListenerMap = new ConcurrentHashMap();
    }

    private static class CreateInstance {
        private static UploadQueue instance = new UploadQueue();

        private CreateInstance() {
        }
    }

    public static synchronized UploadQueue getInstance() {
        return CreateInstance.instance;
    }

    public void pushListener(String str, FileUploadListener fileUploadListener) {
        if (str == null || fileUploadListener == null) {
            return;
        }
        this.fileUploadListenerMap.put(str, fileUploadListener);
    }

    public FileUploadListener popListener(String str) {
        FileUploadListener fileUploadListener = this.fileUploadListenerMap.get(str);
        if (fileUploadListener == null) {
            return null;
        }
        this.fileUploadListenerMap.remove(str);
        return fileUploadListener;
    }
}
