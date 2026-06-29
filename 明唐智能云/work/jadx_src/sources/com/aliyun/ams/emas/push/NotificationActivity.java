package com.aliyun.ams.emas.push;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import com.taobao.accs.utl.ALog;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class NotificationActivity extends Activity {
    public static final String TAG = "MPS:NotificationActivity";
    com.aliyun.ams.emas.push.notification.e a = new com.aliyun.ams.emas.push.notification.e();

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (intent != null) {
            String action = intent.getAction();
            ALog.d(TAG, " onCreate begin...action=" + action, new Object[0]);
            if (TextUtils.equals(action, h.a)) {
                this.a.a(intent, getApplicationContext(), 1);
            }
        }
        finish();
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent != null) {
            String action = intent.getAction();
            ALog.d(TAG, " onNewIntent begin...action=" + action, new Object[0]);
            if (TextUtils.equals(action, h.a)) {
                this.a.a(intent, getApplicationContext(), 1);
            }
        }
        finish();
    }
}
