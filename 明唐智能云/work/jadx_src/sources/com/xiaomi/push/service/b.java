package com.xiaomi.push.service;

import com.xiaomi.push.al;
import com.xiaomi.push.hj;
import com.xiaomi.push.ii;
import com.xiaomi.push.it;
import java.lang.ref.WeakReference;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class b extends al.a {
    private ii a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private WeakReference<XMPushService> f1379a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f1380a;

    public b(ii iiVar, WeakReference<XMPushService> weakReference, boolean z) {
        this.f1380a = false;
        this.a = iiVar;
        this.f1379a = weakReference;
        this.f1380a = z;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return AgooConstants.REPORT_ENCRYPT_FAIL;
    }

    @Override // java.lang.Runnable
    public void run() {
        XMPushService xMPushService;
        WeakReference<XMPushService> weakReference = this.f1379a;
        if (weakReference == null || this.a == null || (xMPushService = weakReference.get()) == null) {
            return;
        }
        this.a.a(bd.a());
        this.a.a(false);
        com.xiaomi.channel.commonutils.logger.b.c("MoleInfo aw_ping : send aw_Ping msg " + this.a.m686a());
        try {
            String strC = this.a.c();
            xMPushService.a(strC, it.a(ah.a(strC, this.a.b(), this.a, hj.Notification)), this.f1380a);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.d("MoleInfo aw_ping : send help app ping error" + e.toString());
        }
    }
}
