package io.dcloud.sdk.core.p098v3.p100dw;

import io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener;

/* JADX INFO: loaded from: classes2.dex */
public interface DCDrawAOLListener extends DCFeedAOLListener {
    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onClick();

    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onClosed(String str);

    void onEnd();

    void onPause();

    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onRenderFail();

    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onRenderSuccess();

    void onResume();

    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onShow();

    @Override // io.dcloud.sdk.core.p098v3.p101fd.DCFeedAOLListener
    void onShowError();

    void onStart();
}
