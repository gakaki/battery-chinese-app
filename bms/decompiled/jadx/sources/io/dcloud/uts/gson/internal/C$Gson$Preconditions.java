package io.dcloud.uts.gson.internal;

/* JADX INFO: renamed from: io.dcloud.uts.gson.internal.$Gson$Preconditions, reason: invalid class name */
/* JADX INFO: loaded from: classes2.dex */
public final class C$Gson$Preconditions {
    private C$Gson$Preconditions() {
        throw new UnsupportedOperationException();
    }

    public static <T> T checkNotNull(T obj) {
        obj.getClass();
        return obj;
    }

    public static void checkArgument(boolean condition) {
        if (!condition) {
            throw new IllegalArgumentException();
        }
    }
}
