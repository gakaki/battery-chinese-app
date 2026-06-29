package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.media.MediaPlayer;
import androidx.core.app.NotificationCompat;
import org.android.agoo.message.MessageService;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class o implements MediaPlayer.OnCompletionListener {
    final /* synthetic */ k a;

    o(k kVar) {
        this.a = kVar;
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public void onCompletion(MediaPlayer mediaPlayer) {
        if (this.a.b != null) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("event", "onAudioComplete");
                jSONObject.put(NotificationCompat.CATEGORY_STATUS, MessageService.MSG_DB_READY_REPORT);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", "MediaPlayer.OnCompletion");
            k kVar = this.a;
            kVar.a(kVar.d.a(), jSONObject.toString());
        }
    }
}
