package com.aliyun.ams.emas.push;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.aliyun.ams.emas.push.notification.CPushMessage;
import com.taobao.accs.utl.ALog;
import com.xiaomi.mipush.sdk.Constants;
import java.util.Calendar;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class f {
    private Context a;
    private int b;
    private int c;
    private int d;
    private int e;
    private boolean f = false;

    public f(Context context) {
        this.a = context;
    }

    public void a(boolean z) {
        this.f = z;
    }

    public void a(int i, int i2, int i3, int i4, CommonCallback commonCallback) {
        ALog.d("MPS:CloudPushService", "setDoNotDisturb " + i + ":" + i2 + Constants.ACCEPT_TIME_SEPARATOR_SERVER + i3 + ":" + i4, new Object[0]);
        if (i < 0 || i > 23 || i3 < 0 || i3 > 23 || i2 < 0 || i2 > 59 || i4 < 0 || i4 > 59) {
            if (commonCallback != null) {
                commonCallback.onFailed(com.taobao.agoo.a.INVALID_ARG.getCode(), com.taobao.agoo.a.INVALID_ARG.getMsg());
                return;
            }
            return;
        }
        this.f = true;
        this.b = i;
        this.c = i2;
        this.d = i3;
        this.e = i4;
        if (commonCallback != null) {
            commonCallback.onSuccess("");
        }
    }

    public boolean a() {
        if (!this.f) {
            return false;
        }
        Calendar calendar = Calendar.getInstance();
        int i = (this.b * 60) + this.c;
        int i2 = (this.d * 60) + this.e;
        int i3 = (calendar.get(11) * 60) + calendar.get(12);
        return i <= i2 ? i3 >= i && i3 <= i2 : i3 >= i || i3 <= i2;
    }

    public void a(CPushMessage cPushMessage) {
        if (cPushMessage == null || TextUtils.isEmpty(cPushMessage.getMessageId())) {
            ALog.e("MPS:CloudPushService", "message is null", new Object[0]);
            return;
        }
        if (this.a == null) {
            ALog.e("MPS:CloudPushService", "context is null", new Object[0]);
            return;
        }
        try {
            Intent intent = new Intent();
            intent.setAction(h.a);
            intent.setClassName(this.a.getPackageName(), MsgService.class.getName());
            intent.putExtra(AgooConstants.ACTION_TYPE, AgooConstants.MESSAGE_TYPE_OPEN);
            intent.putExtra("msgId", cPushMessage.getMessageId());
            intent.putExtra("extData", cPushMessage.getTraceInfo());
            this.a.startService(intent);
        } catch (Throwable th) {
            ALog.e("MPS:CloudPushService", "Click message event upload failed.", th, new Object[0]);
        }
    }

    public void b(CPushMessage cPushMessage) {
        if (cPushMessage == null || TextUtils.isEmpty(cPushMessage.getMessageId())) {
            ALog.e("MPS:CloudPushService", "message is null", new Object[0]);
            return;
        }
        if (this.a == null) {
            ALog.e("MPS:CloudPushService", "context is null", new Object[0]);
            return;
        }
        try {
            Intent intent = new Intent();
            intent.setAction(h.a);
            intent.setClassName(this.a.getPackageName(), MsgService.class.getName());
            intent.putExtra(AgooConstants.ACTION_TYPE, AgooConstants.MESSAGE_TYPE_DELETE);
            intent.putExtra("msgId", cPushMessage.getMessageId());
            intent.putExtra("extData", cPushMessage.getTraceInfo());
            this.a.startService(intent);
        } catch (Throwable th) {
            ALog.e("MPS:CloudPushService", "Dismiss message event upload failed.", th, new Object[0]);
        }
    }
}
