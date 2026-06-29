package com.xiaomi.push;

import android.content.ContentValues;
import android.content.Context;
import androidx.core.app.NotificationCompat;
import com.aliyun.ams.emas.push.AgooMessageReceiver;
import com.taobao.accs.common.Constants;
import com.xiaomi.push.cj;

/* JADX INFO: loaded from: classes2.dex */
public class cg extends cj.e {
    private String a;

    public cg(String str, ContentValues contentValues, String str2) {
        super(str, contentValues);
        this.a = "MessageInsertJob";
        this.a = str2;
    }

    public static cg a(Context context, String str, hn hnVar) {
        byte[] bArrA = it.a(hnVar);
        if (bArrA == null || bArrA.length <= 0) {
            return null;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put(NotificationCompat.CATEGORY_STATUS, (Integer) 0);
        contentValues.put(AgooMessageReceiver.MESSAGE_ID, "");
        contentValues.put("messageItemId", hnVar.d());
        contentValues.put("messageItem", bArrA);
        contentValues.put(com.aliyun.ams.emas.push.notification.f.APP_ID, bx.a(context).b());
        contentValues.put(Constants.KEY_PACKAGE_NAME, bx.a(context).m363a());
        contentValues.put("createTimeStamp", Long.valueOf(System.currentTimeMillis()));
        contentValues.put("uploadTimestamp", (Integer) 0);
        return new cg(str, contentValues, "a job build to insert message to db");
    }
}
