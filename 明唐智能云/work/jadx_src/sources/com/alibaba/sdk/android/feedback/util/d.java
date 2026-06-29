package com.alibaba.sdk.android.feedback.util;

import android.media.MediaRecorder;
import com.huawei.hms.support.api.entity.core.JosStatusCodes;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
class d implements Runnable {
    final /* synthetic */ c a;

    d(c cVar) {
        this.a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.a.a = c.a(j.b);
        if (this.a.a == null) {
            this.a.b("createAudioFile fail");
            return;
        }
        if (this.a.c) {
            return;
        }
        try {
            if (this.a.b == null) {
                this.a.b = new MediaRecorder();
            }
            this.a.b.setAudioSource(1);
            this.a.b.setOutputFormat(3);
            this.a.b.setAudioEncoder(1);
            this.a.b.setAudioSamplingRate(JosStatusCodes.RTN_CODE_COMMON_ERROR);
            this.a.b.setAudioEncodingBitRate(67000);
            this.a.b.setOutputFile(this.a.a.getAbsolutePath());
            this.a.b.prepare();
            try {
                try {
                    if (this.a.b != null) {
                        this.a.d = System.currentTimeMillis();
                        this.a.b.start();
                    }
                    this.a.c = true;
                } catch (RuntimeException unused) {
                    if (this.a.b != null) {
                        this.a.b.reset();
                        this.a.b.release();
                    }
                    this.a.b = null;
                    this.a.g();
                }
            } catch (RuntimeException unused2) {
                this.a.b = null;
                this.a.g();
            }
        } catch (IOException e) {
            if (this.a.b != null) {
                this.a.b.reset();
                this.a.b.release();
                this.a.b = null;
            }
            e.printStackTrace();
            this.a.g();
        } catch (IllegalStateException e2) {
            if (this.a.b != null) {
                this.a.b.reset();
                this.a.b.release();
                this.a.b = null;
            }
            e2.printStackTrace();
            this.a.g();
        } catch (RuntimeException e3) {
            try {
                if (this.a.b != null) {
                    this.a.b.reset();
                    this.a.b.release();
                }
            } catch (RuntimeException unused3) {
            }
            this.a.b = null;
            e3.printStackTrace();
            this.a.g();
        }
    }
}
