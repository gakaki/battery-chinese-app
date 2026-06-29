package androidx.core.view;

import android.view.View;
import android.view.ViewGroup;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequenceScope;
import org.mozilla.universalchardet.prober.CharsetProber;

/* JADX INFO: compiled from: ViewGroup.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m7525d1 = {"\u0000\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002*\b\u0012\u0004\u0012\u00020\u00010\u0000H\u008a@"}, m7526d2 = {"Lkotlin/sequences/SequenceScope;", "Landroid/view/View;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 5, 1})
@DebugMetadata(m7539c = "androidx.core.view.ViewGroupKt$descendants$1", m7540f = "ViewGroup.kt", m7541i = {0, 0, 0, 1, 1}, m7542l = {CharsetProber.ASCII_A, 99}, m7543m = "invokeSuspend", m7544n = {"$this$sequence", "$this$forEach$iv", "child", "$this$sequence", "$this$forEach$iv"}, m7545s = {"L$0", "L$1", "L$2", "L$0", "L$1"})
final class ViewGroupKt$descendants$1 extends RestrictedSuspendLambda implements Function2<SequenceScope<? super View>, Continuation<? super Unit>, Object> {
    final /* synthetic */ ViewGroup $this_descendants;
    int I$0;
    int I$1;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ViewGroupKt$descendants$1(ViewGroup viewGroup, Continuation<? super ViewGroupKt$descendants$1> continuation) {
        super(2, continuation);
        this.$this_descendants = viewGroup;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ViewGroupKt$descendants$1 viewGroupKt$descendants$1 = new ViewGroupKt$descendants$1(this.$this_descendants, continuation);
        viewGroupKt$descendants$1.L$0 = obj;
        return viewGroupKt$descendants$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(SequenceScope<? super View> sequenceScope, Continuation<? super Unit> continuation) {
        return ((ViewGroupKt$descendants$1) create(sequenceScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x009d, code lost:
    
        if (r5 >= r4) goto L26;
     */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0076  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0099  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x0090 -> B:23:0x0092). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0099 -> B:25:0x009d). Please report as a decompilation issue!!! */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        SequenceScope sequenceScope;
        ViewGroup viewGroup;
        int childCount;
        int i;
        ViewGroupKt$descendants$1 viewGroupKt$descendants$1;
        ViewGroupKt$descendants$1 viewGroupKt$descendants$12;
        ViewGroup viewGroup2;
        View childAt;
        int i2;
        int i3;
        ViewGroup viewGroup3;
        SequenceScope sequenceScope2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i4 = this.label;
        if (i4 == 0) {
            ResultKt.throwOnFailure(obj);
            sequenceScope = (SequenceScope) this.L$0;
            viewGroup = this.$this_descendants;
            childCount = viewGroup.getChildCount();
            if (childCount > 0) {
                i = 0;
                viewGroupKt$descendants$1 = this;
                int i5 = i + 1;
                childAt = viewGroup.getChildAt(i);
                Intrinsics.checkNotNullExpressionValue(childAt, "getChildAt(index)");
                viewGroupKt$descendants$1.L$0 = sequenceScope;
                viewGroupKt$descendants$1.L$1 = viewGroup;
                viewGroupKt$descendants$1.L$2 = childAt;
                viewGroupKt$descendants$1.I$0 = i5;
                viewGroupKt$descendants$1.I$1 = childCount;
                viewGroupKt$descendants$1.label = 1;
                if (sequenceScope.yield(childAt, viewGroupKt$descendants$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                ViewGroupKt$descendants$1 viewGroupKt$descendants$13 = viewGroupKt$descendants$1;
                viewGroup2 = viewGroup;
                i3 = childCount;
                i2 = i5;
                viewGroupKt$descendants$12 = viewGroupKt$descendants$13;
                if (childAt instanceof ViewGroup) {
                }
            }
            return Unit.INSTANCE;
        }
        if (i4 == 1) {
            i3 = this.I$1;
            i2 = this.I$0;
            childAt = (View) this.L$2;
            viewGroup2 = (ViewGroup) this.L$1;
            SequenceScope sequenceScope3 = (SequenceScope) this.L$0;
            ResultKt.throwOnFailure(obj);
            sequenceScope = sequenceScope3;
            viewGroupKt$descendants$12 = this;
            if (childAt instanceof ViewGroup) {
                i = i2;
                childCount = i3;
                viewGroup = viewGroup2;
                viewGroupKt$descendants$1 = viewGroupKt$descendants$12;
            } else {
                Sequence<View> descendants = ViewGroupKt.getDescendants((ViewGroup) childAt);
                viewGroupKt$descendants$12.L$0 = sequenceScope;
                viewGroupKt$descendants$12.L$1 = viewGroup2;
                viewGroupKt$descendants$12.L$2 = null;
                viewGroupKt$descendants$12.I$0 = i2;
                viewGroupKt$descendants$12.I$1 = i3;
                viewGroupKt$descendants$12.label = 2;
                if (sequenceScope.yieldAll(descendants, viewGroupKt$descendants$12) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                viewGroup3 = viewGroup2;
                sequenceScope2 = sequenceScope;
                sequenceScope = sequenceScope2;
                viewGroupKt$descendants$1 = viewGroupKt$descendants$12;
                int i6 = i2;
                childCount = i3;
                viewGroup = viewGroup3;
                i = i6;
            }
        } else if (i4 == 2) {
            i3 = this.I$1;
            i2 = this.I$0;
            viewGroup3 = (ViewGroup) this.L$1;
            sequenceScope2 = (SequenceScope) this.L$0;
            ResultKt.throwOnFailure(obj);
            viewGroupKt$descendants$12 = this;
            sequenceScope = sequenceScope2;
            viewGroupKt$descendants$1 = viewGroupKt$descendants$12;
            int i62 = i2;
            childCount = i3;
            viewGroup = viewGroup3;
            i = i62;
        } else {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
