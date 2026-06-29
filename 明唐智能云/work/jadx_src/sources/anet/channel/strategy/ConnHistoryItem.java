package anet.channel.strategy;

import java.io.Serializable;
import kotlin.UByte;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class ConnHistoryItem implements Serializable {
    byte a = 0;
    long b = 0;
    long c = 0;

    ConnHistoryItem() {
    }

    void a(boolean z) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - (z ? this.b : this.c) > com.heytap.mcssdk.constant.a.q) {
            this.a = (byte) ((this.a << 1) | (!z ? 1 : 0));
            if (z) {
                this.b = jCurrentTimeMillis;
            } else {
                this.c = jCurrentTimeMillis;
            }
        }
    }

    int a() {
        int i = 0;
        for (int i2 = this.a & UByte.MAX_VALUE; i2 > 0; i2 >>= 1) {
            i += i2 & 1;
        }
        return i;
    }

    boolean b() {
        return (this.a & 1) == 1;
    }

    boolean c() {
        return a() >= 3 && System.currentTimeMillis() - this.c <= 300000;
    }

    boolean d() {
        long j = this.b;
        long j2 = this.c;
        if (j <= j2) {
            j = j2;
        }
        return j != 0 && System.currentTimeMillis() - j > 86400000;
    }
}
