package anet.channel.bytes;

import android.support.v4.media.session.PlaybackStateCompat;
import java.util.Arrays;
import java.util.Random;
import java.util.TreeSet;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static final int MAX_POOL_SIZE = 524288;
    public static final String TAG = "awcn.ByteArrayPool";
    private final TreeSet<ByteArray> a = new TreeSet<>();
    private final ByteArray b = ByteArray.create(0);
    private final Random c = new Random();
    private long d = 0;

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX INFO: renamed from: anet.channel.bytes.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Taobao */
    public static class C0004a {
        public static a a = new a();

        C0004a() {
        }
    }

    public synchronized void a(ByteArray byteArray) {
        ByteArray byteArrayPollLast;
        if (byteArray != null) {
            if (byteArray.bufferLength < 524288) {
                this.d += (long) byteArray.bufferLength;
                this.a.add(byteArray);
                while (this.d > PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE_ENABLED) {
                    if (this.c.nextBoolean()) {
                        byteArrayPollLast = this.a.pollFirst();
                    } else {
                        byteArrayPollLast = this.a.pollLast();
                    }
                    this.d -= (long) byteArrayPollLast.bufferLength;
                }
            }
        }
    }

    public synchronized ByteArray a(int i) {
        if (i >= 524288) {
            return ByteArray.create(i);
        }
        this.b.bufferLength = i;
        ByteArray byteArrayCeiling = this.a.ceiling(this.b);
        if (byteArrayCeiling == null) {
            byteArrayCeiling = ByteArray.create(i);
        } else {
            Arrays.fill(byteArrayCeiling.buffer, (byte) 0);
            byteArrayCeiling.dataLength = 0;
            this.a.remove(byteArrayCeiling);
            this.d -= (long) byteArrayCeiling.bufferLength;
        }
        return byteArrayCeiling;
    }

    public ByteArray a(byte[] bArr, int i) {
        ByteArray byteArrayA = a(i);
        System.arraycopy(bArr, 0, byteArrayA.buffer, 0, i);
        byteArrayA.dataLength = i;
        return byteArrayA;
    }
}
