package com.xiaomi.mipush.sdk;

import android.database.ContentObserver;
import android.os.Handler;
import com.xiaomi.push.bj;
import com.xiaomi.push.service.bn;

/* JADX INFO: loaded from: classes2.dex */
class ar extends ContentObserver {
    final /* synthetic */ ao a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ar(ao aoVar, Handler handler) {
        super(handler);
        this.a = aoVar;
    }

    @Override // android.database.ContentObserver
    public void onChange(boolean z) {
        ao aoVar = this.a;
        aoVar.f521a = Integer.valueOf(bn.a(aoVar.f517a).a());
        if (this.a.f521a.intValue() != 0) {
            this.a.f517a.getContentResolver().unregisterContentObserver(this);
            if (bj.b(this.a.f517a)) {
                this.a.m275c();
            }
        }
    }
}
