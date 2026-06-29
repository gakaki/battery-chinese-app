package com.xiaomi.push;

import android.content.Context;
import com.xiaomi.clientreport.processor.IEventProcessor;
import com.xiaomi.clientreport.processor.IPerfProcessor;

/* JADX INFO: loaded from: classes2.dex */
public class bs implements Runnable {
    private Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.xiaomi.clientreport.processor.c f608a;

    public void a(Context context) {
        this.a = context;
    }

    public void a(com.xiaomi.clientreport.processor.c cVar) {
        this.f608a = cVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        bw bwVarA;
        String str;
        long jCurrentTimeMillis;
        try {
            if (this.f608a != null) {
                this.f608a.a();
            }
            com.xiaomi.channel.commonutils.logger.b.c("begin read and send perf / event");
            if (this.f608a instanceof IEventProcessor) {
                bwVarA = bw.a(this.a);
                str = "event_last_upload_time";
                jCurrentTimeMillis = System.currentTimeMillis();
            } else {
                if (!(this.f608a instanceof IPerfProcessor)) {
                    return;
                }
                bwVarA = bw.a(this.a);
                str = "perf_last_upload_time";
                jCurrentTimeMillis = System.currentTimeMillis();
            }
            bwVarA.m359a("sp_client_report_status", str, jCurrentTimeMillis);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.a(e);
        }
    }
}
