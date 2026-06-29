package com.alibaba.sdk.android.feedback.util;

import android.media.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
class b implements MediaPlayer.OnPreparedListener {
    final /* synthetic */ a a;

    b(a aVar) {
        this.a = aVar;
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public void onPrepared(MediaPlayer mediaPlayer) {
        this.a.a.start();
    }
}
