package io.dcloud.feature.audio.mp3;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleLame {
    public static native void close();

    public static native int encode(short[] buffer_l, short[] buffer_r, int samples, byte[] mp3buf);

    public static native int flush(byte[] mp3buf);

    public static native void init(int inSampleRate, int outChannel, int outSampleRate, int outBitrate, int quality);

    static {
        System.loadLibrary("lamemp3");
    }
}
