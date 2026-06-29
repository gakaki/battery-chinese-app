package com.xiaomi.push;

import java.nio.ByteBuffer;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public final class fr extends fl {
    public fr() {
        a("PING", (String) null);
        a(MessageService.MSG_DB_READY_REPORT);
        a(0);
    }

    @Override // com.xiaomi.push.fl
    /* JADX INFO: renamed from: a */
    ByteBuffer mo538a(ByteBuffer byteBuffer) {
        return a().length == 0 ? byteBuffer : super.mo538a(byteBuffer);
    }

    @Override // com.xiaomi.push.fl
    public int c() {
        if (a().length == 0) {
            return 0;
        }
        return super.c();
    }
}
