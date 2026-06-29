package com.facebook.fresco.animation.bitmap.cache;

import android.graphics.Bitmap;
import com.facebook.common.references.CloseableReference;
import com.facebook.fresco.animation.bitmap.BitmapFrameCache;
import com.facebook.imageutils.BitmapUtil;
import javax.annotation.Nullable;

/* JADX INFO: loaded from: classes2.dex */
public class KeepLastFrameCache implements BitmapFrameCache {
    private static final int FRAME_NUMBER_UNSET = -1;

    @Nullable
    private BitmapFrameCache.FrameCacheListener mFrameCacheListener;

    @Nullable
    private CloseableReference<Bitmap> mLastBitmapReference;
    private int mLastFrameNumber = -1;

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    public void onFramePrepared(int frameNumber, CloseableReference<Bitmap> bitmapReference, int frameType) {
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    public void setFrameCacheListener(BitmapFrameCache.FrameCacheListener frameCacheListener) {
        this.mFrameCacheListener = frameCacheListener;
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    @Nullable
    public synchronized CloseableReference<Bitmap> getCachedFrame(int frameNumber) {
        if (this.mLastFrameNumber != frameNumber) {
            return null;
        }
        return CloseableReference.cloneOrNull(this.mLastBitmapReference);
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    @Nullable
    public synchronized CloseableReference<Bitmap> getFallbackFrame(int frameNumber) {
        return CloseableReference.cloneOrNull(this.mLastBitmapReference);
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    @Nullable
    public synchronized CloseableReference<Bitmap> getBitmapToReuseForFrame(int frameNumber, int width, int height) {
        try {
        } finally {
            closeAndResetLastBitmapReference();
        }
        return CloseableReference.cloneOrNull(this.mLastBitmapReference);
    }

    /* JADX WARN: Removed duplicated region for block: B:8:0x000f  */
    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized boolean contains(int frameNumber) {
        boolean z;
        if (frameNumber == this.mLastFrameNumber) {
            z = CloseableReference.isValid(this.mLastBitmapReference);
        }
        return z;
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    public synchronized int getSizeInBytes() {
        CloseableReference<Bitmap> closeableReference;
        closeableReference = this.mLastBitmapReference;
        return closeableReference == null ? 0 : BitmapUtil.getSizeInBytes(closeableReference.get());
    }

    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    public synchronized void clear() {
        closeAndResetLastBitmapReference();
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0036 A[Catch: all -> 0x003d, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x0007, B:10:0x001b, B:12:0x0024, B:14:0x0029, B:15:0x002c, B:17:0x0036, B:18:0x0039), top: B:24:0x0003 }] */
    @Override // com.facebook.fresco.animation.bitmap.BitmapFrameCache
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized void onFrameRendered(int frameNumber, CloseableReference<Bitmap> bitmapReference, int frameType) {
        BitmapFrameCache.FrameCacheListener frameCacheListener;
        BitmapFrameCache.FrameCacheListener frameCacheListener2;
        int i;
        if (bitmapReference != null) {
            if (this.mLastBitmapReference != null && bitmapReference.get().equals(this.mLastBitmapReference.get())) {
                return;
            }
            CloseableReference.closeSafely(this.mLastBitmapReference);
            frameCacheListener = this.mFrameCacheListener;
            if (frameCacheListener != null && (i = this.mLastFrameNumber) != -1) {
                frameCacheListener.onFrameEvicted(this, i);
            }
            this.mLastBitmapReference = CloseableReference.cloneOrNull(bitmapReference);
            frameCacheListener2 = this.mFrameCacheListener;
            if (frameCacheListener2 != null) {
                frameCacheListener2.onFrameCached(this, frameNumber);
            }
            this.mLastFrameNumber = frameNumber;
            return;
        }
        CloseableReference.closeSafely(this.mLastBitmapReference);
        frameCacheListener = this.mFrameCacheListener;
        if (frameCacheListener != null) {
            frameCacheListener.onFrameEvicted(this, i);
        }
        this.mLastBitmapReference = CloseableReference.cloneOrNull(bitmapReference);
        frameCacheListener2 = this.mFrameCacheListener;
        if (frameCacheListener2 != null) {
        }
        this.mLastFrameNumber = frameNumber;
        return;
    }

    private synchronized void closeAndResetLastBitmapReference() {
        int i;
        BitmapFrameCache.FrameCacheListener frameCacheListener = this.mFrameCacheListener;
        if (frameCacheListener != null && (i = this.mLastFrameNumber) != -1) {
            frameCacheListener.onFrameEvicted(this, i);
        }
        CloseableReference.closeSafely(this.mLastBitmapReference);
        this.mLastBitmapReference = null;
        this.mLastFrameNumber = -1;
    }
}
