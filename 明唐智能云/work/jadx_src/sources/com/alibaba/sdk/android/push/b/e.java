package com.alibaba.sdk.android.push.b;

import com.alibaba.sdk.android.push.PushControlService;

/* JADX INFO: loaded from: classes.dex */
public class e implements PushControlService {

    private static class a {
        private static final e a = new e();
    }

    private e() {
    }

    public static e a() {
        return a.a;
    }

    @Override // com.alibaba.sdk.android.push.PushControlService
    public void disconnect() {
        com.alibaba.sdk.android.push.g.a.a().f();
    }

    @Override // com.alibaba.sdk.android.push.PushControlService
    public boolean isConnected() {
        return com.alibaba.sdk.android.push.g.a.a().c();
    }

    @Override // com.alibaba.sdk.android.push.PushControlService
    public void reconnect() {
        com.alibaba.sdk.android.push.g.a.a().d();
    }

    @Override // com.alibaba.sdk.android.push.PushControlService
    public void reset() {
        com.alibaba.sdk.android.push.g.a.a().e();
    }

    @Override // com.alibaba.sdk.android.push.PushControlService
    public void setConnectionChangeListener(PushControlService.ConnectionChangeListener connectionChangeListener) {
        com.alibaba.sdk.android.push.g.a.a().a(connectionChangeListener);
    }
}
