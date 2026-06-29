package com.alibaba.sdk.android.push.g;

import android.content.Context;
import android.util.Log;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import com.alibaba.sdk.android.error.ErrorCode;
import com.alibaba.sdk.android.push.CommonCallback;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class h extends com.alibaba.sdk.android.push.common.util.a.c {
    private static AmsLogger c = AmsLogger.getLogger("MPS:VipRequestTask");
    private CommonCallback d;

    public h(Context context, String str, CommonCallback commonCallback) {
        super(context, str);
        this.d = commonCallback;
    }

    private void a(int i, com.alibaba.sdk.android.push.common.util.a.b bVar, CommonCallback commonCallback) {
        ErrorCode errorCodeBuild;
        String code;
        if (commonCallback == null) {
            return;
        }
        c.d("requestType: " + i + ", errorCode:" + bVar.c + ", httpcode: " + bVar.b + ", content:" + bVar.a);
        if (!bVar.c.getCode().equals(com.alibaba.sdk.android.push.common.a.d.a.getCode())) {
            if (commonCallback != null) {
                commonCallback.onFailed(bVar.c.getCode(), bVar.c.getMsg());
                return;
            }
            return;
        }
        try {
            String strA = i.a(i, bVar.b, bVar.a);
            if (commonCallback != null) {
                commonCallback.onSuccess(strA);
            }
        } catch (com.alibaba.sdk.android.push.b.f e) {
            c.e("Vip call failed", e);
            if (commonCallback != null) {
                code = e.a().getCode();
                errorCodeBuild = e.a();
                commonCallback.onFailed(code, errorCodeBuild.getMsg());
            }
        } catch (Throwable th) {
            c.e("Vip call faled.", th);
            if (commonCallback != null) {
                errorCodeBuild = com.alibaba.sdk.android.push.common.a.d.k.copy().msg(th.getMessage()).detail(Log.getStackTraceString(th)).build();
                code = errorCodeBuild.getCode();
                commonCallback.onFailed(code, errorCodeBuild.getMsg());
            }
        }
    }

    @Override // com.alibaba.sdk.android.push.common.util.a.c
    protected Map<String, String> a(Context context, Map<String, String> map) {
        return com.alibaba.sdk.android.ams.common.util.c.a(map);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.alibaba.sdk.android.push.common.util.a.c, android.os.AsyncTask
    /* JADX INFO: renamed from: a */
    public void onPostExecute(com.alibaba.sdk.android.push.common.util.a.b bVar) {
        super.onPostExecute(bVar);
        a(a(), bVar, this.d);
    }
}
