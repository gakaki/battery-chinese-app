package com.taobao.accs.net;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class z implements Runnable {
    final /* synthetic */ String a;
    final /* synthetic */ w b;

    z(w wVar, String str) {
        this.b = wVar;
        this.a = str;
    }

    @Override // java.lang.Runnable
    public void run() {
        String str = this.a;
        if (str != null && str.equals(this.b.N) && this.b.s == 2) {
            this.b.J = false;
            this.b.L = true;
            this.b.q();
            this.b.H.setCloseReason("conn timeout");
        }
    }
}
