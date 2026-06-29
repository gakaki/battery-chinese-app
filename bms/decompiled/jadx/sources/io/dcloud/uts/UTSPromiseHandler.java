package io.dcloud.uts;

import kotlin.Function;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UTSPromise.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\f\b\u0016\u0018\u00002\u00020\u0001B;\b\u0016\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0002\b\u0003\u0018\u00010\u0003j\u0004\u0018\u0001`\u0004\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0002\b\u0003\u0018\u00010\u0003j\u0004\u0018\u0001`\u0004\u0012\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u0007¢\u0006\u0002\u0010\bR&\u0010\u0002\u001a\u000e\u0012\u0002\b\u0003\u0018\u00010\u0003j\u0004\u0018\u0001`\u0004X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR&\u0010\u0005\u001a\u000e\u0012\u0002\b\u0003\u0018\u00010\u0003j\u0004\u0018\u0001`\u0004X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\n\"\u0004\b\u000e\u0010\fR\u001e\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u0007X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012¨\u0006\u0013"}, m7526d2 = {"Lio/dcloud/uts/UTSPromiseHandler;", "", "onFulfilled", "Lkotlin/Function;", "Lio/dcloud/uts/AnyFunction;", "onRejected", "promise", "Lio/dcloud/uts/UTSPromise;", "(Lkotlin/Function;Lkotlin/Function;Lio/dcloud/uts/UTSPromise;)V", "getOnFulfilled", "()Lkotlin/Function;", "setOnFulfilled", "(Lkotlin/Function;)V", "getOnRejected", "setOnRejected", "getPromise", "()Lio/dcloud/uts/UTSPromise;", "setPromise", "(Lio/dcloud/uts/UTSPromise;)V", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public class UTSPromiseHandler {
    private Function<?> onFulfilled;
    private Function<?> onRejected;
    private UTSPromise<?> promise;

    public Function<?> getOnFulfilled() {
        return this.onFulfilled;
    }

    public Function<?> getOnRejected() {
        return this.onRejected;
    }

    public UTSPromise<?> getPromise() {
        return this.promise;
    }

    public void setOnFulfilled(Function<?> function) {
        this.onFulfilled = function;
    }

    public void setOnRejected(Function<?> function) {
        this.onRejected = function;
    }

    public void setPromise(UTSPromise<?> uTSPromise) {
        Intrinsics.checkNotNullParameter(uTSPromise, "<set-?>");
        this.promise = uTSPromise;
    }

    public UTSPromiseHandler(Function<?> function, Function<?> function2, UTSPromise<?> promise) {
        Intrinsics.checkNotNullParameter(promise, "promise");
        setOnFulfilled(function);
        setOnRejected(function2);
        setPromise(promise);
    }
}
