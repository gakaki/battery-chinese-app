package com.taobao.accs.internal;

import android.app.job.JobParameters;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class c implements Runnable {
    final /* synthetic */ JobParameters a;
    final /* synthetic */ AccsJobService b;

    c(AccsJobService accsJobService, JobParameters jobParameters) {
        this.b = accsJobService;
        this.a = jobParameters;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.b.jobFinished(this.a, false);
    }
}
