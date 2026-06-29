package com.xiaomi.push;

import com.xiaomi.push.al;

/* JADX INFO: loaded from: classes2.dex */
class by extends al.a {
    final /* synthetic */ bx a;

    by(bx bxVar) {
        this.a = bxVar;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return "10052";
    }

    @Override // java.lang.Runnable
    public void run() {
        com.xiaomi.channel.commonutils.logger.b.c("exec== mUploadJob");
        if (this.a.f613a != null) {
            this.a.f613a.a(this.a.f610a);
            this.a.b("upload_time");
        }
    }
}
