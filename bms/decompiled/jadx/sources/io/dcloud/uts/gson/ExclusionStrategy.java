package io.dcloud.uts.gson;

/* JADX INFO: loaded from: classes2.dex */
public interface ExclusionStrategy {
    boolean shouldSkipClass(Class<?> clazz);

    boolean shouldSkipField(FieldAttributes f);
}
