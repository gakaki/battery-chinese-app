package com.xiaomi.push;

import com.xiaomi.push.ao;

/* JADX INFO: loaded from: classes2.dex */
final class ha extends ao.b {
    final /* synthetic */ Runnable a;

    ha(Runnable runnable) {
        this.a = runnable;
    }

    @Override // com.xiaomi.push.ao.b
    public void b() {
        this.a.run();
    }
}
