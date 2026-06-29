package com.ali.ha.fulltrace;

import com.ali.ha.fulltrace.logger.Logger;
import com.alibaba.motu.tbrest.SendService;

/* JADX INFO: loaded from: classes.dex */
public class SendManager {
    private static final String TAG = "SendManager";
    private static final String arg1 = "AliHA";
    private static final Integer eventId = 61004;
    private static final String host = null;

    public static boolean send(String str, String str2) {
        try {
            Boolean boolSendRequest = SendService.getInstance().sendRequest(host, System.currentTimeMillis(), null, eventId.intValue(), arg1, str2, str, null);
            if (boolSendRequest.booleanValue()) {
                Logger.i(TAG, "send success");
            } else {
                Logger.w(TAG, "send failure");
            }
            return boolSendRequest.booleanValue();
        } catch (Throwable th) {
            Logger.throwException(th);
            return false;
        }
    }
}
