package com.facebook.imagepipeline.decoder;

import com.facebook.imagepipeline.image.EncodedImage;

/* JADX INFO: loaded from: classes2.dex */
public class DecodeException extends RuntimeException {
    private final EncodedImage mEncodedImage;

    public EncodedImage getEncodedImage() {
        return this.mEncodedImage;
    }

    public DecodeException(String message, EncodedImage encodedImage) {
        super(message);
        this.mEncodedImage = encodedImage;
    }

    public DecodeException(String message, Throwable t, EncodedImage encodedImage) {
        super(message, t);
        this.mEncodedImage = encodedImage;
    }
}
