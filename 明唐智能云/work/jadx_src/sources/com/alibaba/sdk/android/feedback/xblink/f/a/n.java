package com.alibaba.sdk.android.feedback.xblink.f.a;

import com.alibaba.sdk.android.feedback.util.UTWrapper;

/* JADX INFO: loaded from: classes.dex */
class n implements Runnable {
    final /* synthetic */ l a;

    n(l lVar) {
        this.a = lVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
        UTWrapper.commitErrEvent(UTWrapper.FB_AUDIO_PLAY_FAILED, "network error");
        if (this.a.c.d != null) {
            this.a.c.d.b(mVar);
        }
    }
}
