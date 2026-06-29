package com.xiaomi.mipush.sdk;

import android.content.Context;
import com.xiaomi.push.al;
import com.xiaomi.push.hj;
import com.xiaomi.push.hw;
import com.xiaomi.push.ii;
import com.xiaomi.push.service.bd;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
final class p extends al.a {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ ii f545a;

    p(ii iiVar, Context context) {
        this.f545a = iiVar;
        this.a = context;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return AgooConstants.REPORT_ENCRYPT_FAIL;
    }

    @Override // java.lang.Runnable
    public void run() {
        ii iiVar = this.f545a;
        if (iiVar != null) {
            iiVar.a(bd.a());
            ao.a(this.a.getApplicationContext()).a(this.f545a, hj.Notification, true, (hw) null, true);
        }
    }
}
