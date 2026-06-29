package io.dcloud.sdk.core.p098v3.p099cp;

import io.dcloud.sdk.core.p098v3.p099cp.DCContentPage;

/* JADX INFO: loaded from: classes2.dex */
public interface DCContentPageVideoListener {
    void onComplete(DCContentPage.ContentPageItem contentPageItem);

    void onError(DCContentPage.ContentPageItem contentPageItem);

    void onPause(DCContentPage.ContentPageItem contentPageItem);

    void onResume(DCContentPage.ContentPageItem contentPageItem);

    void onStart(DCContentPage.ContentPageItem contentPageItem);
}
