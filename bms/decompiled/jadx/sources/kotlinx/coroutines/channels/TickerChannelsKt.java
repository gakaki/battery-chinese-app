package kotlinx.coroutines.channels;

import androidx.appcompat.app.AppCompatDelegate;
import com.alibaba.fastjson.asm.Opcodes;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.constant.AbsoluteConst;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.AbstractTimeSource;
import kotlinx.coroutines.AbstractTimeSourceKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.EventLoop_commonKt;
import kotlinx.coroutines.GlobalScope;

/* JADX INFO: compiled from: TickerChannels.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000*\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a/\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00010\u0006H\u0082@ø\u0001\u0000¢\u0006\u0002\u0010\u0007\u001a/\u0010\b\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00010\u0006H\u0082@ø\u0001\u0000¢\u0006\u0002\u0010\u0007\u001a4\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\n2\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\u000eH\u0007\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006\u000f"}, m7526d2 = {"fixedDelayTicker", "", "delayMillis", "", "initialDelayMillis", AbsoluteConst.XML_CHANNEL, "Lkotlinx/coroutines/channels/SendChannel;", "(JJLkotlinx/coroutines/channels/SendChannel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fixedPeriodTicker", "ticker", "Lkotlinx/coroutines/channels/ReceiveChannel;", "context", "Lkotlin/coroutines/CoroutineContext;", "mode", "Lkotlinx/coroutines/channels/TickerMode;", "kotlinx-coroutines-core"}, m7527k = 2, m7528mv = {1, 6, 0}, m7530xi = 48)
public final class TickerChannelsKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.TickerChannelsKt$fixedDelayTicker$1 */
    /* JADX INFO: compiled from: TickerChannels.kt */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.TickerChannelsKt", m7540f = "TickerChannels.kt", m7541i = {0, 0, 1, 1, 2, 2}, m7542l = {106, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR, AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY}, m7543m = "fixedDelayTicker", m7544n = {AbsoluteConst.XML_CHANNEL, "delayMillis", AbsoluteConst.XML_CHANNEL, "delayMillis", AbsoluteConst.XML_CHANNEL, "delayMillis"}, m7545s = {"L$0", "J$0", "L$0", "J$0", "L$0", "J$0"})
    static final class C32471 extends ContinuationImpl {
        long J$0;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C32471(Continuation<? super C32471> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TickerChannelsKt.fixedDelayTicker(0L, 0L, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.TickerChannelsKt$fixedPeriodTicker$1 */
    /* JADX INFO: compiled from: TickerChannels.kt */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.TickerChannelsKt", m7540f = "TickerChannels.kt", m7541i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3}, m7542l = {84, 88, 94, Opcodes.IADD}, m7543m = "fixedPeriodTicker", m7544n = {AbsoluteConst.XML_CHANNEL, "delayMillis", "deadline", AbsoluteConst.XML_CHANNEL, "deadline", "delayNs", AbsoluteConst.XML_CHANNEL, "deadline", "delayNs", AbsoluteConst.XML_CHANNEL, "deadline", "delayNs"}, m7545s = {"L$0", "J$0", "J$1", "L$0", "J$0", "J$1", "L$0", "J$0", "J$1", "L$0", "J$0", "J$1"})
    static final class C32481 extends ContinuationImpl {
        long J$0;
        long J$1;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C32481(Continuation<? super C32481> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TickerChannelsKt.fixedPeriodTicker(0L, 0L, null, this);
        }
    }

    public static /* synthetic */ ReceiveChannel ticker$default(long j, long j2, CoroutineContext coroutineContext, TickerMode tickerMode, int i, Object obj) {
        if ((i & 2) != 0) {
            j2 = j;
        }
        if ((i & 4) != 0) {
            coroutineContext = EmptyCoroutineContext.INSTANCE;
        }
        if ((i & 8) != 0) {
            tickerMode = TickerMode.FIXED_PERIOD;
        }
        return ticker(j, j2, coroutineContext, tickerMode);
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.TickerChannelsKt$ticker$3 */
    /* JADX INFO: compiled from: TickerChannels.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\b\u0012\u0004\u0012\u00020\u00010\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.TickerChannelsKt$ticker$3", m7540f = "TickerChannels.kt", m7541i = {}, m7542l = {IMgr.WindowEvent.WINDOW_CRATE_TITLENVIEW, IMgr.WindowEvent.WINDOW_APPEND_TITLENVIEW}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C32493 extends SuspendLambda implements Function2<ProducerScope<? super Unit>, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $delayMillis;
        final /* synthetic */ long $initialDelayMillis;
        final /* synthetic */ TickerMode $mode;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: kotlinx.coroutines.channels.TickerChannelsKt$ticker$3$WhenMappings */
        /* JADX INFO: compiled from: TickerChannels.kt */
        @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[TickerMode.values().length];
                iArr[TickerMode.FIXED_PERIOD.ordinal()] = 1;
                iArr[TickerMode.FIXED_DELAY.ordinal()] = 2;
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C32493(TickerMode tickerMode, long j, long j2, Continuation<? super C32493> continuation) {
            super(2, continuation);
            this.$mode = tickerMode;
            this.$delayMillis = j;
            this.$initialDelayMillis = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32493 c32493 = new C32493(this.$mode, this.$delayMillis, this.$initialDelayMillis, continuation);
            c32493.L$0 = obj;
            return c32493;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super Unit> producerScope, Continuation<? super Unit> continuation) {
            return ((C32493) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope = (ProducerScope) this.L$0;
                int i2 = WhenMappings.$EnumSwitchMapping$0[this.$mode.ordinal()];
                if (i2 == 1) {
                    this.label = 1;
                    if (TickerChannelsKt.fixedPeriodTicker(this.$delayMillis, this.$initialDelayMillis, producerScope.getChannel(), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (i2 == 2) {
                    this.label = 2;
                    if (TickerChannelsKt.fixedDelayTicker(this.$delayMillis, this.$initialDelayMillis, producerScope.getChannel(), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else if (i == 1 || i == 2) {
                ResultKt.throwOnFailure(obj);
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }
    }

    public static final ReceiveChannel<Unit> ticker(long j, long j2, CoroutineContext coroutineContext, TickerMode tickerMode) {
        if (j < 0) {
            throw new IllegalArgumentException(("Expected non-negative delay, but has " + j + " ms").toString());
        }
        if (j2 < 0) {
            throw new IllegalArgumentException(("Expected non-negative initial delay, but has " + j2 + " ms").toString());
        }
        return ProduceKt.produce(GlobalScope.INSTANCE, Dispatchers.getUnconfined().plus(coroutineContext), 0, new C32493(tickerMode, j, j2, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Path cross not found for [B:40:0x00d8, B:46:0x00fb], limit reached: 49 */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00b6 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00b7  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x010f A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0016  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:43:0x00f4 -> B:18:0x0053). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:47:0x010d -> B:18:0x0053). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Object fixedPeriodTicker(long j, long j2, SendChannel<? super Unit> sendChannel, Continuation<? super Unit> continuation) {
        C32481 c32481;
        SendChannel sendChannel2;
        long j3;
        long j4;
        long jDelayToNanos;
        long j5;
        long j6;
        SendChannel sendChannel3;
        long jCoerceAtLeast;
        long jDelayNanosToMillis;
        Unit unit;
        if (continuation instanceof C32481) {
            c32481 = (C32481) continuation;
            if ((c32481.label & Integer.MIN_VALUE) != 0) {
                c32481.label -= Integer.MIN_VALUE;
            } else {
                c32481 = new C32481(continuation);
            }
        }
        Object obj = c32481.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32481.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            AbstractTimeSource timeSource = AbstractTimeSourceKt.getTimeSource();
            long jNanoTime = (timeSource != null ? timeSource.nanoTime() : System.nanoTime()) + EventLoop_commonKt.delayToNanos(j2);
            sendChannel2 = sendChannel;
            c32481.L$0 = sendChannel2;
            j3 = j;
            c32481.J$0 = j3;
            c32481.J$1 = jNanoTime;
            c32481.label = 1;
            if (DelayKt.delay(j2, c32481) == coroutine_suspended) {
                return coroutine_suspended;
            }
            j4 = jNanoTime;
        } else if (i == 1) {
            j4 = c32481.J$1;
            long j7 = c32481.J$0;
            SendChannel sendChannel4 = (SendChannel) c32481.L$0;
            ResultKt.throwOnFailure(obj);
            sendChannel2 = sendChannel4;
            j3 = j7;
        } else if (i == 2) {
            j6 = c32481.J$1;
            j5 = c32481.J$0;
            sendChannel3 = (SendChannel) c32481.L$0;
            ResultKt.throwOnFailure(obj);
            AbstractTimeSource timeSource2 = AbstractTimeSourceKt.getTimeSource();
            if (timeSource2 == null) {
            }
            jCoerceAtLeast = RangesKt.coerceAtLeast(j5 - jNanoTime, 0L);
            if (jCoerceAtLeast != 0) {
            }
            jDelayNanosToMillis = EventLoop_commonKt.delayNanosToMillis(jCoerceAtLeast);
            c32481.L$0 = sendChannel3;
            c32481.J$0 = j5;
            c32481.J$1 = j6;
            c32481.label = 4;
            if (DelayKt.delay(jDelayNanosToMillis, c32481) == coroutine_suspended) {
            }
            long j8 = j6;
            j4 = j5;
            jDelayToNanos = j8;
            sendChannel2 = sendChannel3;
            long j9 = j4 + jDelayToNanos;
            unit = Unit.INSTANCE;
            c32481.L$0 = sendChannel2;
            c32481.J$0 = j9;
            c32481.J$1 = jDelayToNanos;
            c32481.label = 2;
            if (sendChannel2.send(unit, c32481) != coroutine_suspended) {
            }
        } else if (i == 3 || i == 4) {
            j6 = c32481.J$1;
            j5 = c32481.J$0;
            sendChannel3 = (SendChannel) c32481.L$0;
            ResultKt.throwOnFailure(obj);
            long j82 = j6;
            j4 = j5;
            jDelayToNanos = j82;
            sendChannel2 = sendChannel3;
            long j92 = j4 + jDelayToNanos;
            unit = Unit.INSTANCE;
            c32481.L$0 = sendChannel2;
            c32481.J$0 = j92;
            c32481.J$1 = jDelayToNanos;
            c32481.label = 2;
            if (sendChannel2.send(unit, c32481) != coroutine_suspended) {
                return coroutine_suspended;
            }
            sendChannel3 = sendChannel2;
            j6 = jDelayToNanos;
            j5 = j92;
            AbstractTimeSource timeSource22 = AbstractTimeSourceKt.getTimeSource();
            long jNanoTime2 = timeSource22 == null ? timeSource22.nanoTime() : System.nanoTime();
            jCoerceAtLeast = RangesKt.coerceAtLeast(j5 - jNanoTime2, 0L);
            if (jCoerceAtLeast != 0 && j6 != 0) {
                long j10 = j6 - ((jNanoTime2 - j5) % j6);
                j5 = jNanoTime2 + j10;
                long jDelayNanosToMillis2 = EventLoop_commonKt.delayNanosToMillis(j10);
                c32481.L$0 = sendChannel3;
                c32481.J$0 = j5;
                c32481.J$1 = j6;
                c32481.label = 3;
                if (DelayKt.delay(jDelayNanosToMillis2, c32481) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                jDelayNanosToMillis = EventLoop_commonKt.delayNanosToMillis(jCoerceAtLeast);
                c32481.L$0 = sendChannel3;
                c32481.J$0 = j5;
                c32481.J$1 = j6;
                c32481.label = 4;
                if (DelayKt.delay(jDelayNanosToMillis, c32481) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            long j822 = j6;
            j4 = j5;
            jDelayToNanos = j822;
            sendChannel2 = sendChannel3;
            long j922 = j4 + jDelayToNanos;
            unit = Unit.INSTANCE;
            c32481.L$0 = sendChannel2;
            c32481.J$0 = j922;
            c32481.J$1 = jDelayToNanos;
            c32481.label = 2;
            if (sendChannel2.send(unit, c32481) != coroutine_suspended) {
            }
        } else {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        jDelayToNanos = EventLoop_commonKt.delayToNanos(j3);
        long j9222 = j4 + jDelayToNanos;
        unit = Unit.INSTANCE;
        c32481.L$0 = sendChannel2;
        c32481.J$0 = j9222;
        c32481.J$1 = jDelayToNanos;
        c32481.label = 2;
        if (sendChannel2.send(unit, c32481) != coroutine_suspended) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0072 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0080 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x007e -> B:14:0x0035). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final Object fixedDelayTicker(long j, long j2, SendChannel<? super Unit> sendChannel, Continuation<? super Unit> continuation) {
        C32471 c32471;
        SendChannel<? super Unit> sendChannel2;
        if (continuation instanceof C32471) {
            c32471 = (C32471) continuation;
            if ((c32471.label & Integer.MIN_VALUE) != 0) {
                c32471.label -= Integer.MIN_VALUE;
            } else {
                c32471 = new C32471(continuation);
            }
        }
        Object obj = c32471.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32471.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            c32471.L$0 = sendChannel;
            c32471.J$0 = j;
            c32471.label = 1;
            if (DelayKt.delay(j2, c32471) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else if (i == 1) {
            j = c32471.J$0;
            sendChannel = (SendChannel) c32471.L$0;
            ResultKt.throwOnFailure(obj);
        } else if (i == 2) {
            j = c32471.J$0;
            sendChannel2 = (SendChannel) c32471.L$0;
            ResultKt.throwOnFailure(obj);
            c32471.L$0 = sendChannel2;
            c32471.J$0 = j;
            c32471.label = 3;
            if (DelayKt.delay(j, c32471) == coroutine_suspended) {
                return coroutine_suspended;
            }
            sendChannel = sendChannel2;
        } else {
            if (i != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            j = c32471.J$0;
            sendChannel2 = (SendChannel) c32471.L$0;
            ResultKt.throwOnFailure(obj);
            sendChannel = sendChannel2;
        }
        Unit unit = Unit.INSTANCE;
        c32471.L$0 = sendChannel;
        c32471.J$0 = j;
        c32471.label = 2;
        if (sendChannel.send(unit, c32471) != coroutine_suspended) {
            return coroutine_suspended;
        }
        sendChannel2 = sendChannel;
        c32471.L$0 = sendChannel2;
        c32471.J$0 = j;
        c32471.label = 3;
        if (DelayKt.delay(j, c32471) == coroutine_suspended) {
        }
        sendChannel = sendChannel2;
        Unit unit2 = Unit.INSTANCE;
        c32471.L$0 = sendChannel;
        c32471.J$0 = j;
        c32471.label = 2;
        if (sendChannel.send(unit2, c32471) != coroutine_suspended) {
        }
    }
}
