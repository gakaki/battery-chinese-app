package io.dcloud.uts;

import androidx.core.app.NotificationCompat;
import io.dcloud.common.util.ExifInterface;
import kotlin.Function;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.SafeContinuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;

/* JADX INFO: compiled from: UTSPromiseHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000 \n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\u001a%\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0003H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u0004\u001a%\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0006H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u0007\u001a+\u0010\b\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0006\"\u0004\b\u0000\u0010\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0003H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u0004\u001a \u0010\b\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0006\"\u0004\b\u0000\u0010\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00010\u0006\u001a\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0002\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006\r"}, m7526d2 = {"await", ExifInterface.GPS_DIRECTION_TRUE, "promise", "Lio/dcloud/uts/UTSPromise;", "(Lio/dcloud/uts/UTSPromise;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "def", "Lkotlinx/coroutines/Deferred;", "(Lkotlinx/coroutines/Deferred;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "toDeferred", "wrapError", "Lio/dcloud/uts/UTSError;", NotificationCompat.CATEGORY_ERROR, "", "utsplugin_release"}, m7527k = 2, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class UTSPromiseHelperKt {
    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> Deferred<T> toDeferred(Deferred<? extends T> def) {
        Intrinsics.checkNotNullParameter(def, "def");
        return def;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final UTSError wrapError(java.lang.Object obj) {
        if (obj instanceof UTSError) {
            return (UTSError) obj;
        }
        return new UTSError(String.valueOf(obj));
    }

    public static final <T> java.lang.Object await(UTSPromise<T> uTSPromise, Continuation<? super T> continuation) throws Throwable {
        SafeContinuation safeContinuation = new SafeContinuation(IntrinsicsKt.intercepted(continuation));
        final SafeContinuation safeContinuation2 = safeContinuation;
        Intrinsics.checkNotNull(uTSPromise);
        UTSPromise.then$default(uTSPromise, new Function1<T, Unit>() { // from class: io.dcloud.uts.UTSPromiseHelperKt$await$2$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(1);
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(java.lang.Object obj) {
                invoke2(obj);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(T t) {
                Continuation<T> continuation2 = safeContinuation2;
                Result.Companion companion = Result.INSTANCE;
                continuation2.resumeWith(Result.m7874constructorimpl(t));
            }
        }, (Function) null, 2, (java.lang.Object) null).m7866catch(new Function1<java.lang.Object, Unit>() { // from class: io.dcloud.uts.UTSPromiseHelperKt$await$2$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(java.lang.Object obj) {
                invoke2(obj);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(java.lang.Object obj) {
                Continuation<T> continuation2 = safeContinuation2;
                Result.Companion companion = Result.INSTANCE;
                continuation2.resumeWith(Result.m7874constructorimpl(ResultKt.createFailure(UTSPromiseHelperKt.wrapError(obj))));
            }
        });
        java.lang.Object orThrow = safeContinuation.getOrThrow();
        if (orThrow == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return orThrow;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> java.lang.Object await(Deferred<? extends T> deferred, Continuation<? super T> continuation) {
        return deferred.await(continuation);
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: io.dcloud.uts.UTSPromiseHelperKt$toDeferred$2 */
    /* JADX INFO: compiled from: UTSPromiseHelper.kt */
    @Metadata(m7525d1 = {"\u0000\b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0002\u001a\u00028\u0000\"\u0004\b\u0000\u0010\u0000*\u00020\u0001H\u008a@"}, m7526d2 = {ExifInterface.GPS_DIRECTION_TRUE, "Lkotlinx/coroutines/CoroutineScope;", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.uts.UTSPromiseHelperKt$toDeferred$2", m7540f = "UTSPromiseHelper.kt", m7541i = {}, m7542l = {33}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C27002<T> extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super T>, java.lang.Object> {
        final /* synthetic */ UTSPromise<T> $promise;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C27002(UTSPromise<T> uTSPromise, Continuation<? super C27002> continuation) {
            super(2, continuation);
            this.$promise = uTSPromise;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(java.lang.Object obj, Continuation<?> continuation) {
            return new C27002(this.$promise, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final java.lang.Object invoke(CoroutineScope coroutineScope, Continuation<? super T> continuation) {
            return ((C27002) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object obj) throws Throwable {
            java.lang.Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = UTSPromiseHelperKt.await(this.$promise, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return obj;
        }
    }

    public static final <T> java.lang.Object toDeferred(UTSPromise<T> uTSPromise, Continuation<? super Deferred<? extends T>> continuation) {
        return BuildersKt__Builders_commonKt.async$default(CoroutineScopeKt.CoroutineScope(UTSAndroid.INSTANCE.getDomCoroutineDispatcher()), null, null, new C27002(uTSPromise, null), 3, null);
    }
}
