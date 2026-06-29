package com.taobao.accs.net;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class y implements Runnable {
    final /* synthetic */ w a;

    y(w wVar) {
        this.a = wVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.q();
        if (this.a.H != null) {
            this.a.H.setCloseReason("shut down");
        }
        synchronized (this.a.t) {
            try {
                this.a.t.notifyAll();
            } catch (Exception unused) {
            }
        }
    }
}
