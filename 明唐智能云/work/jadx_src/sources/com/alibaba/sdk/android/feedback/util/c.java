package com.alibaba.sdk.android.feedback.util;

import android.media.MediaRecorder;
import android.os.Handler;
import android.os.HandlerThread;
import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private File a;
    private MediaRecorder b;
    private Handler e;
    private final IWxCallback f;
    private final long g;
    private final long h;
    private boolean c = false;
    private long d = 0;
    private Runnable i = new e(this);

    public c(IWxCallback iWxCallback, long j, long j2) {
        this.f = iWxCallback;
        this.g = j * 1000;
        this.h = j2 * 1000;
    }

    public static File a(String str) {
        File file = new File(str);
        if (!file.exists()) {
            file.mkdirs();
        }
        try {
            return File.createTempFile("record_" + System.currentTimeMillis(), "", file);
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        f();
        IWxCallback iWxCallback = this.f;
        if (iWxCallback != null) {
            iWxCallback.onError(0, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        String str;
        com.alibaba.sdk.android.feedback.xblink.i.g.a("ChattingRecorder", "stopRecord");
        this.e.removeCallbacks(this.i);
        if (!this.c) {
            com.alibaba.sdk.android.feedback.xblink.i.g.a("ChattingRecorder", "not start");
            return;
        }
        MediaRecorder mediaRecorder = this.b;
        if (mediaRecorder != null) {
            try {
                mediaRecorder.stop();
            } catch (RuntimeException e) {
                e.printStackTrace();
            }
            this.b.release();
            this.b = null;
        }
        this.c = false;
        long jCurrentTimeMillis = System.currentTimeMillis() - this.d;
        if (jCurrentTimeMillis < this.h) {
            str = "RecordTimeShort";
        } else {
            if (this.a != null) {
                if (this.f != null) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.a("ChattingRecorder", "stopRecord callback");
                    this.f.onSuccess(this.a.getAbsolutePath(), Integer.valueOf((int) (jCurrentTimeMillis / 1000)));
                    str = "onSuccess";
                    com.alibaba.sdk.android.feedback.xblink.i.g.a("ChattingRecorder", str);
                }
                d();
            }
            str = "createAudioFile fail";
        }
        b(str);
        com.alibaba.sdk.android.feedback.xblink.i.g.a("ChattingRecorder", str);
        d();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        File file = this.a;
        if (file != null) {
            try {
                if (file.delete()) {
                    return;
                }
                com.alibaba.sdk.android.feedback.xblink.i.g.b("ChattingRecorder", "Delete audioFile fail");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        f();
        IWxCallback iWxCallback = this.f;
        if (iWxCallback != null) {
            iWxCallback.onError(0, "recordExceptionCaught");
        }
    }

    public void a() {
        if (this.e == null) {
            HandlerThread handlerThread = new HandlerThread("ChattingRecorder");
            handlerThread.start();
            this.e = new Handler(handlerThread.getLooper());
        }
        this.e.post(new d(this));
        this.e.postDelayed(this.i, this.g);
    }

    public void b() {
        Handler handler = this.e;
        if (handler != null) {
            handler.post(new f(this));
        }
    }

    public void c() {
        if (this.c) {
            this.e.post(new g(this));
        }
    }

    public void d() {
        Handler handler = this.e;
        if (handler != null) {
            handler.post(new h(this));
        }
    }
}
