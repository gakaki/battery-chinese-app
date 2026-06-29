package com.alibaba.sdk.android.feedback.a;

import com.alibaba.sdk.android.feedback.util.IUnreadCountCallback;
import com.alibaba.sdk.android.feedback.util.IWxCallback;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class f implements IWxCallback {
    final /* synthetic */ IUnreadCountCallback a;
    final /* synthetic */ long b;
    final /* synthetic */ c c;

    f(c cVar, IUnreadCountCallback iUnreadCountCallback, long j) {
        this.c = cVar;
        this.a = iUnreadCountCallback;
        this.b = j;
    }

    @Override // com.alibaba.sdk.android.feedback.util.IWxCallback
    public void onError(int i, String str) {
        IUnreadCountCallback iUnreadCountCallback = this.a;
        if (iUnreadCountCallback != null) {
            iUnreadCountCallback.onError(i, str);
            UTWrapper.commitErrEvent(UTWrapper.FB_CALL_UNREAD_FAILED, "network error");
            com.alibaba.sdk.android.feedback.xblink.i.g.b("FeedbackNetwork", "getFeedbackUnreadCount error:" + str + ". This might be error of the internet settings");
        }
    }

    @Override // com.alibaba.sdk.android.feedback.util.IWxCallback
    public void onProgress(int i) {
    }

    @Override // com.alibaba.sdk.android.feedback.util.IWxCallback
    public void onSuccess(Object... objArr) {
        if (objArr == null || objArr.length <= 0 || !(objArr[0] instanceof String)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject((String) objArr[0]);
            if (jSONObject.optInt("code") == 0) {
                int iOptInt = jSONObject.getJSONObject("data").optInt("msgCount");
                if (this.a != null) {
                    this.a.onSuccess(iOptInt);
                }
                UTWrapper.commitEvent(UTWrapper.FB_CALL_UNREAD_SUCCESS, System.currentTimeMillis() - this.b, null);
            }
        } catch (Exception e) {
            IUnreadCountCallback iUnreadCountCallback = this.a;
            if (iUnreadCountCallback != null) {
                iUnreadCountCallback.onError(0, "parse data error");
            }
            e.printStackTrace();
            UTWrapper.commitErrEvent(UTWrapper.FB_CALL_UNREAD_FAILED, "parse data error");
        }
    }
}
