package com.taobao.accs.messenger;

import android.content.Intent;
import android.os.RemoteException;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class e {
    private static final String a = e.class.getName() + ".TRY_COUNT";
    private ScheduledExecutorService b = Executors.newSingleThreadScheduledExecutor();
    private a c;

    public e(a aVar) {
        this.c = aVar;
    }

    public void a(String str, Intent intent) {
        b(str, intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str, Intent intent) {
        d dVarA = this.c.a(str);
        if (dVarA == null) {
            this.c.a(str, intent);
            c(str, intent);
            return;
        }
        try {
            dVarA.a(intent);
        } catch (RemoteException unused) {
            this.c.b(str, dVarA);
            this.c.a(str, intent);
            c(str, intent);
        }
    }

    private void c(String str, Intent intent) {
        int intExtra = intent.getIntExtra(a, 0);
        if (intExtra > 10) {
            return;
        }
        intent.putExtra(a, intExtra + 1);
        this.b.schedule(new f(this, str, intent), 1000L, TimeUnit.MILLISECONDS);
    }
}
