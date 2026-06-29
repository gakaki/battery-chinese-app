package com.facebook.drawee.backends.pipeline.info;

import javax.annotation.Nullable;

/* JADX INFO: loaded from: classes2.dex */
public interface ImageOriginListener {
    void onImageLoaded(String controllerId, int imageOrigin, boolean successful, @Nullable String ultimateProducerName);
}
