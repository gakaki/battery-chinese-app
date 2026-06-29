package com.bumptech.glide.repackaged.com.google.common.collect;

import com.ali.ha.fulltrace.upload.UploadManager;
import com.bumptech.glide.repackaged.com.google.common.base.Joiner;
import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public final class Collections2 {
    static final Joiner STANDARD_JOINER = Joiner.on(", ").useForNull("null");

    static StringBuilder newStringBuilderForCollection(int i) {
        CollectPreconditions.checkNonnegative(i, UploadManager.SP.KEY_SIZE);
        return new StringBuilder((int) Math.min(((long) i) * 8, 1073741824L));
    }

    static <T> Collection<T> cast(Iterable<T> iterable) {
        return (Collection) iterable;
    }
}
