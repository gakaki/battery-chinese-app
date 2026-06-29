package com.facebook.imagepipeline.transcoder;

/* JADX INFO: loaded from: classes2.dex */
public class ImageTranscodeResult {
    private final int mTranscodeStatus;

    public int getTranscodeStatus() {
        return this.mTranscodeStatus;
    }

    public ImageTranscodeResult(int transcodeStatus) {
        this.mTranscodeStatus = transcodeStatus;
    }

    public String toString() {
        return String.format(null, "Status: %d", Integer.valueOf(this.mTranscodeStatus));
    }
}
