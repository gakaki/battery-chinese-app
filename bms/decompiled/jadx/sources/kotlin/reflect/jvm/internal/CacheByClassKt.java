package kotlin.reflect.jvm.internal;

import io.dcloud.common.util.ExifInterface;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CacheByClass.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u001e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a0\u0010\u0002\u001a\b\u0012\u0004\u0012\u0002H\u00040\u0003\"\b\b\u0000\u0010\u0004*\u00020\u00052\u0016\u0010\u0006\u001a\u0012\u0012\b\u0012\u0006\u0012\u0002\b\u00030\b\u0012\u0004\u0012\u0002H\u00040\u0007H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, m7526d2 = {"useClassValue", "", "createCache", "Lkotlin/reflect/jvm/internal/CacheByClass;", ExifInterface.GPS_MEASUREMENT_INTERRUPTED, "", "compute", "Lkotlin/Function1;", "Ljava/lang/Class;", "kotlin-reflection"}, m7527k = 2, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class CacheByClassKt {
    private static final boolean useClassValue;

    static {
        Object objM7874constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM7874constructorimpl = Result.m7874constructorimpl(Class.forName("java.lang.ClassValue"));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM7874constructorimpl = Result.m7874constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m7881isSuccessimpl(objM7874constructorimpl)) {
            Result.Companion companion3 = Result.INSTANCE;
            objM7874constructorimpl = true;
        }
        Object objM7874constructorimpl2 = Result.m7874constructorimpl(objM7874constructorimpl);
        if (Result.m7880isFailureimpl(objM7874constructorimpl2)) {
            objM7874constructorimpl2 = false;
        }
        useClassValue = ((Boolean) objM7874constructorimpl2).booleanValue();
    }

    public static final <V> CacheByClass<V> createCache(Function1<? super Class<?>, ? extends V> compute) {
        Intrinsics.checkNotNullParameter(compute, "compute");
        return useClassValue ? new ClassValueCache<>(compute) : new ConcurrentHashMapCache<>(compute);
    }
}
