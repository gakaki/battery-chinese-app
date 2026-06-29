package com.ali.telescope.internal.report;

import android.content.Context;
import android.util.Log;
import com.ali.telescope.interfaces.TelescopeEventData;
import com.alibaba.motu.tbrest.SendService;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class SendManager {
    private static long s_session_start_timestamp = System.currentTimeMillis();
    private static List<TelescopeEventData> dataListeners = new ArrayList();
    public static byte SEND_TOOL_SWITCH = 1;

    public static void initRestAPI(Context context) {
    }

    public static void addListener(TelescopeEventData telescopeEventData) {
        if (telescopeEventData != null) {
            dataListeners.add(telescopeEventData);
        }
    }

    public static boolean sendReport(String str) {
        byte b = SEND_TOOL_SWITCH;
        if (b == 0) {
            Log.w("Telescope.SendManager", "send report error,us send tool switch is 0");
            return false;
        }
        if (b != 1) {
            return false;
        }
        Long lValueOf = Long.valueOf(System.currentTimeMillis());
        Integer num = 61004;
        Boolean boolSendRequest = SendService.getInstance().sendRequest(null, lValueOf.longValue(), "ALIHA", num.intValue(), "telescope", str, null, null);
        if (boolSendRequest.booleanValue()) {
            Iterator<TelescopeEventData> it = dataListeners.iterator();
            while (it.hasNext()) {
                it.next().onListener(lValueOf.longValue(), "ALIHA", num.intValue(), "telescope", str, null, null);
            }
        }
        return boolSendRequest.booleanValue();
    }
}
