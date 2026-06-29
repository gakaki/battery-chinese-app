package com.alibaba.sdk.android.feedback.a;

import androidx.core.app.NotificationCompat;
import com.alibaba.sdk.android.feedback.util.IUnreadCountCallback;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import java.util.HashMap;
import java.util.concurrent.Callable;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes.dex */
public class c {
    public void a(IUnreadCountCallback iUnreadCountCallback) {
        UTWrapper.commitEvent(UTWrapper.FB_CALL_UNREAD);
        f fVar = new f(this, iUnreadCountCallback, System.currentTimeMillis());
        HashMap map = new HashMap();
        map.put("appkey", b.d());
        map.put("deviceId", b.f());
        new Thread(new g(this, map, fVar)).start();
    }

    public void a(Callable callable, Callable callable2) {
        UTWrapper.commitEvent(UTWrapper.FB_CALL_GET_CONFIG);
        long jCurrentTimeMillis = System.currentTimeMillis();
        HashMap map = new HashMap();
        map.put("appkey", b.d());
        map.put(NotificationCompat.CATEGORY_STATUS, MessageService.MSG_DB_READY_REPORT);
        map.put("deviceId", b.f());
        new Thread(new e(this, map, new d(this, callable, jCurrentTimeMillis, callable2))).start();
    }
}
