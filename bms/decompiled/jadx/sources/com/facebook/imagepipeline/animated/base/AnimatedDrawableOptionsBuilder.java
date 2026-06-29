package com.facebook.imagepipeline.animated.base;

/* JADX INFO: loaded from: classes2.dex */
public class AnimatedDrawableOptionsBuilder {
    private boolean mEnableDebugging;
    private boolean mForceKeepAllFramesInMemory;
    private boolean mAllowPrefetching = true;
    private int mMaximumBytes = -1;

    public boolean getAllowPrefetching() {
        return this.mAllowPrefetching;
    }

    public boolean getEnableDebugging() {
        return this.mEnableDebugging;
    }

    public boolean getForceKeepAllFramesInMemory() {
        return this.mForceKeepAllFramesInMemory;
    }

    public int getMaximumBytes() {
        return this.mMaximumBytes;
    }

    public AnimatedDrawableOptionsBuilder setAllowPrefetching(boolean allowPrefetching) {
        this.mAllowPrefetching = allowPrefetching;
        return this;
    }

    public AnimatedDrawableOptionsBuilder setEnableDebugging(boolean enableDebugging) {
        this.mEnableDebugging = enableDebugging;
        return this;
    }

    public AnimatedDrawableOptionsBuilder setForceKeepAllFramesInMemory(boolean forceKeepAllFramesInMemory) {
        this.mForceKeepAllFramesInMemory = forceKeepAllFramesInMemory;
        return this;
    }

    public AnimatedDrawableOptionsBuilder setMaximumBytes(int maximumBytes) {
        this.mMaximumBytes = maximumBytes;
        return this;
    }

    public AnimatedDrawableOptions build() {
        return new AnimatedDrawableOptions(this);
    }
}
