package com.aliyun.ams.emas.push.notification;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import androidx.core.content.ContextCompat;
import com.alibaba.sdk.android.logger.ILog;
import com.aliyun.ams.emas.push.AgooMessageReceiver;
import com.aliyun.ams.emas.push.h;
import com.taobao.accs.dispatch.IntentDispatch;
import com.taobao.accs.utl.ALog;
import com.taobao.agoo.TaobaoRegister;
import java.util.Iterator;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class e {
    public static final int TYPE_FROM_ACTIVITY = 1;
    public static final int TYPE_FROM_SERVICE = 0;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v29 */
    /* JADX WARN: Type inference failed for: r1v30 */
    /* JADX WARN: Type inference failed for: r1v31 */
    /* JADX WARN: Type inference failed for: r1v34, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v43 */
    /* JADX WARN: Type inference failed for: r1v44 */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v15, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v21 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r2v7, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9 */
    public int a(Intent intent, Context context, int i) {
        String str;
        ILog iLog;
        StringBuilder sb;
        String str2;
        ?? r2;
        String str3;
        String str4;
        ?? r1;
        ?? r22;
        ?? r23;
        ?? r12;
        boolean z;
        boolean z2;
        Class<?> clsA = h.a();
        if (AgooConstants.NOTIFICATION_TYPE_OPEN.equals(intent.getStringExtra(AgooConstants.ACTION_TYPE))) {
            Intent intent2 = (Intent) intent.getExtras().get(AgooConstants.KEY_REAL_INTENT);
            intent2.setFlags(335544320);
            String stringExtra = intent2.getStringExtra("msgId");
            String stringExtra2 = intent2.getStringExtra("title");
            String stringExtra3 = intent2.getStringExtra("summary");
            String stringExtra4 = intent.getStringExtra("extData");
            int intExtra = intent2.getIntExtra("notificationOpenType", 1);
            int intExtra2 = intent2.getIntExtra("notificationId", 0);
            String stringExtra5 = intent2.getStringExtra("extraMap");
            try {
                Intent intent3 = new Intent();
                try {
                    intent3.setPackage(context.getPackageName());
                    intent3.setAction(AgooMessageReceiver.NOTIFICATION_OPENED_ACTION);
                    intent3.putExtra(AgooMessageReceiver.MESSAGE_ID, stringExtra);
                    intent3.putExtra("title", stringExtra2);
                    intent3.putExtra("summary", stringExtra3);
                    intent3.putExtra("extraMap", stringExtra5);
                    intent3.putExtra("notificationOpenType", intExtra);
                    intent3.putExtra("notificationId", intExtra2);
                    ?? r24 = 12;
                    if (Build.VERSION.SDK_INT >= 12) {
                        intent3.setFlags(32);
                    }
                    try {
                        if (clsA == null) {
                            try {
                                Context context2 = context;
                                context2.sendBroadcast(intent3, context.getPackageName() + ".AGOO");
                                r24 = context2;
                            } catch (Throwable th) {
                                th = th;
                                r24 = context;
                                str2 = stringExtra4;
                                r2 = r24;
                                str3 = ")";
                                str4 = "Open msg(";
                                r1 = "MPS:CPushServiceListener";
                                r22 = r2;
                                try {
                                    ALog.e(r1, "startActivity error", th, new Object[0]);
                                    h.imortantLogger.i(str4 + stringExtra + str3);
                                    r23 = r22;
                                    TaobaoRegister.clickMessage(r23, stringExtra, str2);
                                    return 0;
                                } catch (Throwable th2) {
                                    h.imortantLogger.i(str4 + stringExtra + str3);
                                    TaobaoRegister.clickMessage(r22, stringExtra, str2);
                                    throw th2;
                                }
                            }
                        } else {
                            Context context3 = context;
                            intent3.setClass(context3, clsA);
                            IntentDispatch.dispatchIntent(context3, intent3, clsA.getName());
                            r24 = context3;
                        }
                        if (i == 0 && "android.intent.action.MAIN".equals(intent2.getAction()) && g.a(context)) {
                            h.imortantLogger.d("app is in front, action:" + intent2.getAction());
                        } else {
                            ?? r13 = 4;
                            try {
                                if (intExtra == 4) {
                                    try {
                                        ALog.i("MPS:CPushServiceListener", "open with no action", new Object[0]);
                                    } catch (Throwable th3) {
                                        th = th3;
                                        r12 = "MPS:CPushServiceListener";
                                        str2 = stringExtra4;
                                        str3 = ")";
                                        str4 = "Open msg(";
                                        r1 = r12;
                                        r22 = r24;
                                        ALog.e(r1, "startActivity error", th, new Object[0]);
                                        h.imortantLogger.i(str4 + stringExtra + str3);
                                        r23 = r22;
                                    }
                                } else {
                                    r13 = "MPS:CPushServiceListener";
                                    if (intExtra == 1) {
                                        ALog.i(r13, "open app", new Object[0]);
                                        if (Build.VERSION.SDK_INT >= 11 && i == 0) {
                                            if (ContextCompat.checkSelfPermission(r24, "android.permission.GET_TASKS") == 0 && ContextCompat.checkSelfPermission(r24, "android.permission.REORDER_TASKS") == 0) {
                                                ActivityManager activityManager = (ActivityManager) r24.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME);
                                                Iterator<ActivityManager.RunningTaskInfo> it = activityManager.getRunningTasks(Integer.MAX_VALUE).iterator();
                                                while (true) {
                                                    if (!it.hasNext()) {
                                                        z = true;
                                                        z2 = true;
                                                        break;
                                                    }
                                                    ActivityManager.RunningTaskInfo next = it.next();
                                                    if (next.topActivity.getPackageName().equals(context.getPackageName())) {
                                                        z2 = false;
                                                        ALog.d(r13, "move task to front", new Object[0]);
                                                        try {
                                                            activityManager.moveTaskToFront(next.id, 0);
                                                            z = true;
                                                            break;
                                                        } catch (Throwable th4) {
                                                            ALog.w(r13, "move task to front fail", th4, new Object[0]);
                                                        }
                                                    }
                                                }
                                                if (z == z2) {
                                                    ALog.w(r13, "do not find corresponing running task, start app with launch activity", new Object[0]);
                                                    r24.startActivity(intent2);
                                                }
                                            } else {
                                                ALog.d(r13, "no get tasks and reorder tasks permission, start app with launch activity", new Object[0]);
                                                r24.startActivity(intent2);
                                            }
                                        } else {
                                            ALog.w(r13, "sdk version < 11 or start from activity, start app with launch activity", new Object[0]);
                                            r24.startActivity(intent2);
                                        }
                                    } else {
                                        if (intExtra == 2) {
                                            ALog.d(r13, "open activity", new Object[0]);
                                        } else if (intExtra == 3) {
                                            ALog.d(r13, "open url", new Object[0]);
                                        }
                                        r24.startActivity(intent2);
                                    }
                                }
                            } catch (Throwable th5) {
                                th = th5;
                                r12 = r13;
                                str2 = stringExtra4;
                                str3 = ")";
                                str4 = "Open msg(";
                                r1 = r12;
                                r22 = r24;
                                ALog.e(r1, "startActivity error", th, new Object[0]);
                                h.imortantLogger.i(str4 + stringExtra + str3);
                                r23 = r22;
                            }
                        }
                        h.imortantLogger.i("Open msg(" + stringExtra + ")");
                        str2 = stringExtra4;
                        r23 = r24;
                    } catch (Throwable th6) {
                        th = th6;
                    }
                } catch (Throwable th7) {
                    th = th7;
                    str2 = stringExtra4;
                    r2 = context;
                }
            } catch (Throwable th8) {
                th = th8;
                str2 = stringExtra4;
                r2 = context;
            }
            TaobaoRegister.clickMessage(r23, stringExtra, str2);
            return 0;
        }
        if (AgooConstants.NOTIFICATION_TYPE_DELETE.equals(intent.getStringExtra(AgooConstants.ACTION_TYPE))) {
            String stringExtra6 = intent.getStringExtra("msgId");
            intent.getStringExtra("task_id");
            String stringExtra7 = intent.getStringExtra("extData");
            try {
                Intent intent4 = new Intent();
                intent4.setPackage(context.getPackageName());
                intent4.setAction(AgooMessageReceiver.NOTIFICATION_REMOVED_ACTION);
                intent4.putExtra(AgooMessageReceiver.MESSAGE_ID, stringExtra6);
                intent4.putExtra("title", intent.getStringExtra("title"));
                intent4.putExtra("summary", intent.getStringExtra("summary"));
                intent4.putExtra("extraMap", intent.getStringExtra("extraMap"));
                intent4.putExtra("notificationOpenType", intent.getIntExtra("notificationOpenType", 1));
                if (Build.VERSION.SDK_INT >= 12) {
                    intent4.setFlags(32);
                }
                if (clsA == null) {
                    context.sendBroadcast(intent4, context.getPackageName() + ".AGOO");
                } else {
                    intent4.setClass(context, clsA);
                    IntentDispatch.dispatchIntent(context, intent4, clsA.getName());
                }
                iLog = h.imortantLogger;
                sb = new StringBuilder();
                str = "Delete msg(";
            } catch (Throwable th9) {
                str = "Delete msg(";
                try {
                    ALog.e("MPS:CPushServiceListener", "send intent failed.", th9, new Object[0]);
                    iLog = h.imortantLogger;
                    sb = new StringBuilder();
                } catch (Throwable th10) {
                    h.imortantLogger.i(str + stringExtra6 + ")");
                    TaobaoRegister.dismissMessage(context, stringExtra6, stringExtra7);
                    throw th10;
                }
            }
            sb.append(str);
            sb.append(stringExtra6);
            sb.append(")");
            iLog.i(sb.toString());
            TaobaoRegister.dismissMessage(context, stringExtra6, stringExtra7);
            return 0;
        }
        if (AgooConstants.MESSAGE_TYPE_OPEN.equals(intent.getStringExtra(AgooConstants.ACTION_TYPE))) {
            TaobaoRegister.clickMessage(context, intent.getStringExtra("msgId"), intent.getStringExtra("extData"));
            return 0;
        }
        if (!AgooConstants.MESSAGE_TYPE_DELETE.equals(intent.getStringExtra(AgooConstants.ACTION_TYPE))) {
            return 0;
        }
        TaobaoRegister.dismissMessage(context, intent.getStringExtra("msgId"), intent.getStringExtra("extData"));
        return 0;
    }

    public int a(Intent intent, Context context) {
        return a(intent, context, 0);
    }
}
