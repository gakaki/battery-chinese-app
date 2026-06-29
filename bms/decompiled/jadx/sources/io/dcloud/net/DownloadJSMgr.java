package io.dcloud.net;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.net.DownloadMgr;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DownloadJSMgr {
    static final int DELETE = 2;
    static final int SAVE = 1;
    private static DownloadJSMgr mDownloadJSMgr;
    public HashMap<String, AppDownloadInfo> mAppsDownloadTasks;
    AppDownloadInfo curAppSharePref = null;
    Handler mHander = new Handler(Looper.getMainLooper()) { // from class: io.dcloud.net.DownloadJSMgr.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 1) {
                String[] strArr = (String[]) message.obj;
                String str = strArr[0];
                String str2 = strArr[1];
                String str3 = strArr[2];
                SharedPreferences.Editor editorEdit = DownloadJSMgr.this.getAppTaskList(str).sharePref.edit();
                editorEdit.putString(str2, str3);
                editorEdit.commit();
                return;
            }
            if (i == 2) {
                String[] strArr2 = (String[]) message.obj;
                String str4 = strArr2[0];
                String str5 = strArr2[1];
                SharedPreferences sharedPreferences = DownloadJSMgr.this.getAppTaskList(str4).sharePref;
                if (TextUtils.isEmpty(sharedPreferences.getString(str5, ""))) {
                    return;
                }
                sharedPreferences.edit().remove(str5).commit();
            }
        }
    };

    class AppDownloadInfo {
        String appid;
        ArrayList<JsDownload> mList;
        SharedPreferences sharePref;

        AppDownloadInfo(Context context, IWebview iWebview, String str) {
            this.mList = null;
            this.appid = str;
            this.sharePref = context.getSharedPreferences(str + JsDownload.DOWNLOAD_NAME, 0);
            this.mList = new ArrayList<>();
            Map<String, ?> all = this.sharePref.getAll();
            if (all != null) {
                Iterator<String> it = all.keySet().iterator();
                ArrayList<JsDownload> arrayList = this.mList;
                while (it.hasNext()) {
                    try {
                        arrayList.add(new JsDownload(DownloadJSMgr.this, iWebview, new JSONObject((String) all.get(it.next()))));
                    } catch (JSONException unused) {
                    }
                }
                this.mList = arrayList;
            }
        }
    }

    private DownloadJSMgr() {
        this.mAppsDownloadTasks = null;
        if (this.mAppsDownloadTasks == null) {
            this.mAppsDownloadTasks = new HashMap<>();
        }
    }

    private JsDownload createDownloadTask(IWebview iWebview, JSONObject jSONObject) {
        return new JsDownload(this, iWebview, jSONObject);
    }

    private void enumerate(IWebview iWebview, String str, String str2, String str3) {
        String strEnumerateArr;
        AppDownloadInfo appTaskList = getAppTaskList(str3);
        try {
            int i = Integer.parseInt(str2);
            if (i == 0 || i == 1 || i == 2 || i == 3 || i == 4 || i == 5) {
                ArrayList<JsDownload> arrayList = new ArrayList<>();
                if (appTaskList != null && !appTaskList.mList.isEmpty()) {
                    int size = appTaskList.mList.size();
                    for (int i2 = 0; i2 < size; i2++) {
                        JsDownload jsDownload = appTaskList.mList.get(i2);
                        if (jsDownload.mWebview.obtainApp() == null) {
                            jsDownload.mWebview = iWebview;
                        }
                        if (i == jsDownload.mState) {
                            arrayList.add(jsDownload);
                        }
                    }
                }
                strEnumerateArr = enumerateArr(iWebview, arrayList);
            } else {
                strEnumerateArr = enumerateArr(iWebview, appTaskList.mList);
            }
        } catch (Exception unused) {
            ArrayList<JsDownload> arrayList2 = new ArrayList<>();
            if (appTaskList != null && !appTaskList.mList.isEmpty()) {
                int size2 = appTaskList.mList.size();
                for (int i3 = 0; i3 < size2; i3++) {
                    JsDownload jsDownload2 = appTaskList.mList.get(i3);
                    jsDownload2.mWebview = iWebview;
                    if (jsDownload2.mState != 4) {
                        arrayList2.add(jsDownload2);
                    }
                }
            }
            strEnumerateArr = enumerateArr(iWebview, arrayList2);
        }
        Deprecated_JSUtil.execCallback(iWebview, str, strEnumerateArr, JSUtil.f5263OK, true, false);
    }

    private String enumerateArr(IWebview iWebview, ArrayList<JsDownload> arrayList) {
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        if (arrayList != null && !arrayList.isEmpty()) {
            int size = arrayList.size();
            for (int i = 0; i < size; i++) {
                JsDownload jsDownload = arrayList.get(i);
                stringBuffer.append(jsDownload.toSaveJSON());
                jsDownload.addRelWebview(iWebview);
                if (i != size - 1) {
                    stringBuffer.append(",");
                }
            }
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }

    private JsDownload findDownloadTask(IWebview iWebview, String str, String str2) {
        AppDownloadInfo appTaskList = getAppTaskList(str);
        if (appTaskList != null) {
            int size = appTaskList.mList.size();
            for (int i = 0; i < size; i++) {
                JsDownload jsDownload = appTaskList.mList.get(i);
                if (str2.equals(jsDownload.mUUID)) {
                    if (jsDownload.mWebview.obtainApp() != null) {
                        return jsDownload;
                    }
                    jsDownload.mWebview = iWebview;
                    return jsDownload;
                }
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AppDownloadInfo getAppTaskList(String str) {
        return this.mAppsDownloadTasks.get(str);
    }

    private void initAppDownloadList(IWebview iWebview, String str) {
        if (this.mAppsDownloadTasks.containsKey(str)) {
            return;
        }
        this.mAppsDownloadTasks.put(str, new AppDownloadInfo(iWebview.getContext(), iWebview, str));
    }

    private void pushDownloadTask(IWebview iWebview, String str, JsDownload jsDownload) {
        AppDownloadInfo appDownloadInfo = this.mAppsDownloadTasks.get(str);
        if (appDownloadInfo == null) {
            appDownloadInfo = new AppDownloadInfo(iWebview.getContext(), iWebview, str);
            this.mAppsDownloadTasks.put(str, appDownloadInfo);
        }
        appDownloadInfo.mList.add(jsDownload);
    }

    void deleteDownloadTaskInfo(String str, String str2) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 2;
        messageObtain.obj = new String[]{str, str2};
        this.mHander.sendMessage(messageObtain);
    }

    public void dispose() {
        Iterator<String> it = this.mAppsDownloadTasks.keySet().iterator();
        while (it.hasNext()) {
            Iterator<JsDownload> it2 = getAppTaskList(it.next()).mList.iterator();
            while (it2.hasNext()) {
                it2.next().saveInDatabase();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x006b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) {
        String strObtainAppId;
        int i;
        int i2;
        try {
            strObtainAppId = iWebview.obtainFrameView().obtainApp().obtainAppId();
            initAppDownloadList(iWebview, strObtainAppId);
            switch (str) {
                case "start":
                case "resume":
                    JsDownload jsDownloadFindDownloadTask = findDownloadTask(iWebview, strObtainAppId, strArr[0]);
                    jsDownloadFindDownloadTask.start();
                    String str2 = strArr[1];
                    if (!TextUtils.isEmpty(str2)) {
                        JSONObject jSONObject = new JSONObject(str2);
                        if (jSONObject.length() > 0) {
                            Iterator<String> itKeys = jSONObject.keys();
                            while (itKeys.hasNext()) {
                                String next = itKeys.next();
                                jsDownloadFindDownloadTask.setRequestHeader(next, jSONObject.getString(next));
                            }
                        }
                        break;
                    }
                    break;
                case "pause":
                    JsDownload jsDownloadFindDownloadTask2 = findDownloadTask(iWebview, strObtainAppId, strArr[0]);
                    jsDownloadFindDownloadTask2.mPause = true;
                    DownloadMgr.getDownloadMgr().removeTask(jsDownloadFindDownloadTask2.mDownloadNetWork);
                    break;
                case "abort":
                    JsDownload jsDownloadFindDownloadTask3 = findDownloadTask(iWebview, strObtainAppId, strArr[0]);
                    if (!PdrUtil.isEmpty(jsDownloadFindDownloadTask3)) {
                        getAppTaskList(strObtainAppId).mList.remove(jsDownloadFindDownloadTask3);
                        jsDownloadFindDownloadTask3.mPause = true;
                        DownloadMgr.getDownloadMgr().removeTask(jsDownloadFindDownloadTask3.mDownloadNetWork);
                        jsDownloadFindDownloadTask3.abort();
                        break;
                    }
                    break;
                case "clear":
                    AppDownloadInfo appTaskList = getAppTaskList(strObtainAppId);
                    int i3 = Integer.parseInt(strArr[0]);
                    if (appTaskList != null) {
                        for (int size = appTaskList.mList.size() - 1; size >= 0; size--) {
                            JsDownload jsDownload = appTaskList.mList.get(size);
                            if (i3 == -1 || i3 == (i2 = jsDownload.mState) || (i3 == -10000 && i2 != 4)) {
                                jsDownload.abort();
                                appTaskList.mList.remove(size);
                            }
                        }
                        break;
                    }
                    break;
                case "startAll":
                    AppDownloadInfo appTaskList2 = getAppTaskList(strObtainAppId);
                    if (appTaskList2.mList != null) {
                        for (i = 0; i < appTaskList2.mList.size(); i++) {
                            appTaskList2.mList.get(i).start();
                        }
                        break;
                    }
                    break;
                case "enumerate":
                    enumerate(iWebview, strArr[0], strArr[1], strObtainAppId);
                    break;
                case "createDownload":
                    pushDownloadTask(iWebview, strObtainAppId, createDownloadTask(iWebview, new JSONObject(strArr[0])));
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
        return null;
    }

    void saveDownloadTaskInfo(String str, String str2, String str3) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 1;
        messageObtain.obj = new String[]{str, str2, str3};
        this.mHander.sendMessage(messageObtain);
    }

    protected static DownloadJSMgr getInstance() {
        if (mDownloadJSMgr == null) {
            mDownloadJSMgr = new DownloadJSMgr();
        }
        return mDownloadJSMgr;
    }
}
