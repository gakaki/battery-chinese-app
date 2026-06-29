package kotlin;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import net.lingala.zip4j.util.InternalZipConstants;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class UByte$$ExternalSyntheticBackport0 {
    /* JADX INFO: renamed from: m */
    public static /* synthetic */ int m7534m(int i, int i2) {
        return (int) ((((long) i) & InternalZipConstants.ZIP_64_SIZE_LIMIT) % (((long) i2) & InternalZipConstants.ZIP_64_SIZE_LIMIT));
    }

    /* JADX INFO: renamed from: m */
    public static /* synthetic */ int m7535m(long j) {
        return (int) (j ^ (j >>> 32));
    }

    /* JADX INFO: renamed from: m */
    public static /* synthetic */ long m7537m(long j, long j2) {
        if (j2 < 0) {
            return (j ^ Long.MIN_VALUE) < (Long.MIN_VALUE ^ j2) ? j : j - j2;
        }
        if (j >= 0) {
            return j % j2;
        }
        long j3 = j - ((((j >>> 1) / j2) << 1) * j2);
        if ((j3 ^ Long.MIN_VALUE) < (Long.MIN_VALUE ^ j2)) {
            j2 = 0;
        }
        return j3 - j2;
    }

    /* JADX INFO: renamed from: m */
    public static /* synthetic */ boolean m7538m(AtomicReferenceFieldUpdater atomicReferenceFieldUpdater, Object obj, Object obj2, Object obj3) {
        while (!atomicReferenceFieldUpdater.compareAndSet(obj, obj2, obj3)) {
            if (atomicReferenceFieldUpdater.get(obj) != obj2) {
                return false;
            }
        }
        return true;
    }

    public static /* synthetic */ int m$1(int i, int i2) {
        return (int) ((((long) i) & InternalZipConstants.ZIP_64_SIZE_LIMIT) / (((long) i2) & InternalZipConstants.ZIP_64_SIZE_LIMIT));
    }

    public static /* synthetic */ long m$1(long j, long j2) {
        if (j2 < 0) {
            return (j ^ Long.MIN_VALUE) < (j2 ^ Long.MIN_VALUE) ? 0L : 1L;
        }
        if (j >= 0) {
            return j / j2;
        }
        long j3 = ((j >>> 1) / j2) << 1;
        return j3 + ((long) (((j - (j3 * j2)) ^ Long.MIN_VALUE) < (j2 ^ Long.MIN_VALUE) ? 0 : 1));
    }
}
