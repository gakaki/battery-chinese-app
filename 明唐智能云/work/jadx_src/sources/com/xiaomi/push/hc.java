package com.xiaomi.push;

import android.content.Context;
import com.xiaomi.push.ao;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
final class hc extends ao.b {
    final /* synthetic */ Context a;

    hc(Context context) {
        this.a = context;
    }

    @Override // com.xiaomi.push.ao.b
    public void b() {
        ArrayList arrayList;
        synchronized (hb.f916a) {
            arrayList = new ArrayList(hb.f918a);
            hb.f918a.clear();
        }
        hb.b(this.a, arrayList);
    }
}
