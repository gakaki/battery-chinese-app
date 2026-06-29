package com.alibaba.sdk.android.feedback.util.a;

import com.alibaba.sdk.android.feedback.util.IWxCallback;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements Runnable {
    protected IWxCallback a;
    protected String b;

    protected a(IWxCallback iWxCallback, String str) {
        this.a = iWxCallback;
        this.b = str;
    }

    protected abstract byte[] a();

    @Override // java.lang.Runnable
    public void run() {
        IWxCallback iWxCallback = this.a;
        if (iWxCallback != null) {
            iWxCallback.onProgress(0);
        }
        a();
    }
}
