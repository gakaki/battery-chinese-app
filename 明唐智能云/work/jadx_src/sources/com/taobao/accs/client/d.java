package com.taobao.accs.client;

import com.taobao.accs.utl.UtilityImpl;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class d implements Runnable {
    final /* synthetic */ GlobalClientInfo a;

    d(GlobalClientInfo globalClientInfo) {
        this.a = globalClientInfo;
    }

    @Override // java.lang.Runnable
    public void run() {
        GlobalClientInfo.b = UtilityImpl.j(GlobalClientInfo.a);
    }
}
