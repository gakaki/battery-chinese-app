package com.taobao.accs.messenger;

import android.app.Service;
import android.os.Messenger;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public abstract class MessengerService extends Service {
    public static final String INTENT = "intent";
    private ExecutorService a = Executors.newSingleThreadExecutor();
    private Messenger b = new Messenger(new b(this));

    static /* synthetic */ void a() {
    }
}
