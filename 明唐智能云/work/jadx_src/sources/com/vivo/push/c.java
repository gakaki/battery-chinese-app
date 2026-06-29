package com.vivo.push;

import android.os.Handler;
import android.os.Message;

/* JADX INFO: compiled from: IPCManager.java */
/* JADX INFO: loaded from: classes2.dex */
final class c implements Handler.Callback {
    final /* synthetic */ b a;

    c(b bVar) {
        this.a = bVar;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message == null) {
            com.vivo.push.util.p.a("AidlManager", "handleMessage error : msg is null");
            return false;
        }
        int i = message.what;
        if (i == 1) {
            com.vivo.push.util.p.a("AidlManager", "In connect, bind core service time out");
            if (this.a.f.get() == 2) {
                this.a.a(1);
            }
        } else if (i == 2) {
            if (this.a.f.get() == 4) {
                this.a.f();
            }
            this.a.a(1);
        } else {
            com.vivo.push.util.p.b("AidlManager", "unknow msg what [" + message.what + "]");
        }
        return true;
    }
}
