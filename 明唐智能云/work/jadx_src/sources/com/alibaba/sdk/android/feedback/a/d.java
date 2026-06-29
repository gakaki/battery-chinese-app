package com.alibaba.sdk.android.feedback.a;

import com.alibaba.sdk.android.feedback.util.IWxCallback;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class d implements IWxCallback {
    final /* synthetic */ Callable a;
    final /* synthetic */ long b;
    final /* synthetic */ Callable c;
    final /* synthetic */ c d;

    d(c cVar, Callable callable, long j, Callable callable2) {
        this.d = cVar;
        this.a = callable;
        this.b = j;
        this.c = callable2;
    }

    @Override // com.alibaba.sdk.android.feedback.util.IWxCallback
    public void onError(int i, String str) {
        try {
            if (this.c != null) {
                this.c.call();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        UTWrapper.commitErrEvent(UTWrapper.FB_CALL_GET_CONFIG_FAILED, "network error");
        com.alibaba.sdk.android.feedback.xblink.i.g.a("FeedbackNetwork", "conf onError:" + str + ". This might be error of the internet settings");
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
            if (jSONObject.optInt("code") != 0) {
                if (this.c != null) {
                    this.c.call();
                    return;
                }
                return;
            }
            JSONObject jSONObject2 = jSONObject.getJSONObject("data");
            a.b(jSONObject2.toString());
            a.a(jSONObject2.toString());
            if (this.a != null) {
                this.a.call();
            }
            UTWrapper.commitEvent(UTWrapper.FB_CALL_GET_CONFIG_SUCCESS, System.currentTimeMillis() - this.b, null);
            com.alibaba.sdk.android.feedback.xblink.i.g.a("FeedbackNetwork", "success retrieved the conf: " + jSONObject2.toString());
        } catch (Exception e) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("FeedbackNetwork", "parse json data exception: " + e.getMessage());
            UTWrapper.commitErrEvent(UTWrapper.FB_CALL_GET_CONFIG_FAILED, "parse data error");
            try {
                if (this.c != null) {
                    this.c.call();
                }
            } catch (Exception unused) {
            }
        }
    }
}
