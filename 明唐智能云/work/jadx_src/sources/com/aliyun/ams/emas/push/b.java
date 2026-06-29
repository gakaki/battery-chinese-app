package com.aliyun.ams.emas.push;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import com.aliyun.ams.emas.push.notification.CPushMessage;
import com.taobao.accs.common.ThreadPoolExecutorFactory;
import com.taobao.accs.utl.ALog;
import com.taobao.accs.utl.JsonUtility;
import java.util.Map;
import org.android.agoo.common.AgooConstants;
import org.android.agoo.common.Config;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class b {
    b() {
    }

    public static void a(Context context, Intent intent, IAgooPushConfig iAgooPushConfig, IAgooPushCallback iAgooPushCallback) throws JSONException {
        try {
            String stringExtra = intent.getStringExtra("id");
            if (TextUtils.isEmpty(stringExtra)) {
                ALog.e("AgooPushHandler", "handle message Null messageId!", new Object[0]);
                return;
            }
            String stringExtra2 = intent.getStringExtra(AgooConstants.MESSAGE_BODY);
            String stringExtra3 = intent.getStringExtra("task_id");
            String stringExtra4 = intent.getStringExtra("extData");
            String stringExtra5 = intent.getStringExtra(AgooConstants.MESSAGE_SOURCE);
            if (TextUtils.isEmpty(stringExtra2)) {
                ALog.e("AgooPushHandler", "handle message json body is Empty!", new Object[0]);
                return;
            }
            Map<String, String> map = null;
            try {
                map = JsonUtility.toMap(new JSONObject(stringExtra2));
            } catch (JSONException e) {
                ALog.e("AgooPushHandler", "Parse json error:", e, new Object[0]);
            }
            try {
                int i = Integer.parseInt(map.get("type"));
                h.imortantLogger.d("handle message, messageId:" + stringExtra + ", type:" + i + ", msg receive:" + stringExtra2);
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    h.imortantLogger.d(entry.getKey() + " --> " + entry.getValue());
                }
                String str = map.get("msg_id");
                map.put("task_id", stringExtra3);
                map.put("extData", stringExtra4);
                map.put(AgooConstants.MESSAGE_SOURCE, stringExtra5);
                map.put(AgooConstants.MESSAGE_BODY_MSG_ID_ALIYUN_FLAG, str);
                if (h.b()) {
                    h.imortantLogger.d("Push received in DoNotDisturb time window, ignored.");
                } else {
                    a(context, iAgooPushConfig, iAgooPushCallback, stringExtra, map, i);
                }
            } catch (Throwable th) {
                ALog.e("AgooPushHandler", "Wrong message Type Define!", th, new Object[0]);
            }
        } catch (Throwable th2) {
            ALog.e("AgooPushHandler", "onHandleCallException", th2, new Object[0]);
        }
    }

    private static void a(Context context, IAgooPushConfig iAgooPushConfig, Map<String, String> map, g gVar) {
        String str = map.get("image");
        String str2 = map.get("big_picture");
        if (TextUtils.isEmpty(str) && TextUtils.isEmpty(str2)) {
            gVar.a(iAgooPushConfig.customNotificationUI(context, map));
        } else {
            ThreadPoolExecutorFactory.execute(new c(iAgooPushConfig, context, map, Looper.myLooper() != null ? new Handler(Looper.myLooper()) : null, gVar));
        }
    }

    private static void a(Context context, IAgooPushConfig iAgooPushConfig, IAgooPushCallback iAgooPushCallback, String str, Map<String, String> map, int i) {
        com.aliyun.ams.emas.push.notification.f fVar = new com.aliyun.ams.emas.push.notification.f();
        if (i == 1) {
            try {
                String strB = Config.b(context);
                com.aliyun.ams.emas.push.notification.c cVarB = fVar.b(map, strB, str);
                if (cVarB != null) {
                    h.a(context, cVarB.f(), i);
                    if (iAgooPushConfig.showNotificationNow(context, map)) {
                        a(context, iAgooPushConfig, map, new e(cVarB, fVar, context, iAgooPushCallback));
                    } else {
                        h.imortantLogger.i("do not build notification as user request");
                        iAgooPushCallback.onNotificationReceivedWithoutShow(context, cVarB.b(), cVarB.c(), cVarB.e(), cVarB.a(), cVarB.h(), cVarB.d());
                    }
                } else {
                    ALog.e("AgooPushHandler", "Notify title is null or server push data Error appId =  " + strB, new Object[0]);
                }
                return;
            } catch (Throwable th) {
                ALog.e("AgooPushHandler", "Notify message error:", th, new Object[0]);
                return;
            }
        }
        if (i == 2) {
            try {
                CPushMessage cPushMessageA = fVar.a(map, Config.b(context), str);
                if (cPushMessageA != null) {
                    h.a(context, cPushMessageA.getMessageId(), i);
                    try {
                        ALog.i("AgooPushHandler", "messageId=" + cPushMessageA.getMessageId() + ";appId=" + cPushMessageA.getAppId() + ";messageType=msg", null, 1);
                    } catch (Throwable th2) {
                        ALog.e("AgooPushHandler", "ut log error", th2, new Object[0]);
                    }
                    iAgooPushCallback.onMessageArrived(context, cPushMessageA);
                    return;
                }
                return;
            } catch (Throwable th3) {
                ALog.e("AgooPushHandler", "Custom message parse error:", th3, new Object[0]);
                return;
            }
        }
        ALog.e("AgooPushHandler", "Wrong message Type Define!", new Object[0]);
    }

    public static void a(Context context, Intent intent, IAgooPushCallback iAgooPushCallback) {
        try {
            String stringExtra = intent.getStringExtra(AgooMessageReceiver.MESSAGE_ID);
            String stringExtra2 = intent.getStringExtra("title");
            String stringExtra3 = intent.getStringExtra("summary");
            String stringExtra4 = intent.getStringExtra("extraMap");
            int intExtra = intent.getIntExtra("notificationOpenType", 1);
            h.imortantLogger.d("notification opened " + stringExtra);
            iAgooPushCallback.onNotificationOpened(context, stringExtra2, stringExtra3, stringExtra4, intExtra);
        } catch (Throwable th) {
            ALog.e("AgooPushHandler", "Handle notification open action failed.", th, new Object[0]);
        }
    }

    public static void b(Context context, Intent intent, IAgooPushCallback iAgooPushCallback) {
        try {
            String stringExtra = intent.getStringExtra(AgooMessageReceiver.MESSAGE_ID);
            String stringExtra2 = intent.getStringExtra("title");
            String stringExtra3 = intent.getStringExtra("summary");
            String stringExtra4 = intent.getStringExtra("extraMap");
            int intExtra = intent.getIntExtra("notificationOpenType", 1);
            h.imortantLogger.d("notification deleted " + stringExtra);
            iAgooPushCallback.onNotificationRemoved(context, stringExtra2, stringExtra3, stringExtra4, intExtra, stringExtra);
        } catch (Throwable th) {
            ALog.e("AgooPushHandler", "Handle notification delete action failed.", th, new Object[0]);
        }
    }
}
