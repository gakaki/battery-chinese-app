package com.xiaomi.mipush.sdk;

import com.xiaomi.push.ho;
import com.xiaomi.push.service.ba;

/* JADX INFO: loaded from: classes2.dex */
class g extends ba.a {
    final /* synthetic */ f a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    g(f fVar, int i, String str) {
        super(i, str);
        this.a = fVar;
    }

    @Override // com.xiaomi.push.service.ba.a
    protected void onCallback() {
        boolean zA = ba.a(this.a.f539a).a(ho.AggregatePushSwitch.a(), true);
        if (this.a.f542a != zA) {
            this.a.f542a = zA;
            i.b(this.a.f539a);
        }
    }
}
