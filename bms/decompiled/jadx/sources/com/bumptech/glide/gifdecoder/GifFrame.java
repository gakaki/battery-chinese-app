package com.bumptech.glide.gifdecoder;

/* JADX INFO: loaded from: classes.dex */
class GifFrame {
    static final int DISPOSAL_BACKGROUND = 2;
    static final int DISPOSAL_NONE = 1;
    static final int DISPOSAL_PREVIOUS = 3;
    static final int DISPOSAL_UNSPECIFIED = 0;
    int bufferFrameStart;
    int delay;
    int dispose;

    /* JADX INFO: renamed from: ih */
    int f4431ih;
    boolean interlace;

    /* JADX INFO: renamed from: iw */
    int f4432iw;

    /* JADX INFO: renamed from: ix */
    int f4433ix;

    /* JADX INFO: renamed from: iy */
    int f4434iy;
    int[] lct;
    int transIndex;
    boolean transparency;

    GifFrame() {
    }
}
