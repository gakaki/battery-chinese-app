package com.taobao.accs.net;

import anet.channel.NoAvailStrategyException;
import anet.channel.Session;
import anet.channel.SessionCenter;
import anet.channel.entity.ConnType;
import com.alibaba.sdk.android.error.ErrorCode;
import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.AccsState;
import com.taobao.accs.utl.UtilityImpl;
import java.net.ConnectException;
import java.security.InvalidParameterException;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class r implements Runnable {
    final /* synthetic */ j a;

    r(j jVar) {
        this.a = jVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        ErrorCode errorCodeBuild = AccsErrorCode.SUCCESS;
        try {
            SessionCenter sessionCenter = SessionCenter.getInstance(this.a.i.getAppKey());
            boolean z = false;
            this.a.a(sessionCenter, this.a.i.getInappHost(), false);
            Session throwsException = null;
            try {
                try {
                    try {
                        try {
                            try {
                                throwsException = sessionCenter.getThrowsException(this.a.b((String) null), ConnType.TypeLevel.SPDY, com.heytap.mcssdk.constant.a.d);
                            } catch (InvalidParameterException e) {
                                errorCodeBuild = AccsErrorCode.NETWORK_INAPP_ARGS_INVALID.copy().detail(e.getMessage()).build();
                            }
                        } catch (TimeoutException e2) {
                            errorCodeBuild = AccsErrorCode.NETWORK_INAPP_TIMEOUT.copy().detail(AccsErrorCode.getAllDetails(e2.getMessage())).build();
                        }
                    } catch (ConnectException e3) {
                        errorCodeBuild = AccsErrorCode.NETWORK_INAPP_CONNECT_FAIL.copy().detail(AccsErrorCode.getAllDetails(e3.getMessage())).build();
                    }
                } catch (NoAvailStrategyException e4) {
                    errorCodeBuild = AccsErrorCode.NETWORK_INAPP_NO_STRATEGY.copy().detail(e4.getMessage()).build();
                }
            } catch (Throwable th) {
                if (UtilityImpl.g(this.a.d)) {
                    errorCodeBuild = AccsErrorCode.NETWORK_INAPP_EXCEPTION.copy().detail(AccsErrorCode.getAllDetails(AccsErrorCode.getExceptionInfo(th))).build();
                } else {
                    errorCodeBuild = AccsErrorCode.NO_NETWORK.copy().detail(AccsErrorCode.getExceptionInfo(th)).build();
                }
            }
            if (throwsException != null) {
                throwsException.ping(true);
                z = true;
            } else if (errorCodeBuild.getCodeInt() != AccsErrorCode.SUCCESS.getCodeInt()) {
                this.a.t.e(errorCodeBuild.toString());
                AccsState.getInstance().b(this.a.m, AccsState.RECENT_ERRORS, Integer.valueOf(errorCodeBuild.getCodeInt()));
            } else {
                this.a.t.e("reconnect fail");
                AccsState.getInstance().b(this.a.m, AccsState.RECENT_ERRORS, "reconnect session null");
            }
            if (z) {
                return;
            }
            this.a.r();
        } finally {
        }
    }
}
