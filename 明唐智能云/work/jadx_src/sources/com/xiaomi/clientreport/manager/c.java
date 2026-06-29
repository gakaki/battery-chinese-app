package com.xiaomi.clientreport.manager;

import com.xiaomi.clientreport.data.PerfClientReport;

/* JADX INFO: loaded from: classes2.dex */
class c implements Runnable {
    final /* synthetic */ PerfClientReport a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ a f487a;

    c(a aVar, PerfClientReport perfClientReport) {
        this.f487a = aVar;
        this.a = perfClientReport;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.f487a.b(this.a);
    }
}
