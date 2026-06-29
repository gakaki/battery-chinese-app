package kotlinx.coroutines.channels;

import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.alibaba.fastjson.asm.Opcodes;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.util.ExifInterface;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import kotlin.Deprecated;
import kotlin.DeprecationLevel;
import kotlin.ExceptionsKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.IndexedValue;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.GlobalScope;
import org.mozilla.universalchardet.prober.CharsetProber;

/* JADX INFO: compiled from: Deprecated.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m7525d1 = {"\u0000 \u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u001f\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\b\u0002\n\u0002\u0010!\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001aJ\u0010\u0000\u001a#\u0012\u0015\u0012\u0013\u0018\u00010\u0002¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(\u0005\u0012\u0004\u0012\u00020\u00060\u0001j\u0002`\u00072\u001a\u0010\b\u001a\u000e\u0012\n\b\u0001\u0012\u0006\u0012\u0002\b\u00030\n0\t\"\u0006\u0012\u0002\b\u00030\nH\u0001¢\u0006\u0002\u0010\u000b\u001a!\u0010\f\u001a\u00020\r\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a1\u0010\u0010\u001a#\u0012\u0015\u0012\u0013\u0018\u00010\u0002¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(\u0005\u0012\u0004\u0012\u00020\u00060\u0001j\u0002`\u0007*\u0006\u0012\u0002\b\u00030\nH\u0001\u001a!\u0010\u0011\u001a\u00020\u0012\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a\u001e\u0010\u0013\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0007\u001aZ\u0010\u0014\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u0010\u0015*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u0010\u0018\u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00150\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0001ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a0\u0010\u001d\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010\u001e\u001a\u00020\u00122\b\b\u0002\u0010\u0016\u001a\u00020\u0017H\u0007\u001aT\u0010\u001f\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u0010 \u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0007ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a)\u0010!\u001a\u0002H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010\"\u001a\u00020\u0012H\u0087@ø\u0001\u0000¢\u0006\u0002\u0010#\u001a+\u0010$\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010\"\u001a\u00020\u0012H\u0087@ø\u0001\u0000¢\u0006\u0002\u0010#\u001aT\u0010%\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u0010 \u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0001ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001ai\u0010&\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u001727\u0010 \u001a3\b\u0001\u0012\u0013\u0012\u00110\u0012¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(\"\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0'H\u0007ø\u0001\u0000¢\u0006\u0002\u0010(\u001aT\u0010)\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u0010 \u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0007ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a$\u0010*\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\b\b\u0000\u0010\u000e*\u00020\u001b*\n\u0012\u0006\u0012\u0004\u0018\u0001H\u000e0\nH\u0001\u001aA\u0010+\u001a\u0002H,\"\b\b\u0000\u0010\u000e*\u00020\u001b\"\u0010\b\u0001\u0010,*\n\u0012\u0006\b\u0000\u0012\u0002H\u000e0-*\n\u0012\u0006\u0012\u0004\u0018\u0001H\u000e0\n2\u0006\u0010.\u001a\u0002H,H\u0087@ø\u0001\u0000¢\u0006\u0002\u0010/\u001a?\u0010+\u001a\u0002H,\"\b\b\u0000\u0010\u000e*\u00020\u001b\"\u000e\b\u0001\u0010,*\b\u0012\u0004\u0012\u0002H\u000e00*\n\u0012\u0006\u0012\u0004\u0018\u0001H\u000e0\n2\u0006\u0010.\u001a\u0002H,H\u0087@ø\u0001\u0000¢\u0006\u0002\u00101\u001a!\u00102\u001a\u0002H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a#\u00103\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a`\u00104\u001a\b\u0012\u0004\u0012\u0002H50\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u00105*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172(\u00106\u001a$\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\u0010\u0012\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H50\n0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0007ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a)\u00107\u001a\u00020\u0012\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u00108\u001a\u0002H\u000eH\u0087@ø\u0001\u0000¢\u0006\u0002\u00109\u001a!\u0010:\u001a\u0002H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a)\u0010;\u001a\u00020\u0012\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u00108\u001a\u0002H\u000eH\u0087@ø\u0001\u0000¢\u0006\u0002\u00109\u001a#\u0010<\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001aZ\u0010=\u001a\b\u0012\u0004\u0012\u0002H50\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u00105*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u00106\u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H50\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0001ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001ao\u0010>\u001a\b\u0012\u0004\u0012\u0002H50\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u00105*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u001727\u00106\u001a3\b\u0001\u0012\u0013\u0012\u00110\u0012¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(\"\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H50\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0'H\u0001ø\u0001\u0000¢\u0006\u0002\u0010(\u001au\u0010?\u001a\b\u0012\u0004\u0012\u0002H50\n\"\u0004\b\u0000\u0010\u000e\"\b\b\u0001\u00105*\u00020\u001b*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u001729\u00106\u001a5\b\u0001\u0012\u0013\u0012\u00110\u0012¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(\"\u0012\u0004\u0012\u0002H\u000e\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u0001H50\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0'H\u0007ø\u0001\u0000¢\u0006\u0002\u0010(\u001a`\u0010@\u001a\b\u0012\u0004\u0012\u0002H50\n\"\u0004\b\u0000\u0010\u000e\"\b\b\u0001\u00105*\u00020\u001b*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172$\u00106\u001a \b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\f\u0012\n\u0012\u0006\u0012\u0004\u0018\u0001H50\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0007ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a?\u0010A\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u001a\u0010B\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u000e0Cj\n\u0012\u0006\b\u0000\u0012\u0002H\u000e`DH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010E\u001a?\u0010F\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u001a\u0010B\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u000e0Cj\n\u0012\u0006\b\u0000\u0012\u0002H\u000e`DH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010E\u001a!\u0010G\u001a\u00020\r\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a$\u0010H\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\b\b\u0000\u0010\u000e*\u00020\u001b*\n\u0012\u0006\u0012\u0004\u0018\u0001H\u000e0\nH\u0007\u001a!\u0010I\u001a\u0002H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a#\u0010J\u001a\u0004\u0018\u0001H\u000e\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a0\u0010K\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010\u001e\u001a\u00020\u00122\b\b\u0002\u0010\u0016\u001a\u00020\u0017H\u0007\u001aT\u0010L\u001a\b\u0012\u0004\u0012\u0002H\u000e0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u00172\"\u0010 \u001a\u001e\b\u0001\u0012\u0004\u0012\u0002H\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\u001a\u0012\u0006\u0012\u0004\u0018\u00010\u001b0\u0019H\u0007ø\u0001\u0000¢\u0006\u0002\u0010\u001c\u001a9\u0010M\u001a\u0002H,\"\u0004\b\u0000\u0010\u000e\"\u000e\b\u0001\u0010,*\b\u0012\u0004\u0012\u0002H\u000e00*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010.\u001a\u0002H,H\u0081@ø\u0001\u0000¢\u0006\u0002\u00101\u001a;\u0010N\u001a\u0002H,\"\u0004\b\u0000\u0010\u000e\"\u0010\b\u0001\u0010,*\n\u0012\u0006\b\u0000\u0012\u0002H\u000e0-*\b\u0012\u0004\u0012\u0002H\u000e0\n2\u0006\u0010.\u001a\u0002H,H\u0081@ø\u0001\u0000¢\u0006\u0002\u0010/\u001a?\u0010O\u001a\u000e\u0012\u0004\u0012\u0002H\u0015\u0012\u0004\u0012\u0002HQ0P\"\u0004\b\u0000\u0010\u0015\"\u0004\b\u0001\u0010Q*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0015\u0012\u0004\u0012\u0002HQ0R0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001aU\u0010O\u001a\u0002HS\"\u0004\b\u0000\u0010\u0015\"\u0004\b\u0001\u0010Q\"\u0018\b\u0002\u0010S*\u0012\u0012\u0006\b\u0000\u0012\u0002H\u0015\u0012\u0006\b\u0000\u0012\u0002HQ0T*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0015\u0012\u0004\u0012\u0002HQ0R0\n2\u0006\u0010.\u001a\u0002HSH\u0081@ø\u0001\u0000¢\u0006\u0002\u0010U\u001a'\u0010V\u001a\b\u0012\u0004\u0012\u0002H\u000e0W\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a'\u0010X\u001a\b\u0012\u0004\u0012\u0002H\u000e0Y\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0081@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a'\u0010Z\u001a\b\u0012\u0004\u0012\u0002H\u000e0[\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\nH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u000f\u001a.\u0010\\\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u000e0]0\n\"\u0004\b\u0000\u0010\u000e*\b\u0012\u0004\u0012\u0002H\u000e0\n2\b\b\u0002\u0010\u0016\u001a\u00020\u0017H\u0007\u001a?\u0010^\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u000e\u0012\u0004\u0012\u0002H50R0\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u00105*\b\u0012\u0004\u0012\u0002H\u000e0\n2\f\u0010_\u001a\b\u0012\u0004\u0012\u0002H50\nH\u0087\u0004\u001az\u0010^\u001a\b\u0012\u0004\u0012\u0002HQ0\n\"\u0004\b\u0000\u0010\u000e\"\u0004\b\u0001\u00105\"\u0004\b\u0002\u0010Q*\b\u0012\u0004\u0012\u0002H\u000e0\n2\f\u0010_\u001a\b\u0012\u0004\u0012\u0002H50\n2\b\b\u0002\u0010\u0016\u001a\u00020\u001726\u00106\u001a2\u0012\u0013\u0012\u0011H\u000e¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(`\u0012\u0013\u0012\u0011H5¢\u0006\f\b\u0003\u0012\b\b\u0004\u0012\u0004\b\b(a\u0012\u0004\u0012\u0002HQ0\u0019H\u0001\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006b"}, m7526d2 = {"consumesAll", "Lkotlin/Function1;", "", "Lkotlin/ParameterName;", "name", "cause", "", "Lkotlinx/coroutines/CompletionHandler;", "channels", "", "Lkotlinx/coroutines/channels/ReceiveChannel;", "([Lkotlinx/coroutines/channels/ReceiveChannel;)Lkotlin/jvm/functions/Function1;", "any", "", ExifInterface.LONGITUDE_EAST, "(Lkotlinx/coroutines/channels/ReceiveChannel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "consumes", "count", "", "distinct", "distinctBy", "K", "context", "Lkotlin/coroutines/CoroutineContext;", "selector", "Lkotlin/Function2;", "Lkotlin/coroutines/Continuation;", "", "(Lkotlinx/coroutines/channels/ReceiveChannel;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/channels/ReceiveChannel;", "drop", "n", "dropWhile", "predicate", "elementAt", "index", "(Lkotlinx/coroutines/channels/ReceiveChannel;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "elementAtOrNull", Constants.Name.FILTER, "filterIndexed", "Lkotlin/Function3;", "(Lkotlinx/coroutines/channels/ReceiveChannel;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function3;)Lkotlinx/coroutines/channels/ReceiveChannel;", "filterNot", "filterNotNull", "filterNotNullTo", "C", "", "destination", "(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "Lkotlinx/coroutines/channels/SendChannel;", "(Lkotlinx/coroutines/channels/ReceiveChannel;Lkotlinx/coroutines/channels/SendChannel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "first", "firstOrNull", "flatMap", "R", "transform", "indexOf", BindingXConstants.KEY_ELEMENT, "(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "last", "lastIndexOf", "lastOrNull", "map", "mapIndexed", "mapIndexedNotNull", "mapNotNull", "maxWith", "comparator", "Ljava/util/Comparator;", "Lkotlin/Comparator;", "(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/util/Comparator;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "minWith", "none", "requireNoNulls", "single", "singleOrNull", "take", "takeWhile", "toChannel", "toCollection", "toMap", "", ExifInterface.GPS_MEASUREMENT_INTERRUPTED, "Lkotlin/Pair;", "M", "", "(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "toMutableList", "", "toMutableSet", "", "toSet", "", "withIndex", "Lkotlin/collections/IndexedValue;", "zip", "other", "a", "b", "kotlinx-coroutines-core"}, m7527k = 5, m7528mv = {1, 6, 0}, m7530xi = 48, m7531xs = "kotlinx/coroutines/channels/ChannelsKt")
final /* synthetic */ class ChannelsKt__DeprecatedKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$any$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0}, m7542l = {404}, m7543m = "any", m7544n = {"$this$consume$iv"}, m7545s = {"L$0"})
    static final class C32051<E> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C32051(Continuation<? super C32051> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.any(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$count$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {487}, m7543m = "count", m7544n = {"count", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1"})
    static final class C32081<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32081(Continuation<? super C32081> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.count(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$elementAt$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0}, m7542l = {38}, m7543m = "elementAt", m7544n = {"$this$consume$iv", "index", "count"}, m7545s = {"L$0", "I$0", "I$1"})
    static final class C32131<E> extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32131(Continuation<? super C32131> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.elementAt(null, 0, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$elementAtOrNull$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0}, m7542l = {53}, m7543m = "elementAtOrNull", m7544n = {"$this$consume$iv", "index", "count"}, m7545s = {"L$0", "I$0", "I$1"})
    static final class C32141<E> extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32141(Continuation<? super C32141> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.elementAtOrNull(null, 0, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNotNullTo$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {487}, m7543m = "filterNotNullTo", m7544n = {"destination", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1"})
    static final class C32191<E, C extends Collection<? super E>> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32191(Continuation<? super C32191> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.filterNotNullTo((ReceiveChannel) null, (Collection) null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNotNullTo$3 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {487, 242}, m7543m = "filterNotNullTo", m7544n = {"destination", "$this$consume$iv$iv", "destination", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1", "L$0", "L$1"})
    static final class C32203<E, C extends SendChannel<? super E>> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32203(Continuation<? super C32203> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.filterNotNullTo((ReceiveChannel) null, (SendChannel) null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$first$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {CharsetProber.ASCII_A_CAPITAL}, m7543m = "first", m7544n = {"$this$consume$iv", "iterator"}, m7545s = {"L$0", "L$1"})
    static final class C32211<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32211(Continuation<? super C32211> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.first(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$firstOrNull$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {IMgr.WindowEvent.WINDOW_UPDATE_BACKGROUND}, m7543m = "firstOrNull", m7544n = {"$this$consume$iv", "iterator"}, m7545s = {"L$0", "L$1"})
    static final class C32221<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32221(Continuation<? super C32221> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.firstOrNull(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$indexOf$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0}, m7542l = {487}, m7543m = "indexOf", m7544n = {BindingXConstants.KEY_ELEMENT, "index", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1", "L$2"})
    static final class C32241<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C32241(Continuation<? super C32241> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.indexOf(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$last$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 1}, m7542l = {CharsetProber.ASCII_A, 100}, m7543m = "last", m7544n = {"$this$consume$iv", "iterator", "$this$consume$iv", "iterator", "last"}, m7545s = {"L$0", "L$1", "L$0", "L$1", "L$2"})
    static final class C32251<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32251(Continuation<? super C32251> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.last(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$lastIndexOf$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0, 0}, m7542l = {487}, m7543m = "lastIndexOf", m7544n = {BindingXConstants.KEY_ELEMENT, "lastIndex", "index", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1", "L$2", "L$3"})
    static final class C32261<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C32261(Continuation<? super C32261> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.lastIndexOf(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$lastOrNull$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 1}, m7542l = {123, 126}, m7543m = "lastOrNull", m7544n = {"$this$consume$iv", "iterator", "$this$consume$iv", "iterator", "last"}, m7545s = {"L$0", "L$1", "L$0", "L$1", "L$2"})
    static final class C32271<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32271(Continuation<? super C32271> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.lastOrNull(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$maxWith$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0, 1, 1, 1, 1}, m7542l = {420, 422}, m7543m = "maxWith", m7544n = {"comparator", "$this$consume$iv", "iterator", "comparator", "$this$consume$iv", "iterator", "max"}, m7545s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"})
    static final class C32301<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C32301(Continuation<? super C32301> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.maxWith(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$minWith$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 0, 1, 1, 1, 1}, m7542l = {434, 436}, m7543m = "minWith", m7544n = {"comparator", "$this$consume$iv", "iterator", "comparator", "$this$consume$iv", "iterator", Constants.Name.MIN}, m7545s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"})
    static final class C32311<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C32311(Continuation<? super C32311> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.minWith(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$none$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0}, m7542l = {447}, m7543m = "none", m7544n = {"$this$consume$iv"}, m7545s = {"L$0"})
    static final class C32321<E> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C32321(Continuation<? super C32321> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.none(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$single$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {136, 139}, m7543m = "single", m7544n = {"$this$consume$iv", "iterator", "$this$consume$iv", "single"}, m7545s = {"L$0", "L$1", "L$0", "L$1"})
    static final class C32341<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32341(Continuation<? super C32341> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.single(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$singleOrNull$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {Opcodes.FCMPL, 152}, m7543m = "singleOrNull", m7544n = {"$this$consume$iv", "iterator", "$this$consume$iv", "single"}, m7545s = {"L$0", "L$1", "L$0", "L$1"})
    static final class C32351<E> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C32351(Continuation<? super C32351> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt__DeprecatedKt.singleOrNull(null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$toChannel$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {487, 278}, m7543m = "toChannel", m7544n = {"destination", "$this$consume$iv$iv", "destination", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1", "L$0", "L$1"})
    static final class C32381<E, C extends SendChannel<? super E>> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32381(Continuation<? super C32381> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt.toChannel(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$toCollection$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {487}, m7543m = "toCollection", m7544n = {"destination", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1"})
    static final class C32391<E, C extends Collection<? super E>> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32391(Continuation<? super C32391> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt.toCollection(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$toMap$2 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7527k = 3, m7528mv = {1, 6, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt", m7540f = "Deprecated.kt", m7541i = {0, 0}, m7542l = {487}, m7543m = "toMap", m7544n = {"destination", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1"})
    static final class C32402<K, V, M extends Map<? super K, ? super V>> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C32402(Continuation<? super C32402> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelsKt.toMap(null, null, this);
        }
    }

    public static final Function1<Throwable, Unit> consumesAll(final ReceiveChannel<?>... receiveChannelArr) {
        return new Function1<Throwable, Unit>() { // from class: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt.consumesAll.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(Throwable th) throws Throwable {
                invoke2(th);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(Throwable th) throws Throwable {
                Throwable th2 = null;
                for (ReceiveChannel<?> receiveChannel : receiveChannelArr) {
                    try {
                        ChannelsKt.cancelConsumed(receiveChannel, th);
                    } catch (Throwable th3) {
                        if (th2 == null) {
                            th2 = th3;
                        } else {
                            ExceptionsKt.addSuppressed(th2, th3);
                        }
                    }
                }
                if (th2 != null) {
                    throw th2;
                }
            }
        };
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x005f A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0060  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x006d A[Catch: all -> 0x003a, TRY_LEAVE, TryCatch #2 {all -> 0x003a, blocks: (B:12:0x0036, B:25:0x0065, B:27:0x006d, B:33:0x007e, B:34:0x0095), top: B:47:0x0036 }] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x007e A[Catch: all -> 0x003a, TRY_ENTER, TryCatch #2 {all -> 0x003a, blocks: (B:12:0x0036, B:25:0x0065, B:27:0x006d, B:33:0x007e, B:34:0x0095), top: B:47:0x0036 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0060 -> B:25:0x0065). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object elementAt(ReceiveChannel receiveChannel, int i, Continuation continuation) {
        C32131 c32131;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator it;
        int i2;
        Object objHasNext;
        if (continuation instanceof C32131) {
            c32131 = (C32131) continuation;
            if ((c32131.label & Integer.MIN_VALUE) != 0) {
                c32131.label -= Integer.MIN_VALUE;
            } else {
                c32131 = new C32131(continuation);
            }
        }
        Object obj = c32131.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c32131.label;
        try {
            if (i3 == 0) {
                ResultKt.throwOnFailure(obj);
                if (i < 0) {
                    throw new IndexOutOfBoundsException("ReceiveChannel doesn't contain element at index " + i + Operators.DOT);
                }
                it = receiveChannel.iterator();
                i2 = 0;
                c32131.L$0 = receiveChannel;
                c32131.L$1 = it;
                c32131.I$0 = i;
                c32131.I$1 = i2;
                c32131.label = 1;
                objHasNext = it.hasNext(c32131);
                if (objHasNext != coroutine_suspended) {
                }
            } else if (i3 == 1) {
                int i4 = c32131.I$1;
                i = c32131.I$0;
                ChannelIterator channelIterator = (ChannelIterator) c32131.L$1;
                receiveChannel2 = (ReceiveChannel) c32131.L$0;
                try {
                    ResultKt.throwOnFailure(obj);
                    if (!((Boolean) obj).booleanValue()) {
                        Object next = channelIterator.next();
                        int i5 = i4 + 1;
                        if (i == i4) {
                            ChannelsKt.cancelConsumed(receiveChannel2, null);
                            return next;
                        }
                        it = channelIterator;
                        receiveChannel = receiveChannel2;
                        i2 = i5;
                        c32131.L$0 = receiveChannel;
                        c32131.L$1 = it;
                        c32131.I$0 = i;
                        c32131.I$1 = i2;
                        c32131.label = 1;
                        objHasNext = it.hasNext(c32131);
                        if (objHasNext != coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        receiveChannel2 = receiveChannel;
                        i4 = i2;
                        channelIterator = it;
                        obj = objHasNext;
                        if (!((Boolean) obj).booleanValue()) {
                            throw new IndexOutOfBoundsException("ReceiveChannel doesn't contain element at index " + i + Operators.DOT);
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        throw th;
                    } catch (Throwable th3) {
                        ChannelsKt.cancelConsumed(receiveChannel2, th);
                        throw th3;
                    }
                }
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        } catch (Throwable th4) {
            receiveChannel2 = receiveChannel;
            th = th4;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0065 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0066  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0073 A[Catch: all -> 0x0088, TRY_LEAVE, TryCatch #0 {all -> 0x0088, blocks: (B:27:0x006b, B:29:0x0073, B:23:0x0055, B:22:0x0050), top: B:44:0x0050 }] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0084  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x0066 -> B:27:0x006b). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object elementAtOrNull(ReceiveChannel receiveChannel, int i, Continuation continuation) {
        C32141 c32141;
        ChannelIterator it;
        int i2;
        Throwable th;
        ReceiveChannel receiveChannel2;
        Object objHasNext;
        if (continuation instanceof C32141) {
            c32141 = (C32141) continuation;
            if ((c32141.label & Integer.MIN_VALUE) != 0) {
                c32141.label -= Integer.MIN_VALUE;
            } else {
                c32141 = new C32141(continuation);
            }
        }
        Object obj = c32141.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = c32141.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            if (i < 0) {
                ChannelsKt.cancelConsumed(receiveChannel, null);
                return null;
            }
            try {
                it = receiveChannel.iterator();
                i2 = 0;
                c32141.L$0 = receiveChannel;
                c32141.L$1 = it;
                c32141.I$0 = i;
                c32141.I$1 = i2;
                c32141.label = 1;
                objHasNext = it.hasNext(c32141);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i4 = c32141.I$1;
            i = c32141.I$0;
            ChannelIterator channelIterator = (ChannelIterator) c32141.L$1;
            receiveChannel2 = (ReceiveChannel) c32141.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                i2 = i4;
                receiveChannel = receiveChannel2;
                Object obj2 = coroutine_suspended;
                C32141 c321412 = c32141;
                ChannelIterator channelIterator2 = channelIterator;
                if (!((Boolean) obj).booleanValue()) {
                    Object next = channelIterator2.next();
                    int i5 = i2 + 1;
                    if (i == i2) {
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return next;
                    }
                    it = channelIterator2;
                    c32141 = c321412;
                    coroutine_suspended = obj2;
                    i2 = i5;
                    c32141.L$0 = receiveChannel;
                    c32141.L$1 = it;
                    c32141.I$0 = i;
                    c32141.I$1 = i2;
                    c32141.label = 1;
                    objHasNext = it.hasNext(c32141);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    C32141 c321413 = c32141;
                    channelIterator2 = it;
                    obj = objHasNext;
                    obj2 = coroutine_suspended;
                    c321412 = c321413;
                    if (!((Boolean) obj).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return null;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x005c A[Catch: all -> 0x0032, TRY_LEAVE, TryCatch #1 {all -> 0x0032, blocks: (B:12:0x002e, B:23:0x0054, B:25:0x005c, B:28:0x0065, B:29:0x006c), top: B:38:0x002e }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0065 A[Catch: all -> 0x0032, TRY_ENTER, TryCatch #1 {all -> 0x0032, blocks: (B:12:0x002e, B:23:0x0054, B:25:0x005c, B:28:0x0065, B:29:0x006c), top: B:38:0x002e }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object first(ReceiveChannel receiveChannel, Continuation continuation) {
        C32211 c32211;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator channelIterator;
        if (continuation instanceof C32211) {
            c32211 = (C32211) continuation;
            if ((c32211.label & Integer.MIN_VALUE) != 0) {
                c32211.label -= Integer.MIN_VALUE;
            } else {
                c32211 = new C32211(continuation);
            }
        }
        Object obj = c32211.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32211.label;
        if (i != 0) {
            if (i == 1) {
                channelIterator = (ChannelIterator) c32211.L$1;
                receiveChannel2 = (ReceiveChannel) c32211.L$0;
                try {
                    ResultKt.throwOnFailure(obj);
                    if (((Boolean) obj).booleanValue()) {
                        throw new NoSuchElementException("ReceiveChannel is empty.");
                    }
                    Object next = channelIterator.next();
                    ChannelsKt.cancelConsumed(receiveChannel2, null);
                    return next;
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        throw th;
                    } catch (Throwable th3) {
                        ChannelsKt.cancelConsumed(receiveChannel2, th);
                        throw th3;
                    }
                }
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        try {
            ChannelIterator it = receiveChannel.iterator();
            c32211.L$0 = receiveChannel;
            c32211.L$1 = it;
            c32211.label = 1;
            Object objHasNext = it.hasNext(c32211);
            if (objHasNext == coroutine_suspended) {
                return coroutine_suspended;
            }
            receiveChannel2 = receiveChannel;
            channelIterator = it;
            obj = objHasNext;
            if (((Boolean) obj).booleanValue()) {
            }
        } catch (Throwable th4) {
            receiveChannel2 = receiveChannel;
            th = th4;
            throw th;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object firstOrNull(ReceiveChannel receiveChannel, Continuation continuation) {
        C32221 c32221;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator channelIterator;
        if (continuation instanceof C32221) {
            c32221 = (C32221) continuation;
            if ((c32221.label & Integer.MIN_VALUE) != 0) {
                c32221.label -= Integer.MIN_VALUE;
            } else {
                c32221 = new C32221(continuation);
            }
        }
        Object obj = c32221.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32221.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32221.L$0 = receiveChannel;
                c32221.L$1 = it;
                c32221.label = 1;
                Object objHasNext = it.hasNext(c32221);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj = objHasNext;
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            channelIterator = (ChannelIterator) c32221.L$1;
            receiveChannel2 = (ReceiveChannel) c32221.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
        if (!((Boolean) obj).booleanValue()) {
            ChannelsKt.cancelConsumed(receiveChannel2, null);
            return null;
        }
        Object next = channelIterator.next();
        ChannelsKt.cancelConsumed(receiveChannel2, null);
        return next;
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0064 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0065  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0071 A[Catch: all -> 0x0038, TryCatch #1 {all -> 0x0038, blocks: (B:12:0x0034, B:25:0x0068, B:27:0x0071, B:29:0x007b, B:32:0x0085, B:21:0x0054, B:33:0x008c), top: B:45:0x0034 }] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x008c A[Catch: all -> 0x0038, TRY_LEAVE, TryCatch #1 {all -> 0x0038, blocks: (B:12:0x0034, B:25:0x0068, B:27:0x0071, B:29:0x007b, B:32:0x0085, B:21:0x0054, B:33:0x008c), top: B:45:0x0034 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0065 -> B:25:0x0068). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object indexOf(ReceiveChannel receiveChannel, Object obj, Continuation continuation) {
        C32241 c32241;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator it;
        Ref.IntRef intRef;
        Object obj2;
        Object objHasNext;
        if (continuation instanceof C32241) {
            c32241 = (C32241) continuation;
            if ((c32241.label & Integer.MIN_VALUE) != 0) {
                c32241.label -= Integer.MIN_VALUE;
            } else {
                c32241 = new C32241(continuation);
            }
        }
        Object obj3 = c32241.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32241.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj3);
            Ref.IntRef intRef2 = new Ref.IntRef();
            try {
                receiveChannel2 = receiveChannel;
                it = receiveChannel.iterator();
                intRef = intRef2;
                obj2 = obj;
                c32241.L$0 = obj2;
                c32241.L$1 = intRef;
                c32241.L$2 = receiveChannel2;
                c32241.L$3 = it;
                c32241.label = 1;
                objHasNext = it.hasNext(c32241);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32241.L$3;
            receiveChannel2 = (ReceiveChannel) c32241.L$2;
            intRef = (Ref.IntRef) c32241.L$1;
            Object obj4 = c32241.L$0;
            try {
                ResultKt.throwOnFailure(obj3);
                if (((Boolean) obj3).booleanValue()) {
                    if (Intrinsics.areEqual(obj4, it.next())) {
                        Integer numBoxInt = Boxing.boxInt(intRef.element);
                        ChannelsKt.cancelConsumed(receiveChannel2, null);
                        return numBoxInt;
                    }
                    intRef.element++;
                    obj2 = obj4;
                    c32241.L$0 = obj2;
                    c32241.L$1 = intRef;
                    c32241.L$2 = receiveChannel2;
                    c32241.L$3 = it;
                    c32241.label = 1;
                    objHasNext = it.hasNext(c32241);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    obj4 = obj2;
                    obj3 = objHasNext;
                    if (((Boolean) obj3).booleanValue()) {
                    }
                } else {
                    Unit unit = Unit.INSTANCE;
                    ChannelsKt.cancelConsumed(receiveChannel2, null);
                    return Boxing.boxInt(-1);
                }
            } catch (Throwable th3) {
                th = th3;
            }
        }
        try {
            throw th;
        } catch (Throwable th4) {
            ChannelsKt.cancelConsumed(receiveChannel2, th);
            throw th4;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x0086 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0087  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0093 A[Catch: all -> 0x0037, TRY_LEAVE, TryCatch #1 {all -> 0x0037, blocks: (B:13:0x0033, B:37:0x008b, B:39:0x0093), top: B:54:0x0033 }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0099  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:36:0x0087 -> B:37:0x008b). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object last(ReceiveChannel receiveChannel, Continuation continuation) {
        C32251 c32251;
        ReceiveChannel receiveChannel2;
        ChannelIterator channelIterator;
        Object next;
        ChannelIterator channelIterator2;
        Object objHasNext;
        if (continuation instanceof C32251) {
            c32251 = (C32251) continuation;
            if ((c32251.label & Integer.MIN_VALUE) != 0) {
                c32251.label -= Integer.MIN_VALUE;
            } else {
                c32251 = new C32251(continuation);
            }
        }
        Object obj = c32251.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32251.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32251.L$0 = receiveChannel;
                c32251.L$1 = it;
                c32251.label = 1;
                Object objHasNext2 = it.hasNext(c32251);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj = objHasNext2;
            } catch (Throwable th) {
                receiveChannel2 = receiveChannel;
                th = th;
                throw th;
            }
        } else if (i == 1) {
            channelIterator = (ChannelIterator) c32251.L$1;
            receiveChannel2 = (ReceiveChannel) c32251.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } else if (i == 2) {
            Object obj2 = c32251.L$2;
            channelIterator2 = (ChannelIterator) c32251.L$1;
            ReceiveChannel receiveChannel3 = (ReceiveChannel) c32251.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                if (!((Boolean) obj).booleanValue()) {
                    next = channelIterator2.next();
                    receiveChannel = receiveChannel3;
                    c32251.L$0 = receiveChannel;
                    c32251.L$1 = channelIterator2;
                    c32251.L$2 = next;
                    c32251.label = 2;
                    objHasNext = channelIterator2.hasNext(c32251);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    receiveChannel3 = receiveChannel;
                    obj2 = next;
                    obj = objHasNext;
                    if (!((Boolean) obj).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel3, null);
                        return obj2;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                receiveChannel2 = receiveChannel3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        } else {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        if (!((Boolean) obj).booleanValue()) {
            throw new NoSuchElementException("ReceiveChannel is empty.");
        }
        next = channelIterator.next();
        ReceiveChannel receiveChannel4 = receiveChannel2;
        channelIterator2 = channelIterator;
        receiveChannel = receiveChannel4;
        c32251.L$0 = receiveChannel;
        c32251.L$1 = channelIterator2;
        c32251.L$2 = next;
        c32251.label = 2;
        objHasNext = channelIterator2.hasNext(c32251);
        if (objHasNext != coroutine_suspended) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0072 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x007e A[Catch: all -> 0x003c, TryCatch #2 {all -> 0x003c, blocks: (B:12:0x0038, B:25:0x0076, B:27:0x007e, B:29:0x0088, B:30:0x008c, B:21:0x0060, B:31:0x0093), top: B:45:0x0038 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0093 A[Catch: all -> 0x003c, TRY_LEAVE, TryCatch #2 {all -> 0x003c, blocks: (B:12:0x0038, B:25:0x0076, B:27:0x007e, B:29:0x0088, B:30:0x008c, B:21:0x0060, B:31:0x0093), top: B:45:0x0038 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0073 -> B:25:0x0076). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object lastIndexOf(ReceiveChannel receiveChannel, Object obj, Continuation continuation) {
        C32261 c32261;
        Ref.IntRef intRef;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator it;
        Ref.IntRef intRef2;
        Object obj2;
        Object objHasNext;
        if (continuation instanceof C32261) {
            c32261 = (C32261) continuation;
            if ((c32261.label & Integer.MIN_VALUE) != 0) {
                c32261.label -= Integer.MIN_VALUE;
            } else {
                c32261 = new C32261(continuation);
            }
        }
        Object obj3 = c32261.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32261.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj3);
            Ref.IntRef intRef3 = new Ref.IntRef();
            intRef3.element = -1;
            intRef = new Ref.IntRef();
            try {
                receiveChannel2 = receiveChannel;
                it = receiveChannel.iterator();
                intRef2 = intRef3;
                obj2 = obj;
                c32261.L$0 = obj2;
                c32261.L$1 = intRef2;
                c32261.L$2 = intRef;
                c32261.L$3 = receiveChannel2;
                c32261.L$4 = it;
                c32261.label = 1;
                objHasNext = it.hasNext(c32261);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32261.L$4;
            receiveChannel2 = (ReceiveChannel) c32261.L$3;
            intRef = (Ref.IntRef) c32261.L$2;
            intRef2 = (Ref.IntRef) c32261.L$1;
            Object obj4 = c32261.L$0;
            try {
                ResultKt.throwOnFailure(obj3);
                if (((Boolean) obj3).booleanValue()) {
                    if (Intrinsics.areEqual(obj4, it.next())) {
                        intRef2.element = intRef.element;
                    }
                    intRef.element++;
                    obj2 = obj4;
                    c32261.L$0 = obj2;
                    c32261.L$1 = intRef2;
                    c32261.L$2 = intRef;
                    c32261.L$3 = receiveChannel2;
                    c32261.L$4 = it;
                    c32261.label = 1;
                    objHasNext = it.hasNext(c32261);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    obj4 = obj2;
                    obj3 = objHasNext;
                    if (((Boolean) obj3).booleanValue()) {
                    }
                } else {
                    Unit unit = Unit.INSTANCE;
                    ChannelsKt.cancelConsumed(receiveChannel2, null);
                    return Boxing.boxInt(intRef2.element);
                }
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x008b A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0098 A[Catch: all -> 0x0038, TRY_LEAVE, TryCatch #3 {all -> 0x0038, blocks: (B:13:0x0034, B:39:0x0090, B:41:0x0098), top: B:58:0x0034 }] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x009e  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:38:0x008c -> B:39:0x0090). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object lastOrNull(ReceiveChannel receiveChannel, Continuation continuation) {
        C32271 c32271;
        ReceiveChannel receiveChannel2;
        ChannelIterator channelIterator;
        Object next;
        ChannelIterator channelIterator2;
        Object objHasNext;
        if (continuation instanceof C32271) {
            c32271 = (C32271) continuation;
            if ((c32271.label & Integer.MIN_VALUE) != 0) {
                c32271.label -= Integer.MIN_VALUE;
            } else {
                c32271 = new C32271(continuation);
            }
        }
        Object obj = c32271.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32271.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32271.L$0 = receiveChannel;
                c32271.L$1 = it;
                c32271.label = 1;
                Object objHasNext2 = it.hasNext(c32271);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj = objHasNext2;
            } catch (Throwable th) {
                receiveChannel2 = receiveChannel;
                th = th;
                throw th;
            }
        } else if (i == 1) {
            channelIterator = (ChannelIterator) c32271.L$1;
            receiveChannel2 = (ReceiveChannel) c32271.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } else {
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Object obj2 = c32271.L$2;
            channelIterator2 = (ChannelIterator) c32271.L$1;
            ReceiveChannel receiveChannel3 = (ReceiveChannel) c32271.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                if (!((Boolean) obj).booleanValue()) {
                    next = channelIterator2.next();
                    receiveChannel = receiveChannel3;
                    c32271.L$0 = receiveChannel;
                    c32271.L$1 = channelIterator2;
                    c32271.L$2 = next;
                    c32271.label = 2;
                    objHasNext = channelIterator2.hasNext(c32271);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    receiveChannel3 = receiveChannel;
                    obj2 = next;
                    obj = objHasNext;
                    if (!((Boolean) obj).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel3, null);
                        return obj2;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                receiveChannel2 = receiveChannel3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
        if (!((Boolean) obj).booleanValue()) {
            ChannelsKt.cancelConsumed(receiveChannel2, null);
            return null;
        }
        next = channelIterator.next();
        ReceiveChannel receiveChannel4 = receiveChannel2;
        channelIterator2 = channelIterator;
        receiveChannel = receiveChannel4;
        c32271.L$0 = receiveChannel;
        c32271.L$1 = channelIterator2;
        c32271.L$2 = next;
        c32271.label = 2;
        objHasNext = channelIterator2.hasNext(c32271);
        if (objHasNext != coroutine_suspended) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x006d A[Catch: all -> 0x004b, TRY_LEAVE, TryCatch #2 {all -> 0x004b, blocks: (B:20:0x0047, B:29:0x0065, B:31:0x006d, B:41:0x0097, B:42:0x009e), top: B:53:0x0047 }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0097 A[Catch: all -> 0x004b, TRY_ENTER, TryCatch #2 {all -> 0x004b, blocks: (B:20:0x0047, B:29:0x0065, B:31:0x006d, B:41:0x0097, B:42:0x009e), top: B:53:0x0047 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object single(ReceiveChannel receiveChannel, Continuation continuation) {
        C32341 c32341;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator channelIterator;
        ReceiveChannel receiveChannel3;
        Object obj;
        if (continuation instanceof C32341) {
            c32341 = (C32341) continuation;
            if ((c32341.label & Integer.MIN_VALUE) != 0) {
                c32341.label -= Integer.MIN_VALUE;
            } else {
                c32341 = new C32341(continuation);
            }
        }
        Object obj2 = c32341.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32341.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32341.L$0 = receiveChannel;
                c32341.L$1 = it;
                c32341.label = 1;
                Object objHasNext = it.hasNext(c32341);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj2 = objHasNext;
                if (((Boolean) obj2).booleanValue()) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else if (i == 1) {
            channelIterator = (ChannelIterator) c32341.L$1;
            receiveChannel2 = (ReceiveChannel) c32341.L$0;
            try {
                ResultKt.throwOnFailure(obj2);
                if (((Boolean) obj2).booleanValue()) {
                    throw new NoSuchElementException("ReceiveChannel is empty.");
                }
                Object next = channelIterator.next();
                c32341.L$0 = receiveChannel2;
                c32341.L$1 = next;
                c32341.label = 2;
                Object objHasNext2 = channelIterator.hasNext(c32341);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel3 = receiveChannel2;
                obj2 = objHasNext2;
                obj = next;
            } catch (Throwable th3) {
                th = th3;
                throw th;
            }
        } else if (i == 2) {
            obj = c32341.L$1;
            receiveChannel3 = (ReceiveChannel) c32341.L$0;
            try {
                ResultKt.throwOnFailure(obj2);
            } catch (Throwable th4) {
                th = th4;
                receiveChannel2 = receiveChannel3;
                try {
                    throw th;
                } catch (Throwable th5) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th5;
                }
            }
        } else {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        if (((Boolean) obj2).booleanValue()) {
            throw new IllegalArgumentException("ReceiveChannel has more than one element.");
        }
        ChannelsKt.cancelConsumed(receiveChannel3, null);
        return obj;
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object singleOrNull(ReceiveChannel receiveChannel, Continuation continuation) {
        C32351 c32351;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator channelIterator;
        ReceiveChannel receiveChannel3;
        Object obj;
        if (continuation instanceof C32351) {
            c32351 = (C32351) continuation;
            if ((c32351.label & Integer.MIN_VALUE) != 0) {
                c32351.label -= Integer.MIN_VALUE;
            } else {
                c32351 = new C32351(continuation);
            }
        }
        Object obj2 = c32351.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32351.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj2);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32351.L$0 = receiveChannel;
                c32351.L$1 = it;
                c32351.label = 1;
                Object objHasNext = it.hasNext(c32351);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj2 = objHasNext;
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                obj = c32351.L$1;
                receiveChannel3 = (ReceiveChannel) c32351.L$0;
                try {
                    ResultKt.throwOnFailure(obj2);
                    if (((Boolean) obj2).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel3, null);
                        return obj;
                    }
                    ChannelsKt.cancelConsumed(receiveChannel3, null);
                    return null;
                } catch (Throwable th3) {
                    th = th3;
                    receiveChannel2 = receiveChannel3;
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        ChannelsKt.cancelConsumed(receiveChannel2, th);
                        throw th4;
                    }
                }
            }
            channelIterator = (ChannelIterator) c32351.L$1;
            receiveChannel2 = (ReceiveChannel) c32351.L$0;
            try {
                ResultKt.throwOnFailure(obj2);
            } catch (Throwable th5) {
                th = th5;
                throw th;
            }
        }
        if (!((Boolean) obj2).booleanValue()) {
            ChannelsKt.cancelConsumed(receiveChannel2, null);
            return null;
        }
        Object next = channelIterator.next();
        c32351.L$0 = receiveChannel2;
        c32351.L$1 = next;
        c32351.label = 2;
        Object objHasNext2 = channelIterator.hasNext(c32351);
        if (objHasNext2 == coroutine_suspended) {
            return coroutine_suspended;
        }
        receiveChannel3 = receiveChannel2;
        obj2 = objHasNext2;
        obj = next;
        if (((Boolean) obj2).booleanValue()) {
        }
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$drop$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$drop$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 2}, m7542l = {164, Opcodes.RET, 170}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "remaining", "$this$produce", "$this$produce"}, m7545s = {"L$0", "I$0", "L$0", "L$0"})
    static final class C32111<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {

        /* JADX INFO: renamed from: $n */
        final /* synthetic */ int f7295$n;
        final /* synthetic */ ReceiveChannel<E> $this_drop;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32111(int i, ReceiveChannel<? extends E> receiveChannel, Continuation<? super C32111> continuation) {
            super(2, continuation);
            this.f7295$n = i;
            this.$this_drop = receiveChannel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32111 c32111 = new C32111(this.f7295$n, this.$this_drop, continuation);
            c32111.L$0 = obj;
            return c32111;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32111) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:21:0x0079 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:22:0x007a  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x0089  */
        /* JADX WARN: Removed duplicated region for block: B:34:0x00b1 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:35:0x00b2  */
        /* JADX WARN: Removed duplicated region for block: B:38:0x00bd  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x00d3  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x007a -> B:23:0x0081). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:41:0x00d1 -> B:32:0x00a2). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ProducerScope producerScope;
            int i;
            Object obj2;
            C32111<E> c32111;
            ChannelIterator<E> it;
            ProducerScope producerScope2;
            C32111<E> c321112;
            ChannelIterator<E> it2;
            Object objHasNext;
            ProducerScope producerScope3;
            Object objHasNext2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                producerScope = (ProducerScope) this.L$0;
                i = this.f7295$n;
                if (!(i >= 0)) {
                    throw new IllegalArgumentException(("Requested element count " + i + " is less than zero.").toString());
                }
                if (i > 0) {
                    it = this.$this_drop.iterator();
                    producerScope2 = producerScope;
                    c321112 = this;
                    c321112.L$0 = producerScope2;
                    c321112.L$1 = it;
                    c321112.I$0 = i;
                    c321112.label = 1;
                    objHasNext = it.hasNext(c321112);
                    if (objHasNext != coroutine_suspended) {
                    }
                } else {
                    obj2 = coroutine_suspended;
                    c32111 = this;
                    it2 = c32111.$this_drop.iterator();
                    c32111.L$0 = producerScope;
                    c32111.L$1 = it2;
                    c32111.label = 2;
                    objHasNext2 = it2.hasNext(c32111);
                    if (objHasNext2 != obj2) {
                    }
                }
            } else if (i2 == 1) {
                int i3 = this.I$0;
                ChannelIterator<E> channelIterator = (ChannelIterator) this.L$1;
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope5 = producerScope4;
                ChannelIterator<E> channelIterator2 = channelIterator;
                int i4 = i3;
                obj2 = coroutine_suspended;
                c32111 = this;
                if (((Boolean) obj).booleanValue()) {
                    channelIterator2.next();
                    int i5 = i4 - 1;
                    if (i5 != 0) {
                        it = channelIterator2;
                        producerScope2 = producerScope5;
                        Object obj3 = obj2;
                        i = i5;
                        c321112 = c32111;
                        coroutine_suspended = obj3;
                        c321112.L$0 = producerScope2;
                        c321112.L$1 = it;
                        c321112.I$0 = i;
                        c321112.label = 1;
                        objHasNext = it.hasNext(c321112);
                        if (objHasNext != coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        Object obj4 = coroutine_suspended;
                        c32111 = c321112;
                        obj = objHasNext;
                        producerScope5 = producerScope2;
                        channelIterator2 = it;
                        i4 = i;
                        obj2 = obj4;
                        if (((Boolean) obj).booleanValue()) {
                        }
                    }
                }
                producerScope = producerScope5;
                it2 = c32111.$this_drop.iterator();
                c32111.L$0 = producerScope;
                c32111.L$1 = it2;
                c32111.label = 2;
                objHasNext2 = it2.hasNext(c32111);
                if (objHasNext2 != obj2) {
                }
            } else if (i2 == 2) {
                ChannelIterator<E> channelIterator3 = (ChannelIterator) this.L$1;
                ProducerScope producerScope6 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope3 = producerScope6;
                it2 = channelIterator3;
                obj2 = coroutine_suspended;
                c32111 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i2 == 3) {
                ChannelIterator<E> channelIterator4 = (ChannelIterator) this.L$1;
                ProducerScope producerScope7 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope = producerScope7;
                it2 = channelIterator4;
                obj2 = coroutine_suspended;
                c32111 = this;
                c32111.L$0 = producerScope;
                c32111.L$1 = it2;
                c32111.label = 2;
                objHasNext2 = it2.hasNext(c32111);
                if (objHasNext2 != obj2) {
                    return obj2;
                }
                producerScope3 = producerScope;
                obj = objHasNext2;
                if (!((Boolean) obj).booleanValue()) {
                    c32111.L$0 = producerScope3;
                    c32111.L$1 = it2;
                    c32111.label = 3;
                    if (producerScope3.send(it2.next(), c32111) == obj2) {
                        return obj2;
                    }
                    producerScope = producerScope3;
                    c32111.L$0 = producerScope;
                    c32111.L$1 = it2;
                    c32111.label = 2;
                    objHasNext2 = it2.hasNext(c32111);
                    if (objHasNext2 != obj2) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public static /* synthetic */ ReceiveChannel drop$default(ReceiveChannel receiveChannel, int i, CoroutineContext coroutineContext, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return drop(receiveChannel, i, coroutineContext);
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel drop(ReceiveChannel receiveChannel, int i, CoroutineContext coroutineContext) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32111(i, receiveChannel, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel dropWhile$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return dropWhile(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$dropWhile$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$dropWhile$1", m7540f = "Deprecated.kt", m7541i = {0, 1, 1, 2, 3, 4}, m7542l = {Opcodes.PUTFIELD, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKESPECIAL, Opcodes.NEW, Opcodes.NEWARRAY}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "$this$produce", "e", "$this$produce", "$this$produce", "$this$produce"}, m7545s = {"L$0", "L$0", "L$2", "L$0", "L$0", "L$0"})
    static final class C32121<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function2<E, Continuation<? super Boolean>, Object> $predicate;
        final /* synthetic */ ReceiveChannel<E> $this_dropWhile;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32121(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super Boolean>, ? extends Object> function2, Continuation<? super C32121> continuation) {
            super(2, continuation);
            this.$this_dropWhile = receiveChannel;
            this.$predicate = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32121 c32121 = new C32121(this.$this_dropWhile, this.$predicate, continuation);
            c32121.L$0 = obj;
            return c32121;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32121) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:19:0x0091 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0092  */
        /* JADX WARN: Removed duplicated region for block: B:23:0x00a0  */
        /* JADX WARN: Removed duplicated region for block: B:29:0x00c1  */
        /* JADX WARN: Removed duplicated region for block: B:33:0x00d5  */
        /* JADX WARN: Removed duplicated region for block: B:37:0x00ef A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:38:0x00f0  */
        /* JADX WARN: Removed duplicated region for block: B:41:0x00fb  */
        /* JADX WARN: Removed duplicated region for block: B:45:0x0111  */
        /* JADX WARN: Type inference failed for: r10v2 */
        /* JADX WARN: Type inference failed for: r10v3, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Type inference failed for: r10v4 */
        /* JADX WARN: Type inference failed for: r10v5 */
        /* JADX WARN: Type inference failed for: r10v6 */
        /* JADX WARN: Type inference failed for: r10v7 */
        /* JADX WARN: Type inference failed for: r11v0 */
        /* JADX WARN: Type inference failed for: r8v0 */
        /* JADX WARN: Type inference failed for: r8v2, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r8v5 */
        /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r9v10, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r9v11 */
        /* JADX WARN: Type inference failed for: r9v15 */
        /* JADX WARN: Type inference failed for: r9v16 */
        /* JADX WARN: Type inference failed for: r9v17 */
        /* JADX WARN: Type inference failed for: r9v18 */
        /* JADX WARN: Type inference failed for: r9v19 */
        /* JADX WARN: Type inference failed for: r9v20 */
        /* JADX WARN: Type inference failed for: r9v5 */
        /* JADX WARN: Type inference failed for: r9v7 */
        /* JADX WARN: Type inference failed for: r9v8 */
        /* JADX WARN: Type inference failed for: r9v9, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x00b5 -> B:27:0x00b9). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:44:0x010f -> B:35:0x00e0). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ChannelIterator<E> it;
            ?? r8;
            C32121<E> c32121;
            ?? r9;
            ChannelIterator<E> channelIterator;
            Object obj2;
            C32121<E> c321212;
            Object objHasNext;
            ?? r92;
            ChannelIterator<E> it2;
            ?? r10;
            ?? r93;
            ChannelIterator<E> channelIterator2;
            ?? r94;
            Object objHasNext2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope = (ProducerScope) this.L$0;
                it = this.$this_dropWhile.iterator();
                r8 = producerScope;
                c32121 = this;
                c32121.L$0 = r8;
                c32121.L$1 = it;
                c32121.L$2 = null;
                c32121.label = 1;
                objHasNext = it.hasNext(c32121);
                if (objHasNext != coroutine_suspended) {
                }
            } else if (i == 1) {
                ChannelIterator<E> channelIterator3 = (ChannelIterator) this.L$1;
                ProducerScope producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r9 = producerScope2;
                channelIterator = channelIterator3;
                obj2 = coroutine_suspended;
                c321212 = this;
                r92 = r9;
                if (((Boolean) obj).booleanValue()) {
                }
                it2 = c321212.$this_dropWhile.iterator();
                r94 = r92;
                c321212.L$0 = r94;
                c321212.L$1 = it2;
                c321212.label = 4;
                objHasNext2 = it2.hasNext(c321212);
                if (objHasNext2 != obj2) {
                }
            } else if (i == 2) {
                Object obj3 = this.L$2;
                channelIterator = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                ?? r102 = producerScope3;
                Object obj4 = obj3;
                obj2 = coroutine_suspended;
                c321212 = this;
                if (((Boolean) obj).booleanValue()) {
                    c321212.L$0 = r102;
                    c321212.L$1 = null;
                    c321212.L$2 = null;
                    c321212.label = 3;
                    Object objSend = r102.send(obj4, c321212);
                    r10 = r102;
                    if (objSend == obj2) {
                        return obj2;
                    }
                    r92 = r10;
                    it2 = c321212.$this_dropWhile.iterator();
                    r94 = r92;
                    c321212.L$0 = r94;
                    c321212.L$1 = it2;
                    c321212.label = 4;
                    objHasNext2 = it2.hasNext(c321212);
                    if (objHasNext2 != obj2) {
                    }
                } else {
                    c32121 = c321212;
                    coroutine_suspended = obj2;
                    it = channelIterator;
                    r8 = r102;
                    c32121.L$0 = r8;
                    c32121.L$1 = it;
                    c32121.L$2 = null;
                    c32121.label = 1;
                    objHasNext = it.hasNext(c32121);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    Object obj5 = coroutine_suspended;
                    c321212 = c32121;
                    obj = objHasNext;
                    r9 = r8;
                    channelIterator = it;
                    obj2 = obj5;
                    r92 = r9;
                    if (((Boolean) obj).booleanValue()) {
                        E next = channelIterator.next();
                        Function2<E, Continuation<? super Boolean>, Object> function2 = c321212.$predicate;
                        c321212.L$0 = r9;
                        c321212.L$1 = channelIterator;
                        c321212.L$2 = next;
                        c321212.label = 2;
                        Object objInvoke = function2.invoke(next, c321212);
                        if (objInvoke == obj2) {
                            return obj2;
                        }
                        ?? r11 = r9;
                        obj4 = next;
                        obj = objInvoke;
                        r102 = r11;
                        if (((Boolean) obj).booleanValue()) {
                        }
                    }
                    it2 = c321212.$this_dropWhile.iterator();
                    r94 = r92;
                    c321212.L$0 = r94;
                    c321212.L$1 = it2;
                    c321212.label = 4;
                    objHasNext2 = it2.hasNext(c321212);
                    if (objHasNext2 != obj2) {
                    }
                }
            } else if (i == 3) {
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r10 = producerScope4;
                obj2 = coroutine_suspended;
                c321212 = this;
                r92 = r10;
                it2 = c321212.$this_dropWhile.iterator();
                r94 = r92;
                c321212.L$0 = r94;
                c321212.L$1 = it2;
                c321212.label = 4;
                objHasNext2 = it2.hasNext(c321212);
                if (objHasNext2 != obj2) {
                }
            } else if (i == 4) {
                ChannelIterator<E> channelIterator4 = (ChannelIterator) this.L$1;
                ProducerScope producerScope5 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r93 = producerScope5;
                channelIterator2 = channelIterator4;
                obj2 = coroutine_suspended;
                c321212 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i == 5) {
                ChannelIterator<E> channelIterator5 = (ChannelIterator) this.L$1;
                ProducerScope producerScope6 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                it2 = channelIterator5;
                r94 = producerScope6;
                obj2 = coroutine_suspended;
                c321212 = this;
                c321212.L$0 = r94;
                c321212.L$1 = it2;
                c321212.label = 4;
                objHasNext2 = it2.hasNext(c321212);
                if (objHasNext2 != obj2) {
                    return obj2;
                }
                channelIterator2 = it2;
                obj = objHasNext2;
                r93 = r94;
                if (!((Boolean) obj).booleanValue()) {
                    c321212.L$0 = r93;
                    c321212.L$1 = channelIterator2;
                    c321212.label = 5;
                    if (r93.send(channelIterator2.next(), c321212) == obj2) {
                        return obj2;
                    }
                    it2 = channelIterator2;
                    r94 = r93;
                    c321212.L$0 = r94;
                    c321212.L$1 = it2;
                    c321212.label = 4;
                    objHasNext2 = it2.hasNext(c321212);
                    if (objHasNext2 != obj2) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel dropWhile(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32121(receiveChannel, function2, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel filter$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return ChannelsKt.filter(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filter$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filter$1", m7540f = "Deprecated.kt", m7541i = {0, 1, 1, 2}, m7542l = {Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.IFNONNULL}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "$this$produce", "e", "$this$produce"}, m7545s = {"L$0", "L$0", "L$2", "L$0"})
    static final class C32151<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function2<E, Continuation<? super Boolean>, Object> $predicate;
        final /* synthetic */ ReceiveChannel<E> $this_filter;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32151(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super Boolean>, ? extends Object> function2, Continuation<? super C32151> continuation) {
            super(2, continuation);
            this.$this_filter = receiveChannel;
            this.$predicate = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32151 c32151 = new C32151(this.$this_filter, this.$predicate, continuation);
            c32151.L$0 = obj;
            return c32151;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32151) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:32:0x0058, code lost:
        
            r11 = r0;
            r0 = r1;
            r1 = r6;
            r6 = r8;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:16:0x0069 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:17:0x006a  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0078  */
        /* JADX WARN: Removed duplicated region for block: B:26:0x0099  */
        /* JADX WARN: Removed duplicated region for block: B:29:0x00ab  */
        /* JADX WARN: Removed duplicated region for block: B:30:0x00b0  */
        /* JADX WARN: Type inference failed for: r6v0 */
        /* JADX WARN: Type inference failed for: r6v15 */
        /* JADX WARN: Type inference failed for: r6v2 */
        /* JADX WARN: Type inference failed for: r6v3 */
        /* JADX WARN: Type inference failed for: r6v5, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r6v7 */
        /* JADX WARN: Type inference failed for: r7v1, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v6 */
        /* JADX WARN: Type inference failed for: r7v7 */
        /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Type inference failed for: r8v3 */
        /* JADX WARN: Type inference failed for: r8v4 */
        /* JADX WARN: Type inference failed for: r9v0 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ChannelIterator<E> it;
            ?? r6;
            ChannelIterator<E> channelIterator;
            Object obj2;
            C32151<E> c32151;
            C32151<E> c321512;
            ?? r7;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope = (ProducerScope) this.L$0;
                it = this.$this_filter.iterator();
                r6 = producerScope;
            } else if (i == 1) {
                ChannelIterator<E> channelIterator2 = (ChannelIterator) this.L$1;
                ProducerScope producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r7 = producerScope2;
                channelIterator = channelIterator2;
                obj2 = coroutine_suspended;
                c32151 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i == 2) {
                Object obj3 = this.L$2;
                channelIterator = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                ?? r8 = producerScope3;
                Object obj4 = obj3;
                obj2 = coroutine_suspended;
                c32151 = this;
                if (!((Boolean) obj).booleanValue()) {
                    c32151.L$0 = r8;
                    c32151.L$1 = channelIterator;
                    c32151.L$2 = null;
                    c32151.label = 3;
                    if (r8.send(obj4, c32151) == obj2) {
                        return obj2;
                    }
                    c321512 = c32151;
                    coroutine_suspended = obj2;
                    it = channelIterator;
                    r6 = r8;
                }
                c321512.L$0 = r6;
                c321512.L$1 = it;
                c321512.L$2 = null;
                c321512.label = 1;
                objHasNext = it.hasNext(c321512);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj5 = coroutine_suspended;
                c32151 = c321512;
                obj = objHasNext;
                r7 = r6;
                channelIterator = it;
                obj2 = obj5;
                if (!((Boolean) obj).booleanValue()) {
                    E next = channelIterator.next();
                    Function2<E, Continuation<? super Boolean>, Object> function2 = c32151.$predicate;
                    c32151.L$0 = r7;
                    c32151.L$1 = channelIterator;
                    c32151.L$2 = next;
                    c32151.label = 2;
                    Object objInvoke = function2.invoke(next, c32151);
                    if (objInvoke == obj2) {
                        return obj2;
                    }
                    ?? r9 = r7;
                    obj4 = next;
                    obj = objInvoke;
                    r8 = r9;
                    if (!((Boolean) obj).booleanValue()) {
                    }
                    c321512.L$0 = r6;
                    c321512.L$1 = it;
                    c321512.L$2 = null;
                    c321512.label = 1;
                    objHasNext = it.hasNext(c321512);
                    if (objHasNext == coroutine_suspended) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i == 3) {
                it = (ChannelIterator) this.L$1;
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r6 = producerScope4;
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c321512 = this;
            c321512.L$0 = r6;
            c321512.L$1 = it;
            c321512.L$2 = null;
            c321512.label = 1;
            objHasNext = it.hasNext(c321512);
            if (objHasNext == coroutine_suspended) {
            }
        }
    }

    public static final <E> ReceiveChannel<E> filter(ReceiveChannel<? extends E> receiveChannel, CoroutineContext coroutineContext, Function2<? super E, ? super Continuation<? super Boolean>, ? extends Object> function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32151(receiveChannel, function2, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel filterIndexed$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function3 function3, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return filterIndexed(receiveChannel, coroutineContext, function3);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterIndexed$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterIndexed$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 1, 2, 2}, m7542l = {211, 212, 212}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "index", "$this$produce", "e", "index", "$this$produce", "index"}, m7545s = {"L$0", "I$0", "L$0", "L$2", "I$0", "L$0", "I$0"})
    static final class C32161<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function3<Integer, E, Continuation<? super Boolean>, Object> $predicate;
        final /* synthetic */ ReceiveChannel<E> $this_filterIndexed;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32161(ReceiveChannel<? extends E> receiveChannel, Function3<? super Integer, ? super E, ? super Continuation<? super Boolean>, ? extends Object> function3, Continuation<? super C32161> continuation) {
            super(2, continuation);
            this.$this_filterIndexed = receiveChannel;
            this.$predicate = function3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32161 c32161 = new C32161(this.$this_filterIndexed, this.$predicate, continuation);
            c32161.L$0 = obj;
            return c32161;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32161) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:33:0x0064, code lost:
        
            r13 = r0;
            r0 = r1;
            r7 = r8;
            r1 = r10;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0077 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:18:0x0078  */
        /* JADX WARN: Removed duplicated region for block: B:21:0x0087  */
        /* JADX WARN: Removed duplicated region for block: B:27:0x00b0  */
        /* JADX WARN: Removed duplicated region for block: B:30:0x00c4  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x00c9  */
        /* JADX WARN: Type inference failed for: r7v0 */
        /* JADX WARN: Type inference failed for: r7v17 */
        /* JADX WARN: Type inference failed for: r7v2 */
        /* JADX WARN: Type inference failed for: r7v3 */
        /* JADX WARN: Type inference failed for: r7v6, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v8 */
        /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Type inference failed for: r8v1, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r8v10 */
        /* JADX WARN: Type inference failed for: r8v5 */
        /* JADX WARN: Type inference failed for: r8v6 */
        /* JADX WARN: Type inference failed for: r8v9 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ?? r7;
            ChannelIterator<E> it;
            int i;
            Object obj2;
            C32161<E> c32161;
            C32161<E> c321612;
            ?? r8;
            ChannelIterator<E> channelIterator;
            int i2;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i3 = this.label;
            if (i3 == 0) {
                ResultKt.throwOnFailure(obj);
                r7 = (ProducerScope) this.L$0;
                it = this.$this_filterIndexed.iterator();
                i = 0;
            } else if (i3 == 1) {
                int i4 = this.I$0;
                ChannelIterator<E> channelIterator2 = (ChannelIterator) this.L$1;
                ProducerScope producerScope = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r8 = producerScope;
                channelIterator = channelIterator2;
                i2 = i4;
                obj2 = coroutine_suspended;
                c32161 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i3 == 2) {
                int i5 = this.I$0;
                Object obj3 = this.L$2;
                ChannelIterator<E> channelIterator3 = (ChannelIterator) this.L$1;
                ProducerScope producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                int i6 = i5;
                obj2 = coroutine_suspended;
                c32161 = this;
                ChannelIterator<E> channelIterator4 = channelIterator3;
                Object obj4 = obj3;
                ?? r82 = producerScope2;
                it = channelIterator4;
                if (!((Boolean) obj).booleanValue()) {
                    c32161.L$0 = r82;
                    c32161.L$1 = it;
                    c32161.L$2 = null;
                    c32161.I$0 = i6;
                    c32161.label = 3;
                    if (r82.send(obj4, c32161) == obj2) {
                        return obj2;
                    }
                    c321612 = c32161;
                    coroutine_suspended = obj2;
                    r7 = r82;
                    i = i6;
                }
                c321612.L$0 = r7;
                c321612.L$1 = it;
                c321612.L$2 = null;
                c321612.I$0 = i;
                c321612.label = 1;
                objHasNext = it.hasNext(c321612);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj5 = coroutine_suspended;
                c32161 = c321612;
                obj = objHasNext;
                r8 = r7;
                channelIterator = it;
                i2 = i;
                obj2 = obj5;
                if (!((Boolean) obj).booleanValue()) {
                    E next = channelIterator.next();
                    Function3<Integer, E, Continuation<? super Boolean>, Object> function3 = c32161.$predicate;
                    i6 = i2 + 1;
                    Integer numBoxInt = Boxing.boxInt(i2);
                    c32161.L$0 = r8;
                    c32161.L$1 = channelIterator;
                    c32161.L$2 = next;
                    c32161.I$0 = i6;
                    c32161.label = 2;
                    Object objInvoke = function3.invoke(numBoxInt, next, c32161);
                    if (objInvoke == obj2) {
                        return obj2;
                    }
                    channelIterator4 = channelIterator;
                    obj4 = next;
                    obj = objInvoke;
                    r82 = r8;
                    it = channelIterator4;
                    if (!((Boolean) obj).booleanValue()) {
                    }
                    c321612.L$0 = r7;
                    c321612.L$1 = it;
                    c321612.L$2 = null;
                    c321612.I$0 = i;
                    c321612.label = 1;
                    objHasNext = it.hasNext(c321612);
                    if (objHasNext == coroutine_suspended) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i3 == 3) {
                i = this.I$0;
                it = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r7 = producerScope3;
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c321612 = this;
            c321612.L$0 = r7;
            c321612.L$1 = it;
            c321612.L$2 = null;
            c321612.I$0 = i;
            c321612.label = 1;
            objHasNext = it.hasNext(c321612);
            if (objHasNext == coroutine_suspended) {
            }
        }
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel filterIndexed(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function3 function3) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32161(receiveChannel, function3, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel filterNot$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return filterNot(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNot$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u00002\u0006\u0010\u0001\u001a\u00028\u0000H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "it", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNot$1", m7540f = "Deprecated.kt", m7541i = {}, m7542l = {AMapEngineUtils.ARROW_LINE_OUTER_TEXTURE_ID}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C32171<E> extends SuspendLambda implements Function2<E, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Function2<E, Continuation<? super Boolean>, Object> $predicate;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32171(Function2<? super E, ? super Continuation<? super Boolean>, ? extends Object> function2, Continuation<? super C32171> continuation) {
            super(2, continuation);
            this.$predicate = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32171 c32171 = new C32171(this.$predicate, continuation);
            c32171.L$0 = obj;
            return c32171;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(E e, Continuation<? super Boolean> continuation) {
            return ((C32171) create(e, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
            jadx.core.utils.exceptions.JadxRuntimeException: Can't change immutable type java.lang.Object to kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNot$1<E> for r3v1 'this'  java.lang.Object
            	at jadx.core.dex.instructions.args.SSAVar.setType(SSAVar.java:114)
            	at jadx.core.dex.instructions.args.RegisterArg.setType(RegisterArg.java:52)
            	at jadx.core.dex.visitors.ModVisitor.removeCheckCast(ModVisitor.java:417)
            	at jadx.core.dex.visitors.ModVisitor.replaceStep(ModVisitor.java:152)
            	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:96)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r4) {
            /*
                r3 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r3.label
                r2 = 1
                if (r1 == 0) goto L17
                if (r1 != r2) goto Lf
                kotlin.ResultKt.throwOnFailure(r4)
                goto L27
            Lf:
                java.lang.IllegalStateException r4 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r4.<init>(r0)
                throw r4
            L17:
                kotlin.ResultKt.throwOnFailure(r4)
                java.lang.Object r4 = r3.L$0
                kotlin.jvm.functions.Function2<E, kotlin.coroutines.Continuation<? super java.lang.Boolean>, java.lang.Object> r1 = r3.$predicate
                r3.label = r2
                java.lang.Object r4 = r1.invoke(r4, r3)
                if (r4 != r0) goto L27
                return r0
            L27:
                java.lang.Boolean r4 = (java.lang.Boolean) r4
                boolean r4 = r4.booleanValue()
                r4 = r4 ^ r2
                java.lang.Boolean r4 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r4)
                return r4
            */
            throw new UnsupportedOperationException("Method not decompiled: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt.C32171.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel filterNot(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2) {
        return ChannelsKt.filter(receiveChannel, coroutineContext, new C32171(function2, null));
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNotNull$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\u0010\u0004\u001a\u00020\u0003\"\b\b\u0000\u0010\u0001*\u00020\u00002\b\u0010\u0002\u001a\u0004\u0018\u00018\u0000H\u008a@"}, m7526d2 = {"", ExifInterface.LONGITUDE_EAST, "it", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$filterNotNull$1", m7540f = "Deprecated.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C32181<E> extends SuspendLambda implements Function2<E, Continuation<? super Boolean>, Object> {
        /* synthetic */ Object L$0;
        int label;

        C32181(Continuation<? super C32181> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32181 c32181 = new C32181(continuation);
            c32181.L$0 = obj;
            return c32181;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(E e, Continuation<? super Boolean> continuation) {
            return ((C32181) create(e, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return Boxing.boxBoolean(this.L$0 != null);
        }
    }

    public static final <E> ReceiveChannel<E> filterNotNull(ReceiveChannel<? extends E> receiveChannel) {
        return filter$default(receiveChannel, null, new C32181(null), 1, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0059 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x005a  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0065 A[Catch: all -> 0x0036, TryCatch #0 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:29:0x006b, B:21:0x004b, B:31:0x0070), top: B:41:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0070 A[Catch: all -> 0x0036, TRY_LEAVE, TryCatch #0 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:29:0x006b, B:21:0x004b, B:31:0x0070), top: B:41:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x005a -> B:25:0x005d). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object filterNotNullTo(ReceiveChannel receiveChannel, Collection collection, Continuation continuation) {
        C32191 c32191;
        ReceiveChannel receiveChannel2;
        Throwable th;
        ChannelIterator it;
        Collection collection2;
        Object objHasNext;
        if (continuation instanceof C32191) {
            c32191 = (C32191) continuation;
            if ((c32191.label & Integer.MIN_VALUE) != 0) {
                c32191.label -= Integer.MIN_VALUE;
            } else {
                c32191 = new C32191(continuation);
            }
        }
        Object obj = c32191.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32191.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                receiveChannel2 = receiveChannel;
                it = receiveChannel.iterator();
                collection2 = collection;
                c32191.L$0 = collection2;
                c32191.L$1 = receiveChannel2;
                c32191.L$2 = it;
                c32191.label = 1;
                objHasNext = it.hasNext(c32191);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32191.L$2;
            receiveChannel2 = (ReceiveChannel) c32191.L$1;
            Collection collection3 = (Collection) c32191.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                if (!((Boolean) obj).booleanValue()) {
                    Unit unit = Unit.INSTANCE;
                    ChannelsKt.cancelConsumed(receiveChannel2, null);
                    return collection3;
                }
                Object next = it.next();
                if (next != null) {
                    collection3.add(next);
                }
                collection2 = collection3;
                c32191.L$0 = collection2;
                c32191.L$1 = receiveChannel2;
                c32191.L$2 = it;
                c32191.label = 1;
                objHasNext = it.hasNext(c32191);
                if (objHasNext != coroutine_suspended) {
                    return coroutine_suspended;
                }
                collection3 = collection2;
                obj = objHasNext;
                if (!((Boolean) obj).booleanValue()) {
                }
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:52:0x0063, code lost:
    
        r8 = r0;
        r0 = r1;
        r1 = r2;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:31:0x007e A[Catch: all -> 0x009e, TryCatch #2 {all -> 0x009e, blocks: (B:25:0x0063, B:29:0x0076, B:31:0x007e, B:33:0x0084, B:37:0x0097, B:24:0x005f), top: B:50:0x005f }] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0097 A[Catch: all -> 0x009e, TRY_LEAVE, TryCatch #2 {all -> 0x009e, blocks: (B:25:0x0063, B:29:0x0076, B:31:0x007e, B:33:0x0084, B:37:0x0097, B:24:0x005f), top: B:50:0x005f }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Type inference failed for: r7v0, types: [kotlinx.coroutines.channels.SendChannel] */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11, types: [java.lang.Object, kotlinx.coroutines.channels.SendChannel] */
    /* JADX WARN: Type inference failed for: r7v12, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8, types: [kotlinx.coroutines.channels.ReceiveChannel] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object filterNotNullTo(ReceiveChannel receiveChannel, SendChannel sendChannel, Continuation continuation) {
        C32203 c32203;
        C32203 c322032;
        ChannelIterator channelIterator;
        ChannelIterator it;
        if (continuation instanceof C32203) {
            c32203 = (C32203) continuation;
            if ((c32203.label & Integer.MIN_VALUE) != 0) {
                c32203.label -= Integer.MIN_VALUE;
            } else {
                c32203 = new C32203(continuation);
            }
        }
        Object obj = c32203.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32203.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                it = receiveChannel.iterator();
            } catch (Throwable th) {
                sendChannel = receiveChannel;
                th = th;
                throw th;
            }
        } else {
            try {
                if (i == 1) {
                    ChannelIterator channelIterator2 = (ChannelIterator) c32203.L$2;
                    ReceiveChannel receiveChannel2 = (ReceiveChannel) c32203.L$1;
                    SendChannel sendChannel2 = (SendChannel) c32203.L$0;
                    ResultKt.throwOnFailure(obj);
                    c322032 = c32203;
                    channelIterator = channelIterator2;
                    receiveChannel = receiveChannel2;
                    sendChannel = sendChannel2;
                    Object obj2 = coroutine_suspended;
                    C32203 c322033 = c322032;
                    if (!((Boolean) obj).booleanValue()) {
                        Unit unit = Unit.INSTANCE;
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return sendChannel;
                    }
                    Object next = channelIterator.next();
                    if (next != null) {
                        c322033.L$0 = sendChannel;
                        c322033.L$1 = receiveChannel;
                        c322033.L$2 = channelIterator;
                        c322033.label = 2;
                        if (sendChannel.send(next, c322033) == obj2) {
                            return obj2;
                        }
                        it = channelIterator;
                        c32203 = c322033;
                        coroutine_suspended = obj2;
                    }
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ChannelIterator channelIterator3 = (ChannelIterator) c32203.L$2;
                    ReceiveChannel receiveChannel3 = (ReceiveChannel) c32203.L$1;
                    SendChannel sendChannel3 = (SendChannel) c32203.L$0;
                    ResultKt.throwOnFailure(obj);
                    it = channelIterator3;
                    receiveChannel = receiveChannel3;
                    sendChannel = sendChannel3;
                }
            } catch (Throwable th2) {
                th = th2;
                try {
                    throw th;
                } catch (Throwable th3) {
                    ChannelsKt.cancelConsumed(sendChannel, th);
                    throw th3;
                }
            }
        }
        c32203.L$0 = sendChannel;
        c32203.L$1 = receiveChannel;
        c32203.L$2 = it;
        c32203.label = 1;
        Object objHasNext = it.hasNext(c32203);
        if (objHasNext == coroutine_suspended) {
            return coroutine_suspended;
        }
        c322032 = c32203;
        channelIterator = it;
        obj = objHasNext;
        sendChannel = sendChannel;
        Object obj22 = coroutine_suspended;
        C32203 c3220332 = c322032;
        if (!((Boolean) obj).booleanValue()) {
        }
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$take$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$take$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {254, 255}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "remaining", "$this$produce", "remaining"}, m7545s = {"L$0", "I$0", "L$0", "I$0"})
    static final class C32361<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {

        /* JADX INFO: renamed from: $n */
        final /* synthetic */ int f7296$n;
        final /* synthetic */ ReceiveChannel<E> $this_take;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32361(int i, ReceiveChannel<? extends E> receiveChannel, Continuation<? super C32361> continuation) {
            super(2, continuation);
            this.f7296$n = i;
            this.$this_take = receiveChannel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32361 c32361 = new C32361(this.f7296$n, this.$this_take, continuation);
            c32361.L$0 = obj;
            return c32361;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32361) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:21:0x0063 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:22:0x0064  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x0070  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x008c  */
        /* JADX WARN: Removed duplicated region for block: B:33:0x008f  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x0086 -> B:29:0x0088). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ProducerScope producerScope;
            int i;
            ChannelIterator<E> it;
            C32361<E> c32361;
            C32361<E> c323612;
            ProducerScope producerScope2;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                producerScope = (ProducerScope) this.L$0;
                i = this.f7296$n;
                if (i == 0) {
                    return Unit.INSTANCE;
                }
                if (!(i >= 0)) {
                    throw new IllegalArgumentException(("Requested element count " + i + " is less than zero.").toString());
                }
                it = this.$this_take.iterator();
                c32361 = this;
                c32361.L$0 = producerScope;
                c32361.L$1 = it;
                c32361.I$0 = i;
                c32361.label = 1;
                objHasNext = it.hasNext(c32361);
                if (objHasNext == coroutine_suspended) {
                }
            } else if (i2 == 1) {
                i = this.I$0;
                it = (ChannelIterator) this.L$1;
                producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                c323612 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i2 == 2) {
                i = this.I$0;
                it = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope = producerScope3;
                c32361 = this;
                i--;
                if (i == 0) {
                    return Unit.INSTANCE;
                }
                c32361.L$0 = producerScope;
                c32361.L$1 = it;
                c32361.I$0 = i;
                c32361.label = 1;
                objHasNext = it.hasNext(c32361);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
                C32361<E> c323613 = c32361;
                producerScope2 = producerScope;
                obj = objHasNext;
                c323612 = c323613;
                if (!((Boolean) obj).booleanValue()) {
                    c323612.L$0 = producerScope2;
                    c323612.L$1 = it;
                    c323612.I$0 = i;
                    c323612.label = 2;
                    if (producerScope2.send(it.next(), c323612) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    producerScope = producerScope2;
                    c32361 = c323612;
                    i--;
                    if (i == 0) {
                    }
                    c32361.L$0 = producerScope;
                    c32361.L$1 = it;
                    c32361.I$0 = i;
                    c32361.label = 1;
                    objHasNext = it.hasNext(c32361);
                    if (objHasNext == coroutine_suspended) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public static /* synthetic */ ReceiveChannel take$default(ReceiveChannel receiveChannel, int i, CoroutineContext coroutineContext, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return take(receiveChannel, i, coroutineContext);
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel take(ReceiveChannel receiveChannel, int i, CoroutineContext coroutineContext) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32361(i, receiveChannel, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel takeWhile$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return takeWhile(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$takeWhile$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\f\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0003\u001a\u00020\u0002\"\u0004\b\u0000\u0010\u0000*\b\u0012\u0004\u0012\u00028\u00000\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$takeWhile$1", m7540f = "Deprecated.kt", m7541i = {0, 1, 1, 2}, m7542l = {269, 270, 271}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "$this$produce", "e", "$this$produce"}, m7545s = {"L$0", "L$0", "L$2", "L$0"})
    static final class C32371<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function2<E, Continuation<? super Boolean>, Object> $predicate;
        final /* synthetic */ ReceiveChannel<E> $this_takeWhile;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32371(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super Boolean>, ? extends Object> function2, Continuation<? super C32371> continuation) {
            super(2, continuation);
            this.$this_takeWhile = receiveChannel;
            this.$predicate = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32371 c32371 = new C32371(this.$this_takeWhile, this.$predicate, continuation);
            c32371.L$0 = obj;
            return c32371;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32371) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:16:0x0067 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0068  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0076  */
        /* JADX WARN: Removed duplicated region for block: B:26:0x0098  */
        /* JADX WARN: Removed duplicated region for block: B:28:0x009b  */
        /* JADX WARN: Removed duplicated region for block: B:32:0x00b3  */
        /* JADX WARN: Type inference failed for: r5v17 */
        /* JADX WARN: Type inference failed for: r5v2 */
        /* JADX WARN: Type inference failed for: r5v5, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r6v1, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r6v6 */
        /* JADX WARN: Type inference failed for: r6v7 */
        /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Type inference failed for: r7v3 */
        /* JADX WARN: Type inference failed for: r7v4 */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x00ae -> B:14:0x0058). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ChannelIterator<E> it;
            ProducerScope producerScope;
            Object obj2;
            C32371<E> c32371;
            C32371<E> c323712;
            ?? r5;
            ?? r6;
            ChannelIterator<E> channelIterator;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope2 = (ProducerScope) this.L$0;
                it = this.$this_takeWhile.iterator();
                producerScope = producerScope2;
            } else if (i == 1) {
                ChannelIterator<E> channelIterator2 = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r6 = producerScope3;
                channelIterator = channelIterator2;
                obj2 = coroutine_suspended;
                c32371 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i == 2) {
                Object obj3 = this.L$2;
                ChannelIterator<E> channelIterator3 = (ChannelIterator) this.L$1;
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                ?? r7 = producerScope4;
                ChannelIterator<E> channelIterator4 = channelIterator3;
                Object obj4 = obj3;
                obj2 = coroutine_suspended;
                c32371 = this;
                if (((Boolean) obj).booleanValue()) {
                    return Unit.INSTANCE;
                }
                c32371.L$0 = r7;
                c32371.L$1 = channelIterator4;
                c32371.L$2 = null;
                c32371.label = 3;
                if (r7.send(obj4, c32371) == obj2) {
                    return obj2;
                }
                c323712 = c32371;
                coroutine_suspended = obj2;
                it = channelIterator4;
                r5 = r7;
                c323712.L$0 = r5;
                c323712.L$1 = it;
                c323712.label = 1;
                objHasNext = it.hasNext(c323712);
                if (objHasNext != coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj5 = coroutine_suspended;
                c32371 = c323712;
                obj = objHasNext;
                r6 = r5;
                channelIterator = it;
                obj2 = obj5;
                if (!((Boolean) obj).booleanValue()) {
                    E next = channelIterator.next();
                    Function2<E, Continuation<? super Boolean>, Object> function2 = c32371.$predicate;
                    c32371.L$0 = r6;
                    c32371.L$1 = channelIterator;
                    c32371.L$2 = next;
                    c32371.label = 2;
                    Object objInvoke = function2.invoke(next, c32371);
                    if (objInvoke == obj2) {
                        return obj2;
                    }
                    ChannelIterator<E> channelIterator5 = channelIterator;
                    obj4 = next;
                    obj = objInvoke;
                    r7 = r6;
                    channelIterator4 = channelIterator5;
                    if (((Boolean) obj).booleanValue()) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i == 3) {
                it = (ChannelIterator) this.L$1;
                ProducerScope producerScope5 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope = producerScope5;
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c323712 = this;
            r5 = producerScope;
            c323712.L$0 = r5;
            c323712.L$1 = it;
            c323712.label = 1;
            objHasNext = it.hasNext(c323712);
            if (objHasNext != coroutine_suspended) {
            }
        }
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel takeWhile(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32371(receiveChannel, function2, null), 6, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:26:0x006b A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x006c  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0079 A[Catch: all -> 0x0054, TryCatch #1 {all -> 0x0054, blocks: (B:13:0x0035, B:28:0x0071, B:30:0x0079, B:33:0x008c, B:18:0x0050), top: B:45:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x008c A[Catch: all -> 0x0054, TRY_LEAVE, TryCatch #1 {all -> 0x0054, blocks: (B:13:0x0035, B:28:0x0071, B:30:0x0079, B:33:0x008c, B:18:0x0050), top: B:45:0x0023 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object, kotlinx.coroutines.channels.SendChannel] */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r6v19 */
    /* JADX WARN: Type inference failed for: r7v0, types: [C extends kotlinx.coroutines.channels.SendChannel<? super E>] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v2, types: [kotlinx.coroutines.channels.ReceiveChannel] */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v23 */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v26 */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5, types: [java.lang.Object, kotlinx.coroutines.channels.ReceiveChannel] */
    /* JADX WARN: Type inference failed for: r7v6, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x0089 -> B:14:0x0038). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final <E, C extends SendChannel<? super E>> Object toChannel(ReceiveChannel<? extends E> receiveChannel, C c, Continuation<? super C> continuation) {
        C32381 c32381;
        ChannelIterator<? extends E> it;
        ChannelIterator<? extends E> channelIterator;
        ?? r2;
        ?? r7;
        Object objHasNext;
        if (continuation instanceof C32381) {
            c32381 = (C32381) continuation;
            if ((c32381.label & Integer.MIN_VALUE) != 0) {
                c32381.label -= Integer.MIN_VALUE;
            } else {
                c32381 = new C32381(continuation);
            }
        }
        Object obj = c32381.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32381.label;
        try {
        } catch (Throwable th) {
            th = th;
        }
        if (i != 0) {
            if (i == 1) {
                channelIterator = (ChannelIterator) c32381.L$2;
                boolean z = (C) ((ReceiveChannel) c32381.L$1);
                SendChannel sendChannel = (SendChannel) c32381.L$0;
                ResultKt.throwOnFailure(obj);
                r2 = sendChannel;
                c = z;
                if (!((Boolean) obj).booleanValue()) {
                }
                throw th;
            }
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            channelIterator = (ChannelIterator) c32381.L$2;
            boolean z2 = (C) ((ReceiveChannel) c32381.L$1);
            SendChannel sendChannel2 = (SendChannel) c32381.L$0;
            ResultKt.throwOnFailure(obj);
            ?? r22 = sendChannel2;
            ?? r72 = z2;
            it = channelIterator;
            receiveChannel = (ReceiveChannel<? extends E>) r72;
            r7 = (C) r22;
            c32381.L$0 = r7;
            c32381.L$1 = receiveChannel;
            c32381.L$2 = it;
            c32381.label = 1;
            objHasNext = it.hasNext(c32381);
            if (objHasNext == coroutine_suspended) {
                return coroutine_suspended;
            }
            ?? r5 = r7;
            boolean z3 = (C) receiveChannel;
            channelIterator = it;
            obj = objHasNext;
            r2 = r5;
            c = z3;
            if (!((Boolean) obj).booleanValue()) {
                E next = channelIterator.next();
                c32381.L$0 = r2;
                c32381.L$1 = (Object) c;
                c32381.L$2 = channelIterator;
                c32381.label = 2;
                Object objSend = r2.send(next, c32381);
                r22 = r2;
                r72 = c;
                if (objSend == coroutine_suspended) {
                    return coroutine_suspended;
                }
                it = channelIterator;
                receiveChannel = (ReceiveChannel<? extends E>) r72;
                r7 = (C) r22;
                c32381.L$0 = r7;
                c32381.L$1 = receiveChannel;
                c32381.L$2 = it;
                c32381.label = 1;
                objHasNext = it.hasNext(c32381);
                if (objHasNext == coroutine_suspended) {
                }
            } else {
                Unit unit = Unit.INSTANCE;
                ChannelsKt.cancelConsumed((ReceiveChannel) c, null);
                return r2;
            }
            try {
                throw th;
            } catch (Throwable th2) {
                ChannelsKt.cancelConsumed(c, th);
                throw th2;
            }
        }
        ResultKt.throwOnFailure(obj);
        try {
            it = receiveChannel.iterator();
            r7 = c;
            c32381.L$0 = r7;
            c32381.L$1 = receiveChannel;
            c32381.L$2 = it;
            c32381.label = 1;
            objHasNext = it.hasNext(c32381);
            if (objHasNext == coroutine_suspended) {
            }
        } catch (Throwable th3) {
            c = receiveChannel;
            th = th3;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0059 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x005a  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0065 A[Catch: all -> 0x0036, TryCatch #1 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:21:0x004b, B:28:0x006e), top: B:40:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x006e A[Catch: all -> 0x0036, TRY_LEAVE, TryCatch #1 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:21:0x004b, B:28:0x006e), top: B:40:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.lang.Object, java.util.Collection] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v5, types: [java.lang.Object] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x005a -> B:25:0x005d). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final <E, C extends Collection<? super E>> Object toCollection(ReceiveChannel<? extends E> receiveChannel, C c, Continuation<? super C> continuation) {
        C32391 c32391;
        ReceiveChannel<? extends E> receiveChannel2;
        Throwable th;
        ChannelIterator it;
        ?? r7;
        Object objHasNext;
        if (continuation instanceof C32391) {
            c32391 = (C32391) continuation;
            if ((c32391.label & Integer.MIN_VALUE) != 0) {
                c32391.label -= Integer.MIN_VALUE;
            } else {
                c32391 = new C32391(continuation);
            }
        }
        Object obj = c32391.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32391.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                receiveChannel2 = receiveChannel;
                it = receiveChannel.iterator();
                r7 = c;
                c32391.L$0 = r7;
                c32391.L$1 = receiveChannel2;
                c32391.L$2 = it;
                c32391.label = 1;
                objHasNext = it.hasNext(c32391);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32391.L$2;
            receiveChannel2 = (ReceiveChannel) c32391.L$1;
            Collection collection = (Collection) c32391.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                ?? r2 = collection;
                if (!((Boolean) obj).booleanValue()) {
                    r2.add(it.next());
                    r7 = r2;
                    c32391.L$0 = r7;
                    c32391.L$1 = receiveChannel2;
                    c32391.L$2 = it;
                    c32391.label = 1;
                    objHasNext = it.hasNext(c32391);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    r2 = r7;
                    obj = objHasNext;
                    if (!((Boolean) obj).booleanValue()) {
                        Unit unit = Unit.INSTANCE;
                        ChannelsKt.cancelConsumed(receiveChannel2, null);
                        return r2;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0059 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x005a  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0065 A[Catch: all -> 0x0036, TryCatch #1 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:21:0x004b, B:28:0x0078), top: B:40:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0078 A[Catch: all -> 0x0036, TRY_LEAVE, TryCatch #1 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x005d, B:27:0x0065, B:21:0x004b, B:28:0x0078), top: B:40:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v5, types: [java.lang.Object] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x005a -> B:25:0x005d). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final <K, V, M extends Map<? super K, ? super V>> Object toMap(ReceiveChannel<? extends Pair<? extends K, ? extends V>> receiveChannel, M m, Continuation<? super M> continuation) {
        C32402 c32402;
        ReceiveChannel<? extends Pair<? extends K, ? extends V>> receiveChannel2;
        Throwable th;
        ChannelIterator it;
        ?? r8;
        Object objHasNext;
        if (continuation instanceof C32402) {
            c32402 = (C32402) continuation;
            if ((c32402.label & Integer.MIN_VALUE) != 0) {
                c32402.label -= Integer.MIN_VALUE;
            } else {
                c32402 = new C32402(continuation);
            }
        }
        Object obj = c32402.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32402.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                receiveChannel2 = receiveChannel;
                it = receiveChannel.iterator();
                r8 = m;
                c32402.L$0 = r8;
                c32402.L$1 = receiveChannel2;
                c32402.L$2 = it;
                c32402.label = 1;
                objHasNext = it.hasNext(c32402);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32402.L$2;
            receiveChannel2 = (ReceiveChannel) c32402.L$1;
            Map map = (Map) c32402.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                ?? r2 = map;
                if (!((Boolean) obj).booleanValue()) {
                    Pair pair = (Pair) it.next();
                    r2.put(pair.getFirst(), pair.getSecond());
                    r8 = r2;
                    c32402.L$0 = r8;
                    c32402.L$1 = receiveChannel2;
                    c32402.L$2 = it;
                    c32402.label = 1;
                    objHasNext = it.hasNext(c32402);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    r2 = r8;
                    obj = objHasNext;
                    if (!((Boolean) obj).booleanValue()) {
                        Unit unit = Unit.INSTANCE;
                        ChannelsKt.cancelConsumed(receiveChannel2, null);
                        return r2;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
    }

    public static /* synthetic */ ReceiveChannel flatMap$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return flatMap(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [R] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$flatMap$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0004\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u0000\"\u0004\b\u0001\u0010\u0001*\b\u0012\u0004\u0012\u00028\u00010\u0002H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "R", "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$flatMap$1", m7540f = "Deprecated.kt", m7541i = {0, 1, 2}, m7542l = {321, 322, 322}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "$this$produce", "$this$produce"}, m7545s = {"L$0", "L$0", "L$0"})
    static final class C32231<R> extends SuspendLambda implements Function2<ProducerScope<? super R>, Continuation<? super Unit>, Object> {
        final /* synthetic */ ReceiveChannel<E> $this_flatMap;
        final /* synthetic */ Function2<E, Continuation<? super ReceiveChannel<? extends R>>, Object> $transform;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32231(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super ReceiveChannel<? extends R>>, ? extends Object> function2, Continuation<? super C32231> continuation) {
            super(2, continuation);
            this.$this_flatMap = receiveChannel;
            this.$transform = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32231 c32231 = new C32231(this.$this_flatMap, this.$transform, continuation);
            c32231.L$0 = obj;
            return c32231;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super R> producerScope, Continuation<? super Unit> continuation) {
            return ((C32231) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:16:0x0063 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0064  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0072  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x0099 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:26:0x009a  */
        /* JADX WARN: Removed duplicated region for block: B:27:0x009f  */
        /* JADX WARN: Type inference incomplete: some casts might be missing */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x009a -> B:14:0x0054). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ChannelIterator it;
            ProducerScope producerScope;
            ProducerScope producerScope2;
            ChannelIterator channelIterator;
            Object obj2;
            C32231<R> c32231;
            C32231<R> c322312;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                it = this.$this_flatMap.iterator();
                producerScope = producerScope3;
            } else if (i == 1) {
                ChannelIterator channelIterator2 = (ChannelIterator) this.L$1;
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope2 = producerScope4;
                channelIterator = channelIterator2;
                obj2 = coroutine_suspended;
                c32231 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i == 2) {
                ChannelIterator channelIterator3 = (ChannelIterator) this.L$1;
                ProducerScope producerScope5 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope2 = producerScope5;
                channelIterator = channelIterator3;
                obj2 = coroutine_suspended;
                c32231 = this;
                c32231.L$0 = producerScope2;
                c32231.L$1 = channelIterator;
                c32231.label = 3;
                if (ChannelsKt.toChannel((ReceiveChannel) obj, producerScope2, c32231) != obj2) {
                    return obj2;
                }
                c322312 = c32231;
                coroutine_suspended = obj2;
                it = channelIterator;
                producerScope = producerScope2;
                c322312.L$0 = producerScope;
                c322312.L$1 = it;
                c322312.label = 1;
                objHasNext = it.hasNext(c322312);
                if (objHasNext != coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj3 = coroutine_suspended;
                c32231 = c322312;
                obj = objHasNext;
                producerScope2 = producerScope;
                channelIterator = it;
                obj2 = obj3;
                if (!((Boolean) obj).booleanValue()) {
                    Object next = channelIterator.next();
                    Function2<E, Continuation<? super ReceiveChannel<? extends R>>, Object> function2 = c32231.$transform;
                    c32231.L$0 = producerScope2;
                    c32231.L$1 = channelIterator;
                    c32231.label = 2;
                    obj = function2.invoke((E) next, c32231);
                    if (obj == obj2) {
                        return obj2;
                    }
                    c32231.L$0 = producerScope2;
                    c32231.L$1 = channelIterator;
                    c32231.label = 3;
                    if (ChannelsKt.toChannel((ReceiveChannel) obj, producerScope2, c32231) != obj2) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i == 3) {
                it = (ChannelIterator) this.L$1;
                producerScope = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c322312 = this;
            c322312.L$0 = producerScope;
            c322312.L$1 = it;
            c322312.label = 1;
            objHasNext = it.hasNext(c322312);
            if (objHasNext != coroutine_suspended) {
            }
        }
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel flatMap(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32231(receiveChannel, function2, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel map$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return ChannelsKt.map(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [R] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$map$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0004\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u0000\"\u0004\b\u0001\u0010\u0001*\b\u0012\u0004\u0012\u00028\u00010\u0002H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "R", "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$map$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 2, 2}, m7542l = {487, AMapEngineUtils.ARROW_LINE_SHADOW_TEXTURE_ID, AMapEngineUtils.ARROW_LINE_SHADOW_TEXTURE_ID}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "$this$consume$iv$iv", "$this$produce", "$this$consume$iv$iv", "$this$produce", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$2", "L$0", "L$2", "L$0", "L$2"})
    static final class C32281<R> extends SuspendLambda implements Function2<ProducerScope<? super R>, Continuation<? super Unit>, Object> {
        final /* synthetic */ ReceiveChannel<E> $this_map;
        final /* synthetic */ Function2<E, Continuation<? super R>, Object> $transform;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32281(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super R>, ? extends Object> function2, Continuation<? super C32281> continuation) {
            super(2, continuation);
            this.$this_map = receiveChannel;
            this.$transform = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32281 c32281 = new C32281(this.$this_map, this.$transform, continuation);
            c32281.L$0 = obj;
            return c32281;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super R> producerScope, Continuation<? super Unit> continuation) {
            return ((C32281) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:28:0x0093 A[Catch: all -> 0x00d1, TRY_LEAVE, TryCatch #0 {all -> 0x00d1, blocks: (B:8:0x0022, B:22:0x0076, B:26:0x008b, B:28:0x0093, B:36:0x00c9, B:18:0x005e, B:21:0x006e), top: B:45:0x000a }] */
        /* JADX WARN: Removed duplicated region for block: B:34:0x00c2 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:35:0x00c3  */
        /* JADX WARN: Removed duplicated region for block: B:36:0x00c9 A[Catch: all -> 0x00d1, TRY_ENTER, TRY_LEAVE, TryCatch #0 {all -> 0x00d1, blocks: (B:8:0x0022, B:22:0x0076, B:26:0x008b, B:28:0x0093, B:36:0x00c9, B:18:0x005e, B:21:0x006e), top: B:45:0x000a }] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x00c3 -> B:22:0x0076). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ReceiveChannel receiveChannel;
            ProducerScope producerScope;
            C32281<R> c32281;
            Function2 function2;
            ChannelIterator it;
            ReceiveChannel receiveChannel2;
            C32281<R> c322812;
            ProducerScope producerScope2;
            Function2 function22;
            ChannelIterator channelIterator;
            ProducerScope producerScope3;
            C32281<R> c322813;
            ProducerScope producerScope4;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
            } catch (Throwable th) {
                th = th;
            }
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                producerScope = (ProducerScope) this.L$0;
                receiveChannel = this.$this_map;
                c32281 = this;
                function2 = this.$transform;
                it = receiveChannel.iterator();
            } else {
                if (i == 1) {
                    it = (ChannelIterator) this.L$3;
                    receiveChannel = (ReceiveChannel) this.L$2;
                    function2 = (Function2) this.L$1;
                    producerScope4 = (ProducerScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    c322813 = this;
                    if (!((Boolean) obj).booleanValue()) {
                        Object next = it.next();
                        c322813.L$0 = producerScope4;
                        c322813.L$1 = function2;
                        c322813.L$2 = receiveChannel;
                        c322813.L$3 = it;
                        c322813.L$4 = producerScope4;
                        c322813.label = 2;
                        obj = function2.invoke(next, c322813);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        c322812 = c322813;
                        producerScope2 = producerScope4;
                        function22 = function2;
                        receiveChannel2 = receiveChannel;
                        channelIterator = it;
                        producerScope3 = producerScope2;
                        c322812.L$0 = producerScope2;
                        c322812.L$1 = function22;
                        c322812.L$2 = receiveChannel2;
                        c322812.L$3 = channelIterator;
                        c322812.L$4 = null;
                        c322812.label = 3;
                        if (producerScope3.send(obj, c322812) != coroutine_suspended) {
                        }
                    } else {
                        Unit unit = Unit.INSTANCE;
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return Unit.INSTANCE;
                    }
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        ChannelsKt.cancelConsumed(receiveChannel, th);
                        throw th2;
                    }
                }
                if (i == 2) {
                    producerScope3 = (ProducerScope) this.L$4;
                    channelIterator = (ChannelIterator) this.L$3;
                    receiveChannel2 = (ReceiveChannel) this.L$2;
                    function22 = (Function2) this.L$1;
                    producerScope2 = (ProducerScope) this.L$0;
                    try {
                        ResultKt.throwOnFailure(obj);
                        c322812 = this;
                        c322812.L$0 = producerScope2;
                        c322812.L$1 = function22;
                        c322812.L$2 = receiveChannel2;
                        c322812.L$3 = channelIterator;
                        c322812.L$4 = null;
                        c322812.label = 3;
                        if (producerScope3.send(obj, c322812) != coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        it = channelIterator;
                        receiveChannel = receiveChannel2;
                        function2 = function22;
                        producerScope = producerScope2;
                        c32281 = c322812;
                    } catch (Throwable th3) {
                        th = th3;
                        receiveChannel = receiveChannel2;
                    }
                } else if (i == 3) {
                    it = (ChannelIterator) this.L$3;
                    receiveChannel = (ReceiveChannel) this.L$2;
                    function2 = (Function2) this.L$1;
                    ProducerScope producerScope5 = (ProducerScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    producerScope = producerScope5;
                    c32281 = this;
                } else {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }
            c32281.L$0 = producerScope;
            c32281.L$1 = function2;
            c32281.L$2 = receiveChannel;
            c32281.L$3 = it;
            c32281.label = 1;
            Object objHasNext = it.hasNext(c32281);
            if (objHasNext == coroutine_suspended) {
                return coroutine_suspended;
            }
            C32281<R> c322814 = c32281;
            producerScope4 = producerScope;
            obj = objHasNext;
            c322813 = c322814;
            if (!((Boolean) obj).booleanValue()) {
            }
            throw th;
        }
    }

    public static final <E, R> ReceiveChannel<R> map(ReceiveChannel<? extends E> receiveChannel, CoroutineContext coroutineContext, Function2<? super E, ? super Continuation<? super R>, ? extends Object> function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32281(receiveChannel, function2, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel mapIndexed$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function3 function3, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return ChannelsKt.mapIndexed(receiveChannel, coroutineContext, function3);
    }

    /* JADX INFO: Add missing generic type declarations: [R] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$mapIndexed$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0004\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u0000\"\u0004\b\u0001\u0010\u0001*\b\u0012\u0004\u0012\u00028\u00010\u0002H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "R", "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$mapIndexed$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 2, 2}, m7542l = {344, 345, 345}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "index", "$this$produce", "index", "$this$produce", "index"}, m7545s = {"L$0", "I$0", "L$0", "I$0", "L$0", "I$0"})
    static final class C32291<R> extends SuspendLambda implements Function2<ProducerScope<? super R>, Continuation<? super Unit>, Object> {
        final /* synthetic */ ReceiveChannel<E> $this_mapIndexed;
        final /* synthetic */ Function3<Integer, E, Continuation<? super R>, Object> $transform;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32291(ReceiveChannel<? extends E> receiveChannel, Function3<? super Integer, ? super E, ? super Continuation<? super R>, ? extends Object> function3, Continuation<? super C32291> continuation) {
            super(2, continuation);
            this.$this_mapIndexed = receiveChannel;
            this.$transform = function3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32291 c32291 = new C32291(this.$this_mapIndexed, this.$transform, continuation);
            c32291.L$0 = obj;
            return c32291;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super R> producerScope, Continuation<? super Unit> continuation) {
            return ((C32291) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:19:0x007b  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x00b1 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:26:0x00b2  */
        /* JADX WARN: Removed duplicated region for block: B:27:0x00b6  */
        /* JADX WARN: Type inference incomplete: some casts might be missing */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x00b2 -> B:13:0x005d). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ProducerScope producerScope;
            C32291<R> c32291;
            ChannelIterator it;
            int i;
            C32291<R> c322912;
            ProducerScope producerScope2;
            ChannelIterator channelIterator;
            ProducerScope producerScope3;
            C32291<R> c322913;
            ProducerScope producerScope4;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            if (i2 == 0) {
                ResultKt.throwOnFailure(obj);
                producerScope = (ProducerScope) this.L$0;
                c32291 = this;
                it = this.$this_mapIndexed.iterator();
                i = 0;
            } else if (i2 == 1) {
                i = this.I$0;
                it = (ChannelIterator) this.L$1;
                producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                c322913 = this;
                if (!((Boolean) obj).booleanValue()) {
                    Object next = it.next();
                    Function3<Integer, E, Continuation<? super R>, Object> function3 = c322913.$transform;
                    int i3 = i + 1;
                    Integer numBoxInt = Boxing.boxInt(i);
                    c322913.L$0 = producerScope4;
                    c322913.L$1 = it;
                    c322913.L$2 = producerScope4;
                    c322913.I$0 = i3;
                    c322913.label = 2;
                    obj = function3.invoke(numBoxInt, (E) next, c322913);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    c322912 = c322913;
                    i = i3;
                    producerScope2 = producerScope4;
                    channelIterator = it;
                    producerScope3 = producerScope2;
                    c322912.L$0 = producerScope2;
                    c322912.L$1 = channelIterator;
                    c322912.L$2 = null;
                    c322912.I$0 = i;
                    c322912.label = 3;
                    if (producerScope3.send(obj, c322912) != coroutine_suspended) {
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i2 == 2) {
                i = this.I$0;
                producerScope3 = (ProducerScope) this.L$2;
                channelIterator = (ChannelIterator) this.L$1;
                producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                c322912 = this;
                c322912.L$0 = producerScope2;
                c322912.L$1 = channelIterator;
                c322912.L$2 = null;
                c322912.I$0 = i;
                c322912.label = 3;
                if (producerScope3.send(obj, c322912) != coroutine_suspended) {
                    return coroutine_suspended;
                }
                it = channelIterator;
                producerScope = producerScope2;
                c32291 = c322912;
            } else if (i2 == 3) {
                i = this.I$0;
                it = (ChannelIterator) this.L$1;
                ProducerScope producerScope5 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope = producerScope5;
                c32291 = this;
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c32291.L$0 = producerScope;
            c32291.L$1 = it;
            c32291.I$0 = i;
            c32291.label = 1;
            Object objHasNext = it.hasNext(c32291);
            if (objHasNext == coroutine_suspended) {
                return coroutine_suspended;
            }
            C32291<R> c322914 = c32291;
            producerScope4 = producerScope;
            obj = objHasNext;
            c322913 = c322914;
            if (!((Boolean) obj).booleanValue()) {
            }
        }
    }

    public static final <E, R> ReceiveChannel<R> mapIndexed(ReceiveChannel<? extends E> receiveChannel, CoroutineContext coroutineContext, Function3<? super Integer, ? super E, ? super Continuation<? super R>, ? extends Object> function3) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32291(receiveChannel, function3, null), 6, null);
    }

    public static /* synthetic */ ReceiveChannel mapIndexedNotNull$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function3 function3, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return mapIndexedNotNull(receiveChannel, coroutineContext, function3);
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel mapIndexedNotNull(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function3 function3) {
        return ChannelsKt.filterNotNull(ChannelsKt.mapIndexed(receiveChannel, coroutineContext, function3));
    }

    public static /* synthetic */ ReceiveChannel mapNotNull$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return mapNotNull(receiveChannel, coroutineContext, function2);
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel mapNotNull(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2) {
        return ChannelsKt.filterNotNull(ChannelsKt.map(receiveChannel, coroutineContext, function2));
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$withIndex$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0004\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u0000*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00000\u00020\u0001H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "Lkotlinx/coroutines/channels/ProducerScope;", "Lkotlin/collections/IndexedValue;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$withIndex$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1}, m7542l = {370, 371}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "index", "$this$produce", "index"}, m7545s = {"L$0", "I$0", "L$0", "I$0"})
    static final class C32411<E> extends SuspendLambda implements Function2<ProducerScope<? super IndexedValue<? extends E>>, Continuation<? super Unit>, Object> {
        final /* synthetic */ ReceiveChannel<E> $this_withIndex;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32411(ReceiveChannel<? extends E> receiveChannel, Continuation<? super C32411> continuation) {
            super(2, continuation);
            this.$this_withIndex = receiveChannel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32411 c32411 = new C32411(this.$this_withIndex, continuation);
            c32411.L$0 = obj;
            return c32411;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super IndexedValue<? extends E>> producerScope, Continuation<? super Unit> continuation) {
            return ((C32411) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:17:0x0068  */
        /* JADX WARN: Removed duplicated region for block: B:21:0x008a  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x0085 -> B:11:0x0047). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ProducerScope producerScope;
            ChannelIterator<E> it;
            int i;
            C32411<E> c32411;
            C32411<E> c324112;
            ProducerScope producerScope2;
            ChannelIterator<E> channelIterator;
            int i2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i3 = this.label;
            if (i3 == 0) {
                ResultKt.throwOnFailure(obj);
                producerScope = (ProducerScope) this.L$0;
                it = this.$this_withIndex.iterator();
                i = 0;
                c32411 = this;
            } else if (i3 == 1) {
                i2 = this.I$0;
                channelIterator = (ChannelIterator) this.L$1;
                producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                c324112 = this;
                if (!((Boolean) obj).booleanValue()) {
                    int i4 = i2 + 1;
                    c324112.L$0 = producerScope2;
                    c324112.L$1 = channelIterator;
                    c324112.I$0 = i4;
                    c324112.label = 2;
                    if (producerScope2.send(new IndexedValue(i2, channelIterator.next()), c324112) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    it = channelIterator;
                    producerScope = producerScope2;
                    c32411 = c324112;
                    i = i4;
                } else {
                    return Unit.INSTANCE;
                }
            } else if (i3 == 2) {
                int i5 = this.I$0;
                ChannelIterator<E> channelIterator2 = (ChannelIterator) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                producerScope = producerScope3;
                c32411 = this;
                i = i5;
                it = channelIterator2;
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c32411.L$0 = producerScope;
            c32411.L$1 = it;
            c32411.I$0 = i;
            c32411.label = 1;
            Object objHasNext = it.hasNext(c32411);
            if (objHasNext == coroutine_suspended) {
                return coroutine_suspended;
            }
            C32411<E> c324113 = c32411;
            producerScope2 = producerScope;
            obj = objHasNext;
            c324112 = c324113;
            int i6 = i;
            channelIterator = it;
            i2 = i6;
            if (!((Boolean) obj).booleanValue()) {
            }
        }
    }

    public static /* synthetic */ ReceiveChannel withIndex$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return withIndex(receiveChannel, coroutineContext);
    }

    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    public static final /* synthetic */ ReceiveChannel withIndex(ReceiveChannel receiveChannel, CoroutineContext coroutineContext) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32411(receiveChannel, null), 6, null);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$distinct$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u0004\n\u0002\b\u0003\u0010\u0002\u001a\u00028\u0000\"\u0004\b\u0000\u0010\u00002\u0006\u0010\u0001\u001a\u00028\u0000H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "it", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$distinct$1", m7540f = "Deprecated.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C32091<E> extends SuspendLambda implements Function2<E, Continuation<? super E>, Object> {
        /* synthetic */ Object L$0;
        int label;

        C32091(Continuation<? super C32091> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32091 c32091 = new C32091(continuation);
            c32091.L$0 = obj;
            return c32091;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(E e, Continuation<? super E> continuation) {
            return ((C32091) create(e, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return this.L$0;
        }
    }

    public static /* synthetic */ ReceiveChannel distinctBy$default(ReceiveChannel receiveChannel, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 1) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return ChannelsKt.distinctBy(receiveChannel, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$distinctBy$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0004\u001a\u00020\u0003\"\u0004\b\u0000\u0010\u0000\"\u0004\b\u0001\u0010\u0001*\b\u0012\u0004\u0012\u00028\u00000\u0002H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "K", "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$distinctBy$1", m7540f = "Deprecated.kt", m7541i = {0, 0, 1, 1, 1, 2, 2, 2}, m7542l = {387, 388, 390}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "keys", "$this$produce", "keys", "e", "$this$produce", "keys", "k"}, m7545s = {"L$0", "L$1", "L$0", "L$1", "L$3", "L$0", "L$1", "L$3"})
    static final class C32101<E> extends SuspendLambda implements Function2<ProducerScope<? super E>, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function2<E, Continuation<? super K>, Object> $selector;
        final /* synthetic */ ReceiveChannel<E> $this_distinctBy;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32101(ReceiveChannel<? extends E> receiveChannel, Function2<? super E, ? super Continuation<? super K>, ? extends Object> function2, Continuation<? super C32101> continuation) {
            super(2, continuation);
            this.$this_distinctBy = receiveChannel;
            this.$selector = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32101 c32101 = new C32101(this.$this_distinctBy, this.$selector, continuation);
            c32101.L$0 = obj;
            return c32101;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super E> producerScope, Continuation<? super Unit> continuation) {
            return ((C32101) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:15:0x0085 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:16:0x0086  */
        /* JADX WARN: Removed duplicated region for block: B:19:0x0095  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x00b7  */
        /* JADX WARN: Removed duplicated region for block: B:30:0x00db  */
        /* JADX WARN: Removed duplicated region for block: B:31:0x00e1  */
        /* JADX WARN: Type inference failed for: r6v0 */
        /* JADX WARN: Type inference failed for: r6v10 */
        /* JADX WARN: Type inference failed for: r6v2 */
        /* JADX WARN: Type inference failed for: r6v7, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v1 */
        /* JADX WARN: Type inference failed for: r7v15 */
        /* JADX WARN: Type inference failed for: r7v2, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v7 */
        /* JADX WARN: Type inference failed for: r7v8 */
        /* JADX WARN: Type inference failed for: r7v9 */
        /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.Object, kotlinx.coroutines.channels.ProducerScope] */
        /* JADX WARN: Type inference failed for: r8v3 */
        /* JADX WARN: Type inference failed for: r8v6, types: [java.util.Collection] */
        /* JADX WARN: Type inference failed for: r8v7 */
        /* JADX WARN: Type inference incomplete: some casts might be missing */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00cb -> B:29:0x00d1). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00db -> B:13:0x0071). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ?? r6;
            C32101<E> c32101;
            HashSet hashSet;
            ChannelIterator<E> it;
            ?? r8;
            HashSet hashSet2;
            Object obj2;
            ChannelIterator<E> channelIterator;
            Object obj3;
            C32101<E> c321012;
            ?? r7;
            HashSet hashSet3;
            Object objHasNext;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ProducerScope producerScope = (ProducerScope) this.L$0;
                HashSet hashSet4 = new HashSet();
                r6 = producerScope;
                c32101 = this;
                hashSet = hashSet4;
                it = this.$this_distinctBy.iterator();
                c32101.L$0 = r6;
                c32101.L$1 = hashSet;
                c32101.L$2 = it;
                c32101.L$3 = null;
                c32101.label = 1;
                objHasNext = it.hasNext(c32101);
                if (objHasNext != coroutine_suspended) {
                }
            } else if (i == 1) {
                ChannelIterator<E> channelIterator2 = (ChannelIterator) this.L$2;
                HashSet hashSet5 = (HashSet) this.L$1;
                ProducerScope producerScope2 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r7 = producerScope2;
                hashSet3 = hashSet5;
                channelIterator = channelIterator2;
                obj3 = coroutine_suspended;
                c321012 = this;
                if (!((Boolean) obj).booleanValue()) {
                }
            } else if (i == 2) {
                Object obj4 = this.L$3;
                channelIterator = (ChannelIterator) this.L$2;
                HashSet hashSet6 = (HashSet) this.L$1;
                ProducerScope producerScope3 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                r8 = producerScope3;
                hashSet2 = hashSet6;
                obj2 = obj4;
                obj3 = coroutine_suspended;
                c321012 = this;
                if (hashSet2.contains(obj)) {
                }
            } else if (i == 3) {
                Object obj5 = this.L$3;
                channelIterator = (ChannelIterator) this.L$2;
                HashSet hashSet7 = (HashSet) this.L$1;
                ProducerScope producerScope4 = (ProducerScope) this.L$0;
                ResultKt.throwOnFailure(obj);
                c32101 = this;
                ?? r72 = producerScope4;
                hashSet7.add(obj5);
                it = channelIterator;
                hashSet = hashSet7;
                r6 = r72;
                c32101.L$0 = r6;
                c32101.L$1 = hashSet;
                c32101.L$2 = it;
                c32101.L$3 = null;
                c32101.label = 1;
                objHasNext = it.hasNext(c32101);
                if (objHasNext != coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj6 = coroutine_suspended;
                c321012 = c32101;
                obj = objHasNext;
                r7 = r6;
                hashSet3 = hashSet;
                channelIterator = it;
                obj3 = obj6;
                if (!((Boolean) obj).booleanValue()) {
                    E next = channelIterator.next();
                    Function2 function2 = c321012.$selector;
                    c321012.L$0 = r7;
                    c321012.L$1 = hashSet3;
                    c321012.L$2 = channelIterator;
                    c321012.L$3 = next;
                    c321012.label = 2;
                    Object objInvoke = function2.invoke(next, c321012);
                    if (objInvoke == obj3) {
                        return obj3;
                    }
                    HashSet hashSet8 = hashSet3;
                    obj2 = next;
                    obj = objInvoke;
                    r8 = r7;
                    hashSet2 = hashSet8;
                    if (hashSet2.contains(obj)) {
                        c321012.L$0 = r8;
                        c321012.L$1 = hashSet2;
                        c321012.L$2 = channelIterator;
                        c321012.L$3 = obj;
                        c321012.label = 3;
                        if (r8.send(obj2, c321012) == obj3) {
                            return obj3;
                        }
                        hashSet7 = hashSet2;
                        r72 = r8;
                        Object obj7 = obj3;
                        obj5 = obj;
                        c32101 = c321012;
                        coroutine_suspended = obj7;
                        hashSet7.add(obj5);
                        it = channelIterator;
                        hashSet = hashSet7;
                        r6 = r72;
                        c32101.L$0 = r6;
                        c32101.L$1 = hashSet;
                        c32101.L$2 = it;
                        c32101.L$3 = null;
                        c32101.label = 1;
                        objHasNext = it.hasNext(c32101);
                        if (objHasNext != coroutine_suspended) {
                        }
                    } else {
                        c32101 = c321012;
                        coroutine_suspended = obj3;
                        it = channelIterator;
                        hashSet = hashSet2;
                        r6 = r8;
                        c32101.L$0 = r6;
                        c32101.L$1 = hashSet;
                        c32101.L$2 = it;
                        c32101.L$3 = null;
                        c32101.label = 1;
                        objHasNext = it.hasNext(c32101);
                        if (objHasNext != coroutine_suspended) {
                        }
                    }
                } else {
                    return Unit.INSTANCE;
                }
            } else {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public static final <E, K> ReceiveChannel<E> distinctBy(ReceiveChannel<? extends E> receiveChannel, CoroutineContext coroutineContext, Function2<? super E, ? super Continuation<? super K>, ? extends Object> function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumes(receiveChannel), new C32101(receiveChannel, function2, null), 6, null);
    }

    public static final <E> Object toMutableSet(ReceiveChannel<? extends E> receiveChannel, Continuation<? super Set<E>> continuation) {
        return ChannelsKt.toCollection(receiveChannel, new LinkedHashSet(), continuation);
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object any(ReceiveChannel receiveChannel, Continuation continuation) {
        C32051 c32051;
        if (continuation instanceof C32051) {
            c32051 = (C32051) continuation;
            if ((c32051.label & Integer.MIN_VALUE) != 0) {
                c32051.label -= Integer.MIN_VALUE;
            } else {
                c32051 = new C32051(continuation);
            }
        }
        Object objHasNext = c32051.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32051.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objHasNext);
                ChannelIterator it = receiveChannel.iterator();
                c32051.L$0 = receiveChannel;
                c32051.label = 1;
                objHasNext = it.hasNext(c32051);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                receiveChannel = (ReceiveChannel) c32051.L$0;
                ResultKt.throwOnFailure(objHasNext);
            }
            ChannelsKt.cancelConsumed(receiveChannel, null);
            return objHasNext;
        } finally {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x005d A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x005e  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0069 A[Catch: all -> 0x0036, TryCatch #2 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x0061, B:27:0x0069, B:28:0x0073), top: B:44:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0073 A[Catch: all -> 0x0036, TRY_LEAVE, TryCatch #2 {all -> 0x0036, blocks: (B:12:0x0032, B:25:0x0061, B:27:0x0069, B:28:0x0073), top: B:44:0x0032 }] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x005e -> B:25:0x0061). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object count(ReceiveChannel receiveChannel, Continuation continuation) {
        C32081 c32081;
        ReceiveChannel receiveChannel2;
        Throwable th;
        Ref.IntRef intRef;
        ReceiveChannel receiveChannel3;
        ChannelIterator it;
        Object objHasNext;
        if (continuation instanceof C32081) {
            c32081 = (C32081) continuation;
            if ((c32081.label & Integer.MIN_VALUE) != 0) {
                c32081.label -= Integer.MIN_VALUE;
            } else {
                c32081 = new C32081(continuation);
            }
        }
        Object obj = c32081.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32081.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                intRef = new Ref.IntRef();
                receiveChannel3 = receiveChannel;
                it = receiveChannel.iterator();
                c32081.L$0 = intRef;
                c32081.L$1 = receiveChannel3;
                c32081.L$2 = it;
                c32081.label = 1;
                objHasNext = it.hasNext(c32081);
                if (objHasNext != coroutine_suspended) {
                }
            } catch (Throwable th2) {
                receiveChannel2 = receiveChannel;
                th = th2;
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (ChannelIterator) c32081.L$2;
            receiveChannel2 = (ReceiveChannel) c32081.L$1;
            intRef = (Ref.IntRef) c32081.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                if (!((Boolean) obj).booleanValue()) {
                    it.next();
                    intRef.element++;
                    receiveChannel3 = receiveChannel2;
                    try {
                        c32081.L$0 = intRef;
                        c32081.L$1 = receiveChannel3;
                        c32081.L$2 = it;
                        c32081.label = 1;
                        objHasNext = it.hasNext(c32081);
                        if (objHasNext != coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        receiveChannel2 = receiveChannel3;
                        obj = objHasNext;
                        if (!((Boolean) obj).booleanValue()) {
                            Unit unit = Unit.INSTANCE;
                            ChannelsKt.cancelConsumed(receiveChannel2, null);
                            return Boxing.boxInt(intRef.element);
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        receiveChannel2 = receiveChannel3;
                        try {
                            throw th;
                        } catch (Throwable th4) {
                            ChannelsKt.cancelConsumed(receiveChannel2, th);
                            throw th4;
                        }
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                throw th;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x00a0 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00ad A[Catch: all -> 0x00c0, TRY_LEAVE, TryCatch #0 {all -> 0x00c0, blocks: (B:40:0x00a5, B:42:0x00ad, B:36:0x0090, B:26:0x0064), top: B:56:0x0064 }] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:39:0x00a1 -> B:15:0x003e). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object maxWith(ReceiveChannel receiveChannel, Comparator comparator, Continuation continuation) {
        C32301 c32301;
        ReceiveChannel receiveChannel2;
        ChannelIterator channelIterator;
        Comparator comparator2;
        Object next;
        Comparator comparator3;
        ChannelIterator channelIterator2;
        Object objHasNext;
        if (continuation instanceof C32301) {
            c32301 = (C32301) continuation;
            if ((c32301.label & Integer.MIN_VALUE) != 0) {
                c32301.label -= Integer.MIN_VALUE;
            } else {
                c32301 = new C32301(continuation);
            }
        }
        Object obj = c32301.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32301.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32301.L$0 = comparator;
                c32301.L$1 = receiveChannel;
                c32301.L$2 = it;
                c32301.label = 1;
                Object objHasNext2 = it.hasNext(c32301);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj = objHasNext2;
                comparator2 = comparator;
            } catch (Throwable th) {
                receiveChannel2 = receiveChannel;
                th = th;
                throw th;
            }
        } else if (i == 1) {
            channelIterator = (ChannelIterator) c32301.L$2;
            receiveChannel2 = (ReceiveChannel) c32301.L$1;
            comparator2 = (Comparator) c32301.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } else {
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Object obj2 = c32301.L$3;
            channelIterator2 = (ChannelIterator) c32301.L$2;
            ReceiveChannel receiveChannel3 = (ReceiveChannel) c32301.L$1;
            comparator3 = (Comparator) c32301.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                C32301 c323012 = c32301;
                Object obj3 = obj2;
                receiveChannel = receiveChannel3;
                Object obj4 = coroutine_suspended;
                C32301 c323013 = c323012;
                if (!((Boolean) obj).booleanValue()) {
                    next = channelIterator2.next();
                    if (comparator3.compare(obj3, next) >= 0) {
                        next = obj3;
                    }
                    c32301 = c323013;
                    coroutine_suspended = obj4;
                    c32301.L$0 = comparator3;
                    c32301.L$1 = receiveChannel;
                    c32301.L$2 = channelIterator2;
                    c32301.L$3 = next;
                    c32301.label = 2;
                    objHasNext = channelIterator2.hasNext(c32301);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    c323012 = c32301;
                    obj3 = next;
                    obj = objHasNext;
                    Object obj42 = coroutine_suspended;
                    C32301 c3230132 = c323012;
                    if (!((Boolean) obj).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return obj3;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                receiveChannel2 = receiveChannel3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
        if (!((Boolean) obj).booleanValue()) {
            ChannelsKt.cancelConsumed(receiveChannel2, null);
            return null;
        }
        next = channelIterator.next();
        comparator3 = comparator2;
        ReceiveChannel receiveChannel4 = receiveChannel2;
        channelIterator2 = channelIterator;
        receiveChannel = receiveChannel4;
        c32301.L$0 = comparator3;
        c32301.L$1 = receiveChannel;
        c32301.L$2 = channelIterator2;
        c32301.L$3 = next;
        c32301.label = 2;
        objHasNext = channelIterator2.hasNext(c32301);
        if (objHasNext != coroutine_suspended) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x00a0 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00ad A[Catch: all -> 0x00c0, TRY_LEAVE, TryCatch #0 {all -> 0x00c0, blocks: (B:40:0x00a5, B:42:0x00ad, B:36:0x0090, B:26:0x0064), top: B:56:0x0064 }] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:39:0x00a1 -> B:15:0x003e). Please report as a decompilation issue!!! */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object minWith(ReceiveChannel receiveChannel, Comparator comparator, Continuation continuation) {
        C32311 c32311;
        ReceiveChannel receiveChannel2;
        ChannelIterator channelIterator;
        Comparator comparator2;
        Object next;
        Comparator comparator3;
        ChannelIterator channelIterator2;
        Object objHasNext;
        if (continuation instanceof C32311) {
            c32311 = (C32311) continuation;
            if ((c32311.label & Integer.MIN_VALUE) != 0) {
                c32311.label -= Integer.MIN_VALUE;
            } else {
                c32311 = new C32311(continuation);
            }
        }
        Object obj = c32311.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32311.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            try {
                ChannelIterator it = receiveChannel.iterator();
                c32311.L$0 = comparator;
                c32311.L$1 = receiveChannel;
                c32311.L$2 = it;
                c32311.label = 1;
                Object objHasNext2 = it.hasNext(c32311);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                receiveChannel2 = receiveChannel;
                channelIterator = it;
                obj = objHasNext2;
                comparator2 = comparator;
            } catch (Throwable th) {
                receiveChannel2 = receiveChannel;
                th = th;
                throw th;
            }
        } else if (i == 1) {
            channelIterator = (ChannelIterator) c32311.L$2;
            receiveChannel2 = (ReceiveChannel) c32311.L$1;
            comparator2 = (Comparator) c32311.L$0;
            try {
                ResultKt.throwOnFailure(obj);
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } else {
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Object obj2 = c32311.L$3;
            channelIterator2 = (ChannelIterator) c32311.L$2;
            ReceiveChannel receiveChannel3 = (ReceiveChannel) c32311.L$1;
            comparator3 = (Comparator) c32311.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                C32311 c323112 = c32311;
                Object obj3 = obj2;
                receiveChannel = receiveChannel3;
                Object obj4 = coroutine_suspended;
                C32311 c323113 = c323112;
                if (!((Boolean) obj).booleanValue()) {
                    next = channelIterator2.next();
                    if (comparator3.compare(obj3, next) <= 0) {
                        next = obj3;
                    }
                    c32311 = c323113;
                    coroutine_suspended = obj4;
                    c32311.L$0 = comparator3;
                    c32311.L$1 = receiveChannel;
                    c32311.L$2 = channelIterator2;
                    c32311.L$3 = next;
                    c32311.label = 2;
                    objHasNext = channelIterator2.hasNext(c32311);
                    if (objHasNext != coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    c323112 = c32311;
                    obj3 = next;
                    obj = objHasNext;
                    Object obj42 = coroutine_suspended;
                    C32311 c3231132 = c323112;
                    if (!((Boolean) obj).booleanValue()) {
                        ChannelsKt.cancelConsumed(receiveChannel, null);
                        return obj3;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                receiveChannel2 = receiveChannel3;
                try {
                    throw th;
                } catch (Throwable th4) {
                    ChannelsKt.cancelConsumed(receiveChannel2, th);
                    throw th4;
                }
            }
        }
        if (!((Boolean) obj).booleanValue()) {
            ChannelsKt.cancelConsumed(receiveChannel2, null);
            return null;
        }
        next = channelIterator.next();
        comparator3 = comparator2;
        ReceiveChannel receiveChannel4 = receiveChannel2;
        channelIterator2 = channelIterator;
        receiveChannel = receiveChannel4;
        c32311.L$0 = comparator3;
        c32311.L$1 = receiveChannel;
        c32311.L$2 = channelIterator2;
        c32311.L$3 = next;
        c32311.label = 2;
        objHasNext = channelIterator2.hasNext(c32311);
        if (objHasNext != coroutine_suspended) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ Object none(ReceiveChannel receiveChannel, Continuation continuation) {
        C32321 c32321;
        if (continuation instanceof C32321) {
            c32321 = (C32321) continuation;
            if ((c32321.label & Integer.MIN_VALUE) != 0) {
                c32321.label -= Integer.MIN_VALUE;
            } else {
                c32321 = new C32321(continuation);
            }
        }
        Object objHasNext = c32321.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c32321.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objHasNext);
                ChannelIterator it = receiveChannel.iterator();
                c32321.L$0 = receiveChannel;
                c32321.label = 1;
                objHasNext = it.hasNext(c32321);
                if (objHasNext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                receiveChannel = (ReceiveChannel) c32321.L$0;
                ResultKt.throwOnFailure(objHasNext);
            }
            Boolean boolBoxBoolean = Boxing.boxBoolean(!((Boolean) objHasNext).booleanValue());
            ChannelsKt.cancelConsumed(receiveChannel, null);
            return boolBoxBoolean;
        } finally {
        }
    }

    /* JADX INFO: Add missing generic type declarations: [E] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$requireNoNulls$1 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\b\n\u0002\u0010\u0000\n\u0002\b\u0003\u0010\u0003\u001a\u00028\u0000\"\b\b\u0000\u0010\u0001*\u00020\u00002\b\u0010\u0002\u001a\u0004\u0018\u00018\u0000H\u008a@"}, m7526d2 = {"", ExifInterface.LONGITUDE_EAST, "it", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$requireNoNulls$1", m7540f = "Deprecated.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C32331<E> extends SuspendLambda implements Function2<E, Continuation<? super E>, Object> {
        final /* synthetic */ ReceiveChannel<E> $this_requireNoNulls;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32331(ReceiveChannel<? extends E> receiveChannel, Continuation<? super C32331> continuation) {
            super(2, continuation);
            this.$this_requireNoNulls = receiveChannel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32331 c32331 = new C32331(this.$this_requireNoNulls, continuation);
            c32331.L$0 = obj;
            return c32331;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(E e, Continuation<? super E> continuation) {
            return ((C32331) create(e, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Object obj2 = this.L$0;
            if (obj2 != null) {
                return obj2;
            }
            throw new IllegalArgumentException("null element found in " + this.$this_requireNoNulls + Operators.DOT);
        }
    }

    public static /* synthetic */ ReceiveChannel zip$default(ReceiveChannel receiveChannel, ReceiveChannel receiveChannel2, CoroutineContext coroutineContext, Function2 function2, int i, Object obj) {
        if ((i & 2) != 0) {
            coroutineContext = Dispatchers.getUnconfined();
        }
        return ChannelsKt.zip(receiveChannel, receiveChannel2, coroutineContext, function2);
    }

    /* JADX INFO: Add missing generic type declarations: [V] */
    /* JADX INFO: renamed from: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$zip$2 */
    /* JADX INFO: compiled from: Deprecated.kt */
    /* JADX INFO: loaded from: classes2.dex */
    @Metadata(m7525d1 = {"\u0000\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0005\u001a\u00020\u0004\"\u0004\b\u0000\u0010\u0000\"\u0004\b\u0001\u0010\u0001\"\u0004\b\u0002\u0010\u0002*\b\u0012\u0004\u0012\u00028\u00020\u0003H\u008a@"}, m7526d2 = {ExifInterface.LONGITUDE_EAST, "R", ExifInterface.GPS_MEASUREMENT_INTERRUPTED, "Lkotlinx/coroutines/channels/ProducerScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 6, 0})
    @DebugMetadata(m7539c = "kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt$zip$2", m7540f = "Deprecated.kt", m7541i = {0, 0, 0, 1, 1, 1, 1, 2, 2, 2}, m7542l = {487, 469, 471}, m7543m = "invokeSuspend", m7544n = {"$this$produce", "otherIterator", "$this$consume$iv$iv", "$this$produce", "otherIterator", "$this$consume$iv$iv", "element1", "$this$produce", "otherIterator", "$this$consume$iv$iv"}, m7545s = {"L$0", "L$1", "L$3", "L$0", "L$1", "L$3", "L$5", "L$0", "L$1", "L$3"})
    static final class C32432<V> extends SuspendLambda implements Function2<ProducerScope<? super V>, Continuation<? super Unit>, Object> {
        final /* synthetic */ ReceiveChannel<R> $other;
        final /* synthetic */ ReceiveChannel<E> $this_zip;
        final /* synthetic */ Function2<E, R, V> $transform;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C32432(ReceiveChannel<? extends R> receiveChannel, ReceiveChannel<? extends E> receiveChannel2, Function2<? super E, ? super R, ? extends V> function2, Continuation<? super C32432> continuation) {
            super(2, continuation);
            this.$other = receiveChannel;
            this.$this_zip = receiveChannel2;
            this.$transform = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C32432 c32432 = new C32432(this.$other, this.$this_zip, this.$transform, continuation);
            c32432.L$0 = obj;
            return c32432;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(ProducerScope<? super V> producerScope, Continuation<? super Unit> continuation) {
            return ((C32432) create(producerScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:57:0x0093, code lost:
        
            r14 = r0;
            r0 = r1;
            r1 = r6;
            r6 = r8;
            r7 = r9;
            r8 = r10;
            r9 = r11;
         */
        /* JADX WARN: Removed duplicated region for block: B:28:0x00b9 A[Catch: all -> 0x0056, TRY_LEAVE, TryCatch #3 {all -> 0x0056, blocks: (B:26:0x00b1, B:28:0x00b9, B:40:0x0109, B:13:0x004a), top: B:55:0x004a }] */
        /* JADX WARN: Removed duplicated region for block: B:34:0x00e1 A[Catch: all -> 0x0106, TRY_LEAVE, TryCatch #2 {all -> 0x0106, blocks: (B:32:0x00d9, B:34:0x00e1), top: B:53:0x00d9 }] */
        /* JADX WARN: Removed duplicated region for block: B:37:0x00fe  */
        /* JADX WARN: Removed duplicated region for block: B:40:0x0109 A[Catch: all -> 0x0056, TRY_ENTER, TRY_LEAVE, TryCatch #3 {all -> 0x0056, blocks: (B:26:0x00b1, B:28:0x00b9, B:40:0x0109, B:13:0x004a), top: B:55:0x004a }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ReceiveChannel receiveChannel;
            Function2 function2;
            ProducerScope producerScope;
            C32432<V> c32432;
            ChannelIterator channelIterator;
            ChannelIterator it;
            ReceiveChannel receiveChannel2;
            ProducerScope producerScope2;
            ChannelIterator channelIterator2;
            Function2 function22;
            ReceiveChannel receiveChannel3;
            Object obj2;
            ChannelIterator channelIterator3;
            Object obj3;
            C32432<V> c324322;
            ProducerScope producerScope3;
            ChannelIterator channelIterator4;
            Function2 function23;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    ProducerScope producerScope4 = (ProducerScope) this.L$0;
                    ChannelIterator it2 = this.$other.iterator();
                    receiveChannel = this.$this_zip;
                    function2 = this.$transform;
                    producerScope = producerScope4;
                    c32432 = this;
                    channelIterator = it2;
                    it = receiveChannel.iterator();
                } else if (i == 1) {
                    ChannelIterator channelIterator5 = (ChannelIterator) this.L$4;
                    ReceiveChannel receiveChannel4 = (ReceiveChannel) this.L$3;
                    Function2 function24 = (Function2) this.L$2;
                    ChannelIterator channelIterator6 = (ChannelIterator) this.L$1;
                    ProducerScope producerScope5 = (ProducerScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    producerScope3 = producerScope5;
                    channelIterator4 = channelIterator6;
                    function23 = function24;
                    receiveChannel2 = receiveChannel4;
                    channelIterator3 = channelIterator5;
                    obj3 = coroutine_suspended;
                    c324322 = this;
                    if (!((Boolean) obj).booleanValue()) {
                        Object next = channelIterator3.next();
                        c324322.L$0 = producerScope3;
                        c324322.L$1 = channelIterator4;
                        c324322.L$2 = function23;
                        c324322.L$3 = receiveChannel2;
                        c324322.L$4 = channelIterator3;
                        c324322.L$5 = next;
                        c324322.label = 2;
                        Object objHasNext = channelIterator4.hasNext(c324322);
                        if (objHasNext == obj3) {
                            return obj3;
                        }
                        ReceiveChannel receiveChannel5 = receiveChannel2;
                        obj2 = next;
                        obj = objHasNext;
                        producerScope2 = producerScope3;
                        channelIterator2 = channelIterator4;
                        function22 = function23;
                        receiveChannel3 = receiveChannel5;
                        if (!((Boolean) obj).booleanValue()) {
                        }
                    } else {
                        Unit unit = Unit.INSTANCE;
                        ChannelsKt.cancelConsumed(receiveChannel2, null);
                        return Unit.INSTANCE;
                    }
                } else if (i == 2) {
                    Object obj4 = this.L$5;
                    channelIterator3 = (ChannelIterator) this.L$4;
                    receiveChannel2 = (ReceiveChannel) this.L$3;
                    Function2 function25 = (Function2) this.L$2;
                    ChannelIterator channelIterator7 = (ChannelIterator) this.L$1;
                    ProducerScope producerScope6 = (ProducerScope) this.L$0;
                    try {
                        ResultKt.throwOnFailure(obj);
                        producerScope2 = producerScope6;
                        channelIterator2 = channelIterator7;
                        function22 = function25;
                        receiveChannel3 = receiveChannel2;
                        obj2 = obj4;
                        obj3 = coroutine_suspended;
                        c324322 = this;
                        try {
                            if (!((Boolean) obj).booleanValue()) {
                                Object objInvoke = function22.invoke(obj2, channelIterator2.next());
                                c324322.L$0 = producerScope2;
                                c324322.L$1 = channelIterator2;
                                c324322.L$2 = function22;
                                c324322.L$3 = receiveChannel3;
                                c324322.L$4 = channelIterator3;
                                c324322.L$5 = null;
                                c324322.label = 3;
                                if (producerScope2.send(objInvoke, c324322) == obj3) {
                                    return obj3;
                                }
                                c32432 = c324322;
                                coroutine_suspended = obj3;
                                it = channelIterator3;
                                receiveChannel = receiveChannel3;
                                function2 = function22;
                                channelIterator = channelIterator2;
                                producerScope = producerScope2;
                            }
                        } catch (Throwable th) {
                            th = th;
                            receiveChannel = receiveChannel3;
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                ChannelsKt.cancelConsumed(receiveChannel, th);
                                throw th2;
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        receiveChannel = receiveChannel2;
                        throw th;
                    }
                } else if (i == 3) {
                    it = (ChannelIterator) this.L$4;
                    receiveChannel = (ReceiveChannel) this.L$3;
                    function2 = (Function2) this.L$2;
                    channelIterator = (ChannelIterator) this.L$1;
                    producerScope = (ProducerScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    c32432 = this;
                } else {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                c32432.L$0 = producerScope;
                c32432.L$1 = channelIterator;
                c32432.L$2 = function2;
                c32432.L$3 = receiveChannel;
                c32432.L$4 = it;
                c32432.L$5 = null;
                c32432.label = 1;
                Object objHasNext2 = it.hasNext(c32432);
                if (objHasNext2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                Object obj5 = coroutine_suspended;
                c324322 = c32432;
                obj = objHasNext2;
                producerScope3 = producerScope;
                channelIterator4 = channelIterator;
                function23 = function2;
                receiveChannel2 = receiveChannel;
                channelIterator3 = it;
                obj3 = obj5;
                if (!((Boolean) obj).booleanValue()) {
                }
            } catch (Throwable th4) {
                th = th4;
            }
        }
    }

    public static final <E, R, V> ReceiveChannel<V> zip(ReceiveChannel<? extends E> receiveChannel, ReceiveChannel<? extends R> receiveChannel2, CoroutineContext coroutineContext, Function2<? super E, ? super R, ? extends V> function2) {
        return ProduceKt.produce$default(GlobalScope.INSTANCE, coroutineContext, 0, null, ChannelsKt.consumesAll(receiveChannel, receiveChannel2), new C32432(receiveChannel2, receiveChannel, function2, null), 6, null);
    }

    public static final Function1<Throwable, Unit> consumes(final ReceiveChannel<?> receiveChannel) {
        return new Function1<Throwable, Unit>() { // from class: kotlinx.coroutines.channels.ChannelsKt__DeprecatedKt.consumes.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(Throwable th) {
                invoke2(th);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(Throwable th) {
                ChannelsKt.cancelConsumed(receiveChannel, th);
            }
        };
    }
}
