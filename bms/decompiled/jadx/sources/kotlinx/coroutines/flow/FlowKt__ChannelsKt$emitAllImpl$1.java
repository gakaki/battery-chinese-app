package kotlinx.coroutines.flow;

import io.dcloud.common.constant.AbsoluteConst;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: compiled from: Channels.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
@DebugMetadata(m7539c = "kotlinx.coroutines.flow.FlowKt__ChannelsKt", m7540f = "Channels.kt", m7541i = {0, 0, 0, 1, 1, 1}, m7542l = {51, 62}, m7543m = "emitAllImpl$FlowKt__ChannelsKt", m7544n = {"$this$emitAllImpl", AbsoluteConst.XML_CHANNEL, "consume", "$this$emitAllImpl", AbsoluteConst.XML_CHANNEL, "consume"}, m7545s = {"L$0", "L$1", "Z$0", "L$0", "L$1", "Z$0"})
final class FlowKt__ChannelsKt$emitAllImpl$1<T> extends ContinuationImpl {
    Object L$0;
    Object L$1;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;

    FlowKt__ChannelsKt$emitAllImpl$1(Continuation<? super FlowKt__ChannelsKt$emitAllImpl$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return FlowKt__ChannelsKt.emitAllImpl$FlowKt__ChannelsKt(null, null, false, this);
    }
}
