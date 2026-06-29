package com.taobao.accs.internal;

import com.taobao.accs.ConnectionListener;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class b implements ConnectionListener {
    final /* synthetic */ a a;

    @Override // com.taobao.accs.ConnectionListener
    public void onDisconnect(int i, String str) {
    }

    b(a aVar) {
        this.a = aVar;
    }

    @Override // com.taobao.accs.ConnectionListener
    public void onConnect() {
        if (this.a.c.a.j().e(this.a.b.getPackageName()) && this.a.c.c) {
            this.a.c.a(this.a.b, this.a.c.a.b, this.a.c.a.a);
        }
    }
}
