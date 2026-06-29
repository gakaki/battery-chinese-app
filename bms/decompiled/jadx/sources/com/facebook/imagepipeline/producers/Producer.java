package com.facebook.imagepipeline.producers;

/* JADX INFO: loaded from: classes2.dex */
public interface Producer<T> {
    void produceResults(Consumer<T> consumer, ProducerContext context);
}
