package com.taobao.accs.net;

import android.text.TextUtils;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class q implements Runnable {
    final /* synthetic */ j a;

    q(j jVar) {
        this.a = jVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        try {
            if (this.a.d == null || TextUtils.isEmpty(this.a.i())) {
                return;
            }
            this.a.t.i("mTryStartServiceRunable bindapp");
            this.a.b(this.a.d);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
