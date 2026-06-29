package com.taobao.agoo;

import android.content.Context;
import android.text.TextUtils;
import com.alibaba.sdk.android.error.ErrorCode;
import com.taobao.accs.ACCSManager;
import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.IACCSManager;
import com.taobao.accs.IAgooAppReceiver;
import com.taobao.accs.utl.ALog;
import org.android.agoo.common.Config;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
final class c extends IAgooAppReceiver {
    final /* synthetic */ IRegister a;
    final /* synthetic */ Context b;
    final /* synthetic */ IACCSManager c;
    final /* synthetic */ String d;
    final /* synthetic */ String e;

    c(IRegister iRegister, Context context, IACCSManager iACCSManager, String str, String str2) {
        this.a = iRegister;
        this.b = context;
        this.c = iACCSManager;
        this.d = str;
        this.e = str2;
    }

    @Override // com.taobao.accs.IAppReceiverV2
    public void onBindApp(int i, String str, String str2) {
        if (i == AccsErrorCode.SUCCESS.getCodeInt()) {
            onBindApp(i, str2);
        } else if (this.a != null) {
            ErrorCode errorCodeBuild = a.a(i, str).detail("bindApp").build();
            this.a.onFailure(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
        }
    }

    @Override // com.taobao.accs.IAppReceiverV2, com.taobao.accs.IAppReceiverV1
    public void onBindApp(int i, String str) {
        try {
            ALog.i("TaobaoRegister", "onBindApp", "errorCode", Integer.valueOf(i));
            if (i == AccsErrorCode.SUCCESS.getCodeInt()) {
                if (TaobaoRegister.mRequestListener == null) {
                    com.taobao.agoo.a.b unused = TaobaoRegister.mRequestListener = new com.taobao.agoo.a.b(this.b);
                }
                this.c.registerDataListener(this.b, "AgooDeviceCmd", TaobaoRegister.mRequestListener);
                if (com.taobao.agoo.a.b.b.b(this.b.getPackageName()) && Config.getDeviceToken(this.b) != null) {
                    ALog.i("TaobaoRegister", "agoo aready Registered return ", new Object[0]);
                    if (this.a != null) {
                        this.a.onSuccess(Config.getDeviceToken(this.b));
                        return;
                    }
                    return;
                }
                byte[] bArrA = com.taobao.agoo.a.a.c.a(this.b, this.d, this.e);
                if (bArrA == null) {
                    if (this.a != null) {
                        this.a.onFailure(a.REGISTER_DATA_ERROR.getCode(), a.REGISTER_DATA_ERROR.getMsg());
                        return;
                    }
                    return;
                }
                String strSendRequest = this.c.sendRequest(this.b, new ACCSManager.AccsRequest(null, "AgooDeviceCmd", bArrA, null));
                if (TextUtils.isEmpty(strSendRequest)) {
                    if (this.a != null) {
                        this.a.onFailure(a.ACCS_CHECK_ERROR.getCode(), a.ACCS_CHECK_ERROR.getMsg());
                        return;
                    }
                    return;
                } else {
                    if (this.a != null) {
                        TaobaoRegister.mRequestListener.a.put(strSendRequest, this.a);
                        return;
                    }
                    return;
                }
            }
            if (this.a != null) {
                ErrorCode errorCodeBuild = a.a(i, "no error msg").detail("bindApp").build();
                this.a.onFailure(errorCodeBuild.getCode(), errorCodeBuild.getMsg());
            }
        } catch (Throwable th) {
            ALog.e("TaobaoRegister", "register onBindApp", th, new Object[0]);
        }
    }

    @Override // com.taobao.accs.IAgooAppReceiver
    public String getAppkey() {
        return this.d;
    }
}
