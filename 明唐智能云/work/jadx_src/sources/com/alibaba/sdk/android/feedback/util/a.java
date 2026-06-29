package com.alibaba.sdk.android.feedback.util;

import android.media.MediaPlayer;
import android.text.TextUtils;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class a {
    private MediaPlayer a;
    private String b;
    private int c = -1;

    public void a() {
        MediaPlayer mediaPlayer = this.a;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
            this.a.release();
            this.a = null;
            this.b = null;
        }
    }

    public void a(String str, MediaPlayer.OnCompletionListener onCompletionListener) {
        if (this.a == null) {
            this.a = new MediaPlayer();
        }
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (str.equals(this.b)) {
            MediaPlayer mediaPlayer = this.a;
            if (mediaPlayer != null) {
                mediaPlayer.start();
                return;
            }
            return;
        }
        this.a.reset();
        try {
            this.a.setDataSource(str);
            if (this.c != -1) {
                this.a.setAudioStreamType(this.c);
            }
            this.a.setOnCompletionListener(onCompletionListener);
            this.a.prepareAsync();
            this.a.setOnPreparedListener(new b(this));
        } catch (IOException e) {
            this.a = null;
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            this.a = null;
            e2.printStackTrace();
        } catch (IllegalStateException e3) {
            this.a = null;
            e3.printStackTrace();
        }
        this.b = str;
    }

    public boolean b() {
        MediaPlayer mediaPlayer = this.a;
        return mediaPlayer != null && mediaPlayer.isPlaying();
    }
}
