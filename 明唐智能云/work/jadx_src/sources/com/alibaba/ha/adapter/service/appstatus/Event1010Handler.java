package com.alibaba.ha.adapter.service.appstatus;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import com.alibaba.motu.tbrest.SendService;
import com.mtxny.ibms.constant.URLConstant;
import com.xiaomi.mipush.sdk.Constants;
import java.io.File;
import java.io.FileInputStream;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class Event1010Handler implements AppStatusCallbacks {
    public static final String HISTORY_FILE_NAME = "aliha-appstatus1010.adt";
    public static final int MAX_HISTORY_EVENT_CNT = 600;
    public static final int MAX_HISTORY_FILE_SIZE = 40960;
    public static String TAG = "AliHaAdapter.Event1010Handler";
    public static Event1010Handler s_instance;
    public Application mApplication;
    public Map<String, String> mExtMap;
    public List<Long> mHistoryEvents;
    public long mToForegroundTimestamp = 0;
    public Object mLockObj = new Object();
    public AsyncThreadPool asyncTaskThread = new AsyncThreadPool();

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityDestroyed(Activity activity) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityPaused(Activity activity) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityResumed(Activity activity) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityStarted(Activity activity) {
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onActivityStopped(Activity activity) {
    }

    public static synchronized Event1010Handler getInstance() {
        if (s_instance == null) {
            s_instance = new Event1010Handler();
        }
        return s_instance;
    }

    public void init(Application application, Map<String, String> map) {
        this.mApplication = application;
        this.mExtMap = map;
        this.asyncTaskThread.start(new Runnable() { // from class: com.alibaba.ha.adapter.service.appstatus.Event1010Handler.1
            @Override // java.lang.Runnable
            public void run() {
                synchronized (Event1010Handler.this.mLockObj) {
                    List fileData = Event1010Handler.this.readFileData();
                    if (fileData == null) {
                        Event1010Handler.this.mHistoryEvents = null;
                    } else {
                        Event1010Handler.this.mHistoryEvents = new ArrayList(fileData);
                    }
                    if (Event1010Handler.this.mHistoryEvents != null && Event1010Handler.this.mHistoryEvents.size() > 0) {
                        if (Event1010Handler.this.sendEvent("", Event1010Handler.this.makeTimestampExtData(null))) {
                            Event1010Handler.this.clearHistory();
                        }
                    }
                }
            }
        });
    }

    private void _send1010Hit(final long j) {
        if (j > 0) {
            this.asyncTaskThread.start(new Runnable() { // from class: com.alibaba.ha.adapter.service.appstatus.Event1010Handler.2
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (Event1010Handler.this.mLockObj) {
                        long time = new Date().getTime();
                        if (Event1010Handler.this.sendEvent("" + j, Event1010Handler.this.makeTimestampExtData(Long.valueOf(time)))) {
                            Event1010Handler.this.clearHistory();
                        } else {
                            Event1010Handler.this.addHistory(Long.valueOf(time));
                        }
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<String, String> makeTimestampExtData(Long l) {
        String strSubstring;
        HashMap map = new HashMap();
        List<Long> list = this.mHistoryEvents;
        if (list == null || list.size() <= 0) {
            strSubstring = "";
        } else {
            StringBuffer stringBuffer = new StringBuffer();
            Iterator<Long> it = this.mHistoryEvents.iterator();
            while (it.hasNext()) {
                stringBuffer.append(it.next());
                stringBuffer.append("_");
            }
            strSubstring = stringBuffer.toString();
        }
        if (l != null && l.longValue() > 0) {
            strSubstring = strSubstring + l;
        } else if (strSubstring.length() > 1) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
        }
        map.put("_timestamps", strSubstring);
        return map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clearHistory() {
        this.mHistoryEvents = null;
        write2File();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addHistory(Long l) {
        if (l == null) {
            return;
        }
        if (this.mHistoryEvents == null) {
            this.mHistoryEvents = new ArrayList();
        }
        if (this.mHistoryEvents.size() >= 600) {
            this.mHistoryEvents.remove(0);
        }
        this.mHistoryEvents.add(l);
        write2File();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean sendEvent(Object obj, Map<String, String> map) {
        HashMap map2 = new HashMap(this.mExtMap);
        if (map != null) {
            map2.putAll(map);
        }
        return SendService.getInstance().sendRequest(null, System.currentTimeMillis(), Constants.ACCEPT_TIME_SEPARATOR_SERVER, 1010, obj, null, null, map2).booleanValue();
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onSwitchBackground() {
        _send1010Hit(SystemClock.elapsedRealtime() - this.mToForegroundTimestamp);
    }

    @Override // com.alibaba.ha.adapter.service.appstatus.AppStatusCallbacks
    public void onSwitchForeground() {
        this.mToForegroundTimestamp = SystemClock.elapsedRealtime();
    }

    private void write2File() {
        ObjectOutputStream objectOutputStream;
        Throwable th;
        try {
        } catch (Throwable th2) {
            objectOutputStream = null;
            th = th2;
        }
        if (this.mHistoryEvents != null && this.mHistoryEvents.size() != 0) {
            objectOutputStream = new ObjectOutputStream(this.mApplication.openFileOutput(HISTORY_FILE_NAME, 0));
            try {
                Long[] lArr = new Long[this.mHistoryEvents.size()];
                this.mHistoryEvents.toArray(lArr);
                objectOutputStream.writeObject(lArr);
                objectOutputStream.flush();
            } catch (Throwable th3) {
                th = th3;
                try {
                    Log.w(TAG, th.getMessage());
                    if (objectOutputStream == null) {
                        return;
                    }
                } catch (Throwable th4) {
                    if (objectOutputStream != null) {
                        try {
                            objectOutputStream.close();
                        } catch (Exception e) {
                            Log.w(TAG, e.getMessage());
                        }
                    }
                    throw th4;
                }
            }
            try {
                objectOutputStream.close();
                return;
            } catch (Exception e2) {
                Log.w(TAG, e2.getMessage());
                return;
            }
        }
        File file = new File(this.mApplication.getApplicationContext().getFilesDir().getPath() + URLConstant.sp + HISTORY_FILE_NAME);
        if (file.exists()) {
            file.delete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<Long> readFileData() {
        ObjectInputStream objectInputStream;
        FileInputStream fileInputStreamOpenFileInput;
        int iAvailable;
        List<Long> listAsList = null;
        try {
            fileInputStreamOpenFileInput = this.mApplication.openFileInput(HISTORY_FILE_NAME);
            iAvailable = fileInputStreamOpenFileInput.available();
        } catch (Throwable th) {
            th = th;
            objectInputStream = null;
        }
        if (iAvailable != 0 && iAvailable <= 40960) {
            objectInputStream = new ObjectInputStream(fileInputStreamOpenFileInput);
            try {
                listAsList = Arrays.asList((Long[]) objectInputStream.readObject());
            } catch (Throwable th2) {
                th = th2;
                try {
                    Log.w(TAG, th.getMessage());
                    return listAsList;
                } finally {
                    if (objectInputStream != null) {
                        try {
                            objectInputStream.close();
                        } catch (Exception e) {
                            Log.w(TAG, e.getMessage());
                        }
                    }
                }
            }
            return listAsList;
        }
        return null;
    }
}
