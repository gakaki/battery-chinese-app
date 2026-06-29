package io.dcloud.feature.utsplugin;

import android.app.Activity;
import android.content.Intent;
import android.text.TextUtils;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.bridge.JSCallback;
import com.taobao.weex.bridge.WXBridgeManager;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.message.EnumUniqueID;
import io.dcloud.common.DHInterface.message.IObserveAble;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.AppConsoleLogUtil;
import io.dcloud.common.util.ErrorDialogUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.uniapp.AbsSDKInstance;
import io.dcloud.feature.uniapp.annotation.UniJSMethod;
import io.dcloud.feature.uniapp.common.UniModule;
import io.dcloud.uts.NumberKt$$ExternalSyntheticBackport0;
import io.dcloud.uts.UTSAndroid;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSJSONObject;
import io.dcloud.uts.android.AndroidUTSContext;
import java.lang.reflect.Field;
import java.lang.reflect.GenericDeclaration;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Parameter;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.ArrayIteratorKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KCallable;
import kotlin.reflect.KClass;
import kotlin.reflect.KFunction;
import kotlin.reflect.KParameter;
import kotlin.reflect.KProperty;
import kotlin.reflect.full.KClasses;
import kotlin.reflect.jvm.ReflectJvmMapping;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineExceptionHandler;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: UTSProxyModule.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u0086\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0015\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\u0018\u0000 :2\u00020\u00012\u00020\u0002:\u0003:;<B\u0005¢\u0006\u0002\u0010\u0003J2\u0010\u0004\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u00052\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0002J&\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u00072\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0002J\b\u0010\u0010\u001a\u00020\u0011H\u0016J/\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0010\u0014\u001a\u0006\u0012\u0002\b\u00030\u00052\u000e\u0010\u0015\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00130\u0016H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010\u0017J#\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0097@ø\u0001\u0000¢\u0006\u0002\u0010\u001eJ%\u0010\u001f\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u001dH\u0087@ø\u0001\u0000¢\u0006\u0002\u0010\u001eJ\b\u0010 \u001a\u00020\tH\u0016J\b\u0010!\u001a\u00020\u0019H\u0016J\b\u0010\"\u001a\u00020\u0019H\u0016J\"\u0010#\u001a\u00020\u00192\u0006\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020%2\b\u0010'\u001a\u0004\u0018\u00010(H\u0016J\b\u0010)\u001a\u00020\u0019H\u0016J\b\u0010*\u001a\u00020\u0019H\u0016J+\u0010+\u001a\u00020\u00192\u0006\u0010$\u001a\u00020%2\f\u0010,\u001a\b\u0012\u0004\u0012\u00020\u000b0\u00162\u0006\u0010-\u001a\u00020.H\u0016¢\u0006\u0002\u0010/J:\u00100\u001a\u0004\u0018\u00010\u001b2\u0006\u00101\u001a\u00020\r2\n\u0010\u0006\u001a\u0006\u0012\u0002\b\u00030\u00072\b\u00102\u001a\u0004\u0018\u00010\u00132\b\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0006\u00103\u001a\u000204H\u0002J9\u00105\u001a\u0002H6\"\u0004\b\u0000\u00106*\b\u0012\u0004\u0012\u0002H6072\u0016\u00108\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00130\u0016\"\u0004\u0018\u00010\u0013H\u0087@ø\u0001\u0000¢\u0006\u0002\u00109\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006="}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ProxyModule;", "Lio/dcloud/feature/uniapp/common/UniModule;", "Lio/dcloud/common/DHInterface/message/IObserveAble;", "()V", "findTargetFunc", "Lkotlin/reflect/KFunction;", "javaClazz", "Ljava/lang/Class;", "isCompanion", "", "methodName", "", AbsoluteConst.JSON_KEY_OPTION, "Lio/dcloud/feature/utsplugin/ProxyModule$InputOption;", "findTargetMethod", "Ljava/lang/reflect/Method;", "getActionObserverID", "Lio/dcloud/common/DHInterface/message/EnumUniqueID;", "getFunctionExecuteRet", "", "targetFunction", "paramArray", "", "(Lkotlin/reflect/KFunction;[Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "invokeAsync", "", "options", "Lcom/alibaba/fastjson/JSONObject;", WXBridgeManager.METHOD_CALLBACK, "Lcom/taobao/weex/bridge/JSCallback;", "(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "invokeSync", "onActivityBack", "onActivityDestroy", "onActivityPause", "onActivityResult", WXModule.REQUEST_CODE, "", WXModule.RESULT_CODE, "data", "Landroid/content/Intent;", "onActivityResume", "onActivityStop", "onRequestPermissionsResult", "permissions", WXModule.GRANT_RESULTS, "", "(I[Ljava/lang/String;[I)V", "wrapDoTypeAction", "inputOption", "targetInstance", "errRet", "Lio/dcloud/feature/utsplugin/ReturnResult;", "callSuspend", "R", "Lkotlin/reflect/KCallable;", "args", "(Lkotlin/reflect/KCallable;[Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "Companion", "InputOption", "ModuleChecker", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class ProxyModule extends UniModule implements IObserveAble {
    private static int instanceDynamicId;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static Map<Integer, Object> utsInstances = new LinkedHashMap();

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$callSuspend$1 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7527k = 3, m7528mv = {1, 8, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule", m7540f = "UTSProxyModule.kt", m7541i = {0, 0}, m7542l = {1041}, m7543m = "callSuspend", m7544n = {"$this$callSuspend", "args"}, m7545s = {"L$0", "L$1"})
    static final class C22931<R> extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C22931(Continuation<? super C22931> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ProxyModule.this.callSuspend(null, null, this);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$getFunctionExecuteRet$1 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7527k = 3, m7528mv = {1, 8, 0}, m7530xi = 48)
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {633, 634, 636}, m7543m = "getFunctionExecuteRet", m7544n = {}, m7545s = {})
    static final class C22941 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C22941(Continuation<? super C22941> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ProxyModule.this.getFunctionExecuteRet(null, null, this);
        }
    }

    @Override // com.taobao.weex.common.WXModule
    public void onActivityDestroy() {
    }

    @Override // com.taobao.weex.common.WXModule
    public void onActivityPause() {
        Iterator<Function0<Unit>> it = AndroidUTSContext.INSTANCE.getPauseListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke();
        }
    }

    @Override // com.taobao.weex.common.WXModule
    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        Iterator<Function3<Integer, Integer, Intent, Unit>> it = AndroidUTSContext.INSTANCE.getOnActivityResultListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke(Integer.valueOf(requestCode), Integer.valueOf(resultCode), data);
        }
    }

    @Override // com.taobao.weex.common.WXModule
    public void onActivityResume() {
        Iterator<Function0<Unit>> it = AndroidUTSContext.INSTANCE.getResumeListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke();
        }
    }

    @Override // com.taobao.weex.common.WXModule
    public void onActivityStop() {
        super.onActivityStop();
        Iterator<Function0<Unit>> it = AndroidUTSContext.INSTANCE.getStopListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke();
        }
    }

    @Override // com.taobao.weex.common.WXModule
    public boolean onActivityBack() {
        Iterator<Function0<Unit>> it = AndroidUTSContext.INSTANCE.getBackListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke();
        }
        return false;
    }

    @Override // com.taobao.weex.common.WXModule
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(grantResults, "grantResults");
        List listMutableListOf = CollectionsKt.mutableListOf(Arrays.copyOf(permissions, permissions.length));
        ArrayList arrayList = new ArrayList();
        for (int i : grantResults) {
            arrayList.add(Integer.valueOf(i));
        }
        Iterator<Function3<Integer, UTSArray<String>, UTSArray<Number>, Unit>> it = AndroidUTSContext.INSTANCE.getPermissionsResultListenFunc().iterator();
        while (it.hasNext()) {
            it.next().invoke(Integer.valueOf(requestCode), UTSArray.INSTANCE.fromNative(listMutableListOf), UTSArray.INSTANCE.fromNative(arrayList));
        }
    }

    private final Method findTargetMethod(Class<?> javaClazz, String methodName, InputOption option) {
        Method[] methods = javaClazz.getMethods();
        Intrinsics.checkNotNullExpressionValue(methods, "methods");
        Method method = null;
        for (Method method2 : methods) {
            if (Intrinsics.areEqual(methodName, method2.getName()) && option.getParamArray().size() == NumberKt$$ExternalSyntheticBackport0.m7514m(method2)) {
                int iM7514m = NumberKt$$ExternalSyntheticBackport0.m7514m(method2);
                boolean z = true;
                for (int i = 0; i < iM7514m; i++) {
                    if (!method2.getParameterTypes()[i].isInstance(option.getParamArray().get(i))) {
                        z = false;
                    }
                }
                method = method2;
                if (z) {
                    break;
                }
            }
        }
        return method;
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x00a3  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final KFunction<?> findTargetFunc(Class<?> javaClazz, boolean isCompanion, String methodName, InputOption option) throws InvocationTargetException {
        List<KParameter> parameters;
        if (isCompanion) {
            KClass<?> companionObject = KClasses.getCompanionObject(JvmClassMappingKt.getKotlinClass(javaClazz));
            Intrinsics.checkNotNull(companionObject);
            for (KFunction<?> kFunction : KClasses.getMemberFunctions(companionObject)) {
                if (Intrinsics.areEqual(methodName, kFunction.getName())) {
                    return kFunction;
                }
            }
            return null;
        }
        Method[] methods = javaClazz.getMethods();
        Intrinsics.checkNotNullExpressionValue(methods, "methods");
        int length = methods.length;
        Method method = null;
        Method method2 = null;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            Method itemMethod = methods[i];
            if (Intrinsics.areEqual(methodName, itemMethod.getName())) {
                if (option.getParamArray().size() == 0) {
                    Intrinsics.checkNotNullExpressionValue(itemMethod, "itemMethod");
                    KFunction<?> kotlinFunction = ReflectJvmMapping.getKotlinFunction(itemMethod);
                    if (kotlinFunction != null && (parameters = kotlinFunction.getParameters()) != null) {
                        List<KParameter> list = parameters;
                        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
                        int i2 = 0;
                        for (KParameter kParameter : list) {
                            if (!kParameter.getType().isMarkedNullable() && !kParameter.isOptional()) {
                                i2++;
                            }
                            arrayList.add(Unit.INSTANCE);
                        }
                        if (i2 != 0) {
                            if (option.getParamArray().size() == NumberKt$$ExternalSyntheticBackport0.m7514m(itemMethod)) {
                                int iM7514m = NumberKt$$ExternalSyntheticBackport0.m7514m(itemMethod);
                                boolean z = true;
                                for (int i3 = 0; i3 < iM7514m; i3++) {
                                    if (!itemMethod.getParameterTypes()[i3].isInstance(option.getParamArray().get(i3))) {
                                        z = false;
                                    }
                                }
                                if (z) {
                                    method = itemMethod;
                                    method2 = method;
                                    break;
                                }
                            } else {
                                method2 = itemMethod;
                            }
                        }
                    }
                    method = itemMethod;
                    method2 = method;
                }
            }
            i++;
        }
        if (method != null) {
            return ReflectJvmMapping.getKotlinFunction(method);
        }
        if (method2 != null) {
            return ReflectJvmMapping.getKotlinFunction(method2);
        }
        return null;
    }

    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010%\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J(\u0010\u000f\u001a\b\u0012\u0002\b\u0003\u0018\u00010\u00102\n\u0010\u0011\u001a\u0006\u0012\u0002\b\u00030\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR&\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00010\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000e¨\u0006\u0017"}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ProxyModule$Companion;", "", "()V", "instanceDynamicId", "", "getInstanceDynamicId", "()I", "setInstanceDynamicId", "(I)V", "utsInstances", "", "getUtsInstances", "()Ljava/util/Map;", "setUtsInstances", "(Ljava/util/Map;)V", "findTargetField", "Lkotlin/reflect/KCallable;", "javaClazz", "Ljava/lang/Class;", "isCompanion", "", "methodName", "", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final int getInstanceDynamicId() {
            return ProxyModule.instanceDynamicId;
        }

        public final void setInstanceDynamicId(int i) {
            ProxyModule.instanceDynamicId = i;
        }

        public final Map<Integer, Object> getUtsInstances() {
            return ProxyModule.utsInstances;
        }

        public final void setUtsInstances(Map<Integer, Object> map) {
            Intrinsics.checkNotNullParameter(map, "<set-?>");
            ProxyModule.utsInstances = map;
        }

        public final KCallable<?> findTargetField(Class<?> javaClazz, boolean isCompanion, String methodName) {
            Field[] declaredFields;
            Collection<KProperty> memberProperties;
            Intrinsics.checkNotNullParameter(javaClazz, "javaClazz");
            Intrinsics.checkNotNullParameter(methodName, "methodName");
            if (isCompanion) {
                KClass<?> companionObject = KClasses.getCompanionObject(JvmClassMappingKt.getKotlinClass(javaClazz));
                Intrinsics.checkNotNull(companionObject);
                for (KCallable<?> kCallable : companionObject.getMembers()) {
                    if (Intrinsics.areEqual(methodName, kCallable.getName())) {
                        return kCallable;
                    }
                }
                return null;
            }
            try {
                memberProperties = KClasses.getMemberProperties(JvmClassMappingKt.getKotlinClass(javaClazz));
                declaredFields = null;
            } catch (Exception unused) {
                declaredFields = javaClazz.getDeclaredFields();
                memberProperties = null;
            }
            if (memberProperties != null) {
                for (KProperty kProperty : memberProperties) {
                    if (Intrinsics.areEqual(methodName, kProperty.getName())) {
                        return kProperty;
                    }
                }
                return null;
            }
            if (declaredFields == null || declaredFields.length == 0) {
                return null;
            }
            Iterator it = ArrayIteratorKt.iterator(declaredFields);
            while (it.hasNext()) {
                Field field = (Field) it.next();
                if (Intrinsics.areEqual(methodName, field.getName())) {
                    return ReflectJvmMapping.getKotlinProperty(field);
                }
            }
            return null;
        }
    }

    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0017\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0006\u00108\u001a\u00020\u0006J\u0006\u00109\u001a\u00020\u0006J\u0006\u0010:\u001a\u00020\u0019J*\u0010;\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00010<2\u0006\u0010=\u001a\u00020>2\b\u0010?\u001a\u0004\u0018\u00010@2\b\b\u0002\u0010\u001f\u001a\u00020\u0019J0\u0010;\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00010<2\n\u0010=\u001a\u0006\u0012\u0002\b\u00030A2\b\u0010?\u001a\u0004\u0018\u00010@2\b\b\u0002\u0010\u001f\u001a\u00020\u0019H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000bR\u001a\u0010\f\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\t\"\u0004\b\u000e\u0010\u000bR\u001a\u0010\u000f\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0010\u0010\t\"\u0004\b\u0011\u0010\u000bR\u001a\u0010\u0012\u001a\u00020\u0013X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u00020\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u001a\"\u0004\b\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u00020\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001d\u0010\u001a\"\u0004\b\u001e\u0010\u001cR\u001a\u0010\u001f\u001a\u00020\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001f\u0010\u001a\"\u0004\b \u0010\u001cR\u001a\u0010!\u001a\u00020\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\u001a\"\u0004\b\"\u0010\u001cR\u001a\u0010#\u001a\u00020$X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b%\u0010&\"\u0004\b'\u0010(R\u001a\u0010)\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b*\u0010\t\"\u0004\b+\u0010\u000bR\u001a\u0010,\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b-\u0010\t\"\u0004\b.\u0010\u000bR\u001a\u0010/\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b0\u0010\t\"\u0004\b1\u0010\u000bR\u001a\u00102\u001a\u00020$X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b3\u0010&\"\u0004\b4\u0010(R\u001a\u00105\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b6\u0010\t\"\u0004\b7\u0010\u000b¨\u0006B"}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ProxyModule$InputOption;", "", "options", "Lcom/alibaba/fastjson/JSONObject;", "(Lcom/alibaba/fastjson/JSONObject;)V", "checkErrorMsg", "", "className", "getClassName", "()Ljava/lang/String;", "setClassName", "(Ljava/lang/String;)V", "inputModuleName", "getInputModuleName", "setInputModuleName", "inputModuleType", "getInputModuleType", "setInputModuleType", "instanceId", "", "getInstanceId", "()I", "setInstanceId", "(I)V", "isCompanion", "", "()Z", "setCompanion", "(Z)V", "isConstructor", "setConstructor", "isField", "setField", "isInstanceAction", "setInstanceAction", "methodArray", "Lcom/alibaba/fastjson/JSONArray;", "getMethodArray", "()Lcom/alibaba/fastjson/JSONArray;", "setMethodArray", "(Lcom/alibaba/fastjson/JSONArray;)V", "methodName", "getMethodName", "setMethodName", "moduleName", "getModuleName", "setModuleName", "packageName", "getPackageName", "setPackageName", "paramArray", "getParamArray", "setParamArray", "type", "getType", "setType", "getErrorMsg", "getInputFlag", "isValid", "obtainParamsWithDefault", "", "targetFunction", "Ljava/lang/reflect/Method;", WXBridgeManager.METHOD_CALLBACK, "Lcom/taobao/weex/bridge/JSCallback;", "Lkotlin/reflect/KFunction;", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
    public static final class InputOption {
        private String checkErrorMsg;
        private String className;
        private String inputModuleName;
        private String inputModuleType;
        private int instanceId;
        private boolean isCompanion;
        private boolean isConstructor;
        private boolean isField;
        private boolean isInstanceAction;
        private JSONArray methodArray;
        private String methodName;
        private String moduleName;
        private String packageName;
        private JSONArray paramArray;
        private String type;

        public final String getClassName() {
            return this.className;
        }

        /* JADX INFO: renamed from: getErrorMsg, reason: from getter */
        public final String getCheckErrorMsg() {
            return this.checkErrorMsg;
        }

        public final String getInputModuleName() {
            return this.inputModuleName;
        }

        public final String getInputModuleType() {
            return this.inputModuleType;
        }

        public final int getInstanceId() {
            return this.instanceId;
        }

        public final JSONArray getMethodArray() {
            return this.methodArray;
        }

        public final String getMethodName() {
            return this.methodName;
        }

        public final String getModuleName() {
            return this.moduleName;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public final JSONArray getParamArray() {
            return this.paramArray;
        }

        public final String getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: isCompanion, reason: from getter */
        public final boolean getIsCompanion() {
            return this.isCompanion;
        }

        /* JADX INFO: renamed from: isConstructor, reason: from getter */
        public final boolean getIsConstructor() {
            return this.isConstructor;
        }

        /* JADX INFO: renamed from: isField, reason: from getter */
        public final boolean getIsField() {
            return this.isField;
        }

        /* JADX INFO: renamed from: isInstanceAction, reason: from getter */
        public final boolean getIsInstanceAction() {
            return this.isInstanceAction;
        }

        public final void setClassName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.className = str;
        }

        public final void setCompanion(boolean z) {
            this.isCompanion = z;
        }

        public final void setConstructor(boolean z) {
            this.isConstructor = z;
        }

        public final void setField(boolean z) {
            this.isField = z;
        }

        public final void setInputModuleName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.inputModuleName = str;
        }

        public final void setInputModuleType(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.inputModuleType = str;
        }

        public final void setInstanceAction(boolean z) {
            this.isInstanceAction = z;
        }

        public final void setInstanceId(int i) {
            this.instanceId = i;
        }

        public final void setMethodArray(JSONArray jSONArray) {
            Intrinsics.checkNotNullParameter(jSONArray, "<set-?>");
            this.methodArray = jSONArray;
        }

        public final void setMethodName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.methodName = str;
        }

        public final void setModuleName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.moduleName = str;
        }

        public final void setPackageName(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.packageName = str;
        }

        public final void setParamArray(JSONArray jSONArray) {
            Intrinsics.checkNotNullParameter(jSONArray, "<set-?>");
            this.paramArray = jSONArray;
        }

        public final void setType(String str) {
            Intrinsics.checkNotNullParameter(str, "<set-?>");
            this.type = str;
        }

        public InputOption(JSONObject options) {
            Intrinsics.checkNotNullParameter(options, "options");
            this.packageName = "";
            this.className = "";
            this.methodName = "";
            this.paramArray = new JSONArray();
            this.methodArray = new JSONArray();
            this.moduleName = "";
            this.inputModuleName = "";
            this.inputModuleType = "";
            this.type = "";
            this.checkErrorMsg = "";
            if (options.containsKey("moduleName")) {
                Object obj = options.get("moduleName");
                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlin.String");
                this.inputModuleName = (String) obj;
            }
            if (options.containsKey("moduleType")) {
                Object obj2 = options.get("moduleType");
                Intrinsics.checkNotNull(obj2, "null cannot be cast to non-null type kotlin.String");
                this.inputModuleType = (String) obj2;
            }
            if (options.containsKey("package")) {
                Object obj3 = options.get("package");
                Intrinsics.checkNotNull(obj3, "null cannot be cast to non-null type kotlin.String");
                this.packageName = (String) obj3;
            }
            if (options.containsKey("class")) {
                Object obj4 = options.get("class");
                Intrinsics.checkNotNull(obj4, "null cannot be cast to non-null type kotlin.String");
                this.className = (String) obj4;
            }
            if (options.containsKey("params")) {
                Object obj5 = options.get("params");
                Intrinsics.checkNotNull(obj5, "null cannot be cast to non-null type com.alibaba.fastjson.JSONArray");
                this.paramArray = (JSONArray) obj5;
                this.isField = false;
            } else {
                this.isField = true;
            }
            if (options.containsKey("name")) {
                Object obj6 = options.get("name");
                Intrinsics.checkNotNull(obj6, "null cannot be cast to non-null type kotlin.String");
                this.methodName = (String) obj6;
            }
            if (options.containsKey("id")) {
                Object obj7 = options.get("id");
                Intrinsics.checkNotNull(obj7, "null cannot be cast to non-null type kotlin.Int");
                this.instanceId = ((Integer) obj7).intValue();
                this.isInstanceAction = true;
                this.moduleName = this.methodName;
            } else {
                this.isInstanceAction = false;
                if (options.containsKey("companion")) {
                    Object obj8 = options.get("companion");
                    Intrinsics.checkNotNull(obj8, "null cannot be cast to non-null type kotlin.Boolean");
                    this.isCompanion = ((Boolean) obj8).booleanValue();
                } else {
                    this.isCompanion = false;
                }
                if (!this.isField && Intrinsics.areEqual("constructor", this.methodName)) {
                    this.isConstructor = true;
                }
                this.moduleName = String.valueOf(this.packageName);
                if (!TextUtils.isEmpty(this.className)) {
                    this.moduleName = this.packageName + Operators.DOT + this.className;
                }
            }
            if (options.containsKey("method")) {
                JSONArray jSONArray = options.getJSONArray("method");
                Intrinsics.checkNotNullExpressionValue(jSONArray, "options.getJSONArray(\"method\")");
                this.methodArray = jSONArray;
            }
            if (options.containsKey("type")) {
                String string = options.getString("type");
                Intrinsics.checkNotNullExpressionValue(string, "options.getString(\"type\")");
                this.type = string;
            }
        }

        public static /* synthetic */ List obtainParamsWithDefault$default(InputOption inputOption, Method method, JSCallback jSCallback, boolean z, int i, Object obj) {
            if ((i & 4) != 0) {
                z = false;
            }
            return inputOption.obtainParamsWithDefault(method, jSCallback, z);
        }

        /* JADX WARN: Removed duplicated region for block: B:16:0x007b  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x00a3  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final List<Object> obtainParamsWithDefault(Method targetFunction, JSCallback callback, boolean isField) {
            Type[] actualTypeArguments;
            String name;
            Intrinsics.checkNotNullParameter(targetFunction, "targetFunction");
            ArrayList arrayList = new ArrayList();
            if (targetFunction.getParameters().length > 0) {
                Parameter[] parameters = targetFunction.getParameters();
                Intrinsics.checkNotNullExpressionValue(parameters, "targetFunction.parameters");
                int i = 0;
                int i2 = 0;
                for (Parameter parameter : parameters) {
                    if (isField) {
                        name = parameter.getType().toString();
                        Intrinsics.checkNotNullExpressionValue(name, "perParam.type.toString()");
                    } else if (parameter.getType() != null) {
                        Class type = parameter.getType();
                        Intrinsics.checkNotNull(type, "null cannot be cast to non-null type java.lang.Class<*>");
                        name = type.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "perParam.type as Class<*>).name");
                    } else {
                        String typeName = parameter.getType().getTypeName();
                        Intrinsics.checkNotNullExpressionValue(typeName, "perParam.type.typeName");
                        GenericDeclaration type2 = parameter.getType();
                        Intrinsics.checkNotNull(type2, "null cannot be cast to non-null type java.lang.reflect.ParameterizedType");
                        actualTypeArguments = ((ParameterizedType) type2).getActualTypeArguments();
                        name = typeName;
                        ParamConvertHelper paramConvertHelper = new ParamConvertHelper(name, actualTypeArguments, callback);
                        if (i < this.paramArray.size()) {
                            Object obj = this.methodArray.get(i2);
                            Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type com.alibaba.fastjson.JSONObject");
                            JSONObject jSONObject = (JSONObject) obj;
                            if (jSONObject.get("default") == null) {
                                arrayList.add(null);
                            } else {
                                Object obj2 = jSONObject.get("default");
                                Intrinsics.checkNotNull(obj2);
                                arrayList.add(paramConvertHelper.getInstance(obj2));
                            }
                        } else {
                            arrayList.add(paramConvertHelper.getInstance(this.paramArray.get(i)));
                            i++;
                        }
                        i2++;
                    }
                    actualTypeArguments = null;
                    ParamConvertHelper paramConvertHelper2 = new ParamConvertHelper(name, actualTypeArguments, callback);
                    if (i < this.paramArray.size()) {
                    }
                    i2++;
                }
            }
            return arrayList;
        }

        public static /* synthetic */ List obtainParamsWithDefault$default(InputOption inputOption, KFunction kFunction, JSCallback jSCallback, boolean z, int i, Object obj) {
            if ((i & 4) != 0) {
                z = false;
            }
            return inputOption.obtainParamsWithDefault((KFunction<?>) kFunction, jSCallback, z);
        }

        /* JADX WARN: Removed duplicated region for block: B:20:0x009d  */
        /* JADX WARN: Removed duplicated region for block: B:24:0x00c7  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public List<Object> obtainParamsWithDefault(KFunction<?> targetFunction, JSCallback callback, boolean isField) {
            Type[] actualTypeArguments;
            String name;
            Intrinsics.checkNotNullParameter(targetFunction, "targetFunction");
            ArrayList arrayList = new ArrayList();
            if (targetFunction.getParameters().size() > 0) {
                int i = 0;
                int i2 = 0;
                for (KParameter kParameter : targetFunction.getParameters()) {
                    if (kParameter.getKind() != KParameter.Kind.INSTANCE) {
                        if (isField) {
                            name = kParameter.getType().toString();
                        } else if (ReflectJvmMapping.getJavaType(kParameter.getType()) instanceof Class) {
                            Type javaType = ReflectJvmMapping.getJavaType(kParameter.getType());
                            Intrinsics.checkNotNull(javaType, "null cannot be cast to non-null type java.lang.Class<*>");
                            name = ((Class) javaType).getName();
                            Intrinsics.checkNotNullExpressionValue(name, "perParam.type.javaType as Class<*>).name");
                        } else {
                            String typeName = ReflectJvmMapping.getJavaType(kParameter.getType()).getTypeName();
                            Intrinsics.checkNotNullExpressionValue(typeName, "perParam.type.javaType.typeName");
                            Type javaType2 = ReflectJvmMapping.getJavaType(kParameter.getType());
                            Intrinsics.checkNotNull(javaType2, "null cannot be cast to non-null type java.lang.reflect.ParameterizedType");
                            actualTypeArguments = ((ParameterizedType) javaType2).getActualTypeArguments();
                            name = typeName;
                            ParamConvertHelper paramConvertHelper = new ParamConvertHelper(name, actualTypeArguments, callback);
                            if (i2 < this.paramArray.size()) {
                                Object obj = this.methodArray.get(i);
                                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type com.alibaba.fastjson.JSONObject");
                                JSONObject jSONObject = (JSONObject) obj;
                                if (jSONObject.get("default") == null) {
                                    arrayList.add(null);
                                } else {
                                    Object obj2 = jSONObject.get("default");
                                    Intrinsics.checkNotNull(obj2);
                                    arrayList.add(paramConvertHelper.getInstance(obj2));
                                }
                            } else {
                                arrayList.add(paramConvertHelper.getInstance(this.paramArray.get(i2)));
                                i2++;
                            }
                        }
                        actualTypeArguments = null;
                        ParamConvertHelper paramConvertHelper2 = new ParamConvertHelper(name, actualTypeArguments, callback);
                        if (i2 < this.paramArray.size()) {
                        }
                    }
                    i++;
                }
            }
            return arrayList;
        }

        public final String getInputFlag() {
            return Operators.ARRAY_START_STR + this.moduleName + '-' + this.methodName + Operators.ARRAY_END;
        }

        public final boolean isValid() {
            if (!TextUtils.isEmpty(this.packageName) && !StringsKt.startsWith$default(this.packageName, "uts.sdk.modules", false, 2, (Object) null) && !StringsKt.startsWith$default(this.packageName, "uts.sdk", false, 2, (Object) null) && !StringsKt.startsWith$default(this.packageName, "uts.modules", false, 2, (Object) null)) {
                return false;
            }
            if (this.isInstanceAction) {
                return true;
            }
            if (!TextUtils.isEmpty(this.moduleName) && !TextUtils.isEmpty(this.methodName)) {
                return true;
            }
            this.checkErrorMsg = "param is null " + this.moduleName + ' ' + this.methodName;
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0065 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object getFunctionExecuteRet(KFunction<?> kFunction, Object[] objArr, Continuation<Object> continuation) {
        C22941 c22941;
        if (continuation instanceof C22941) {
            c22941 = (C22941) continuation;
            if ((c22941.label & Integer.MIN_VALUE) != 0) {
                c22941.label -= Integer.MIN_VALUE;
            } else {
                c22941 = new C22941(continuation);
            }
        }
        Object objCallSuspend = c22941.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c22941.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objCallSuspend);
            if (kFunction.isSuspend()) {
                Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
                c22941.label = 1;
                objCallSuspend = callSuspend(kFunction, objArrCopyOf, c22941);
                if (objCallSuspend == coroutine_suspended) {
                    return coroutine_suspended;
                }
                Intrinsics.checkNotNull(objCallSuspend, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                c22941.label = 2;
                objCallSuspend = ((Deferred) objCallSuspend).await(c22941);
                if (objCallSuspend != coroutine_suspended) {
                }
            } else {
                Object[] objArrCopyOf2 = Arrays.copyOf(objArr, objArr.length);
                c22941.label = 3;
                objCallSuspend = callSuspend(kFunction, objArrCopyOf2, c22941);
                if (objCallSuspend == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i == 1) {
            ResultKt.throwOnFailure(objCallSuspend);
            Intrinsics.checkNotNull(objCallSuspend, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
            c22941.label = 2;
            objCallSuspend = ((Deferred) objCallSuspend).await(c22941);
            if (objCallSuspend != coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 2 && i != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objCallSuspend);
        }
        return objCallSuspend;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final JSONObject wrapDoTypeAction(InputOption inputOption, Class<?> javaClazz, Object targetInstance, JSCallback callback, ReturnResult errRet) {
        String strValueOf;
        String methodName = inputOption.getMethodName();
        if (StringsKt.equals("setter", inputOption.getType(), true)) {
            StringBuilder sb = new StringBuilder("set");
            if (methodName.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = methodName.charAt(0);
                if (Character.isLowerCase(cCharAt)) {
                    Locale locale = Locale.getDefault();
                    Intrinsics.checkNotNullExpressionValue(locale, "getDefault()");
                    strValueOf = CharsKt.titlecase(cCharAt, locale);
                } else {
                    strValueOf = String.valueOf(cCharAt);
                }
                sb2.append((Object) strValueOf);
                String strSubstring = methodName.substring(1);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String).substring(startIndex)");
                sb2.append(strSubstring);
                methodName = sb2.toString();
            }
            sb.append(methodName);
            Method methodFindTargetMethod = findTargetMethod(javaClazz, sb.toString(), inputOption);
            if (methodFindTargetMethod == null) {
                errRet.updateError("method not found:" + inputOption.getInputFlag());
                return errRet.toJSON();
            }
            List listObtainParamsWithDefault$default = InputOption.obtainParamsWithDefault$default(inputOption, methodFindTargetMethod, callback, false, 4, (Object) null);
            Ref.ObjectRef objectRef = new Ref.ObjectRef();
            try {
                BuildersKt__BuildersKt.runBlocking$default(null, new C22992(objectRef, errRet, methodFindTargetMethod, targetInstance, listObtainParamsWithDefault$default, null), 1, null);
            } catch (Exception e) {
                objectRef.element = null;
                if (e.getCause() != null) {
                    errRet.updateError("targetMethod error::" + e.getCause());
                } else {
                    errRet.updateError("targetMethod error::" + e);
                }
            }
            if (objectRef.element != 0) {
                if (objectRef.element instanceof UTSJSONObject) {
                    T t = objectRef.element;
                    Intrinsics.checkNotNull(t, "null cannot be cast to non-null type io.dcloud.uts.UTSJSONObject");
                    errRet.updateJSON(((UTSJSONObject) t).toJSONObject());
                } else {
                    errRet.updateJSON(objectRef.element);
                }
                errRet.toJSON();
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$wrapDoTypeAction$2 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "Lkotlinx/coroutines/Job;", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$wrapDoTypeAction$2", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C22992 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Job>, Object> {
        final /* synthetic */ ReturnResult $errRet;
        final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
        final /* synthetic */ List<Object> $paramList;
        final /* synthetic */ Object $targetInstance;
        final /* synthetic */ Method $targetMethod;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C22992(Ref.ObjectRef<Object> objectRef, ReturnResult returnResult, Method method, Object obj, List<Object> list, Continuation<? super C22992> continuation) {
            super(2, continuation);
            this.$executeRet = objectRef;
            this.$errRet = returnResult;
            this.$targetMethod = method;
            this.$targetInstance = obj;
            this.$paramList = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C22992 c22992 = new C22992(this.$executeRet, this.$errRet, this.$targetMethod, this.$targetInstance, this.$paramList, continuation);
            c22992.L$0 = obj;
            return c22992;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Job> continuation) {
            return ((C22992) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                return BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.L$0, new ProxyModule$wrapDoTypeAction$2$invokeSuspend$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.INSTANCE, this.$executeRet, this.$errRet), null, new AnonymousClass2(this.$executeRet, this.$targetMethod, this.$targetInstance, this.$paramList, null), 2, null);
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }

        /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$wrapDoTypeAction$2$2, reason: invalid class name */
        /* JADX INFO: compiled from: UTSProxyModule.kt */
        @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
        @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$wrapDoTypeAction$2$2", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
            final /* synthetic */ List<Object> $paramList;
            final /* synthetic */ Object $targetInstance;
            final /* synthetic */ Method $targetMethod;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(Ref.ObjectRef<Object> objectRef, Method method, Object obj, List<Object> list, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$executeRet = objectRef;
                this.$targetMethod = method;
                this.$targetInstance = obj;
                this.$paramList = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$executeRet, this.$targetMethod, this.$targetInstance, this.$paramList, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.Object] */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label == 0) {
                    ResultKt.throwOnFailure(obj);
                    Ref.ObjectRef<Object> objectRef = this.$executeRet;
                    Method method = this.$targetMethod;
                    Object obj2 = this.$targetInstance;
                    Object[] array = this.$paramList.toArray(new Object[0]);
                    objectRef.element = method.invoke(obj2, Arrays.copyOf(array, array.length));
                    return Unit.INSTANCE;
                }
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, io.dcloud.feature.utsplugin.ReturnResult] */
    /* JADX WARN: Type inference failed for: r0v18, types: [T, kotlin.reflect.KFunction] */
    /* JADX WARN: Type inference failed for: r0v38, types: [T, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v60, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r2v14, types: [T, kotlin.reflect.KFunction] */
    /* JADX WARN: Type inference failed for: r2v4, types: [T, java.util.List] */
    @UniJSMethod(uiThread = false)
    public final Object invokeSync(JSONObject jSONObject, JSCallback jSCallback, Continuation<Object> continuation) {
        ExceptionInInitializerError exceptionInInitializerError;
        Class<?> cls;
        boolean zIsFieldMethod;
        Object objCall;
        String str;
        T t;
        String str2;
        Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = new ReturnResult();
        AndroidUTSContext androidUTSContext = AndroidUTSContext.INSTANCE;
        AbsSDKInstance mUniSDKInstance = this.mUniSDKInstance;
        Intrinsics.checkNotNullExpressionValue(mUniSDKInstance, "mUniSDKInstance");
        androidUTSContext.initContext(mUniSDKInstance);
        InputOption inputOption = new InputOption(jSONObject);
        try {
        } catch (Exception e) {
            e = e;
        }
        if (!inputOption.isValid()) {
            ((ReturnResult) objectRef.element).updateError(inputOption.getCheckErrorMsg());
            return ((ReturnResult) objectRef.element).toJSON();
        }
        try {
            if (inputOption.getIsInstanceAction()) {
                if (utsInstances.get(Boxing.boxInt(inputOption.getInstanceId())) == null) {
                    throw new Exception("instance does not exists");
                }
                Object obj = utsInstances.get(Boxing.boxInt(inputOption.getInstanceId()));
                Intrinsics.checkNotNull(obj);
                Class<?> cls2 = obj.getClass();
                Object obj2 = utsInstances.get(Boxing.boxInt(inputOption.getInstanceId()));
                if (inputOption.getIsField()) {
                    Companion companion = INSTANCE;
                    Intrinsics.checkNotNull(obj2);
                    KCallable<?> kCallableFindTargetField = companion.findTargetField(obj2.getClass(), false, inputOption.getMethodName());
                    if (kCallableFindTargetField == null) {
                        ((ReturnResult) objectRef.element).updateError("field not found:" + inputOption.getInputFlag());
                        return ((ReturnResult) objectRef.element).toJSON();
                    }
                    ((ReturnResult) objectRef.element).updateJSON(kCallableFindTargetField.call(obj2));
                    return ((ReturnResult) objectRef.element).toJSON();
                }
                if (inputOption.getType().length() > 0 && Intrinsics.areEqual(inputOption.getType(), "setter")) {
                    JSONObject jSONObjectWrapDoTypeAction = wrapDoTypeAction(inputOption, cls2, obj2, jSCallback, (ReturnResult) objectRef.element);
                    return jSONObjectWrapDoTypeAction != null ? jSONObjectWrapDoTypeAction : ((ReturnResult) objectRef.element).toJSON();
                }
                KFunction<?> kFunctionFindTargetFunc = findTargetFunc(cls2, false, inputOption.getMethodName(), inputOption);
                if (kFunctionFindTargetFunc == null) {
                    ((ReturnResult) objectRef.element).updateError("method not found:" + inputOption.getInputFlag());
                    return ((ReturnResult) objectRef.element).toJSON();
                }
                Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                objectRef2.element = InputOption.obtainParamsWithDefault$default(inputOption, (KFunction) kFunctionFindTargetFunc, jSCallback, false, 4, (Object) null);
                ((List) objectRef2.element).add(0, obj2);
                Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
                try {
                    str = "targetMethod error::";
                    str2 = "null cannot be cast to non-null type io.dcloud.uts.UTSJSONObject";
                    try {
                        t = 0;
                        try {
                            BuildersKt__BuildersKt.runBlocking$default(null, new C22972(objectRef3, objectRef, inputOption, objectRef2, cls2, this, kFunctionFindTargetFunc, null), 1, null);
                        } catch (Exception e2) {
                            e = e2;
                            objectRef3.element = t;
                            if (e.getCause() != null) {
                                ((ReturnResult) objectRef.element).updateError(str + e.getCause());
                            } else {
                                ((ReturnResult) objectRef.element).updateError(str + e);
                            }
                        }
                    } catch (Exception e3) {
                        e = e3;
                        t = 0;
                    }
                } catch (Exception e4) {
                    e = e4;
                    str = "targetMethod error::";
                    t = 0;
                    str2 = "null cannot be cast to non-null type io.dcloud.uts.UTSJSONObject";
                }
                if (objectRef3.element != 0) {
                    if (objectRef3.element instanceof UTSJSONObject) {
                        T t2 = objectRef3.element;
                        Intrinsics.checkNotNull(t2, str2);
                        ((ReturnResult) objectRef.element).updateJSON(((UTSJSONObject) t2).toJSONObject());
                    } else {
                        ((ReturnResult) objectRef.element).updateJSON(objectRef3.element);
                    }
                } else {
                    return ((ReturnResult) objectRef.element).toJSON();
                }
            } else {
                try {
                    cls = Class.forName(inputOption.getModuleName());
                    exceptionInInitializerError = null;
                } catch (Throwable th) {
                    exceptionInInitializerError = th instanceof ExceptionInInitializerError ? th : null;
                    cls = null;
                }
                if (cls == null) {
                    ModuleChecker moduleChecker = new ModuleChecker(inputOption);
                    if (moduleChecker.shallShowErrorDialog()) {
                        moduleChecker.showErrorDialog();
                    }
                    if (exceptionInInitializerError != null) {
                        ((ReturnResult) objectRef.element).updateError("初始化 " + inputOption.getInputModuleName() + " 失败 - " + exceptionInInitializerError.getException().getMessage());
                    } else {
                        ((ReturnResult) objectRef.element).updateError("error: " + inputOption.getInputModuleName() + " not found.");
                    }
                    return ((ReturnResult) objectRef.element).toJSON();
                }
                if (inputOption.getIsField()) {
                    KCallable<?> kCallableFindTargetField2 = INSTANCE.findTargetField(cls, inputOption.getIsCompanion(), inputOption.getMethodName());
                    if (kCallableFindTargetField2 == null) {
                        ((ReturnResult) objectRef.element).updateError("field not found:" + inputOption.getInputFlag());
                        return ((ReturnResult) objectRef.element).toJSON();
                    }
                    ((ReturnResult) objectRef.element).updateJSON(inputOption.getIsCompanion() ? kCallableFindTargetField2.call(KClasses.getCompanionObjectInstance(JvmClassMappingKt.getKotlinClass(cls))) : kCallableFindTargetField2.call(cls));
                    return ((ReturnResult) objectRef.element).toJSON();
                }
                if (inputOption.getIsConstructor()) {
                    Collection constructors = JvmClassMappingKt.getKotlinClass(cls).getConstructors();
                    if (constructors.isEmpty()) {
                        objCall = cls.newInstance();
                        Intrinsics.checkNotNullExpressionValue(objCall, "javaClazz.newInstance()");
                    } else {
                        KFunction kFunction = ((KFunction[]) constructors.toArray(new KFunction[0]))[0];
                        Object[] array = InputOption.obtainParamsWithDefault$default(inputOption, kFunction, jSCallback, false, 4, (Object) null).toArray(new Object[0]);
                        objCall = kFunction.call(Arrays.copyOf(array, array.length));
                        Intrinsics.checkNotNullExpressionValue(objCall, "targetFunction.call(*paramArray)");
                    }
                    int i = instanceDynamicId + 1;
                    instanceDynamicId = i;
                    utsInstances.put(Boxing.boxInt(i), objCall);
                    ((ReturnResult) objectRef.element).updateJSON(Boxing.boxInt(instanceDynamicId));
                    return objectRef.element;
                }
                Ref.ObjectRef objectRef4 = new Ref.ObjectRef();
                objectRef4.element = findTargetFunc(cls, inputOption.getIsCompanion(), inputOption.getMethodName(), inputOption);
                FieldMethodDetector fieldMethodDetector = new FieldMethodDetector(cls, inputOption);
                if (objectRef4.element == 0) {
                    fieldMethodDetector.init();
                    zIsFieldMethod = fieldMethodDetector.isFieldMethod();
                    objectRef4.element = fieldMethodDetector.getTargetFunction();
                } else {
                    zIsFieldMethod = false;
                }
                if (objectRef4.element == 0) {
                    ((ReturnResult) objectRef.element).updateError("method not found:" + inputOption.getInputFlag());
                    return ((ReturnResult) objectRef.element).toJSON();
                }
                Ref.ObjectRef objectRef5 = new Ref.ObjectRef();
                objectRef5.element = inputOption.obtainParamsWithDefault((KFunction<?>) objectRef4.element, jSCallback, zIsFieldMethod);
                if (inputOption.getIsCompanion()) {
                    ((List) objectRef5.element).add(0, KClasses.getCompanionObjectInstance(JvmClassMappingKt.getKotlinClass(cls)));
                }
                Ref.ObjectRef objectRef6 = new Ref.ObjectRef();
                if (!zIsFieldMethod) {
                    try {
                        BuildersKt__BuildersKt.runBlocking$default(null, new C22983(objectRef6, objectRef, objectRef5, this, objectRef4, null), 1, null);
                    } catch (Exception e5) {
                        objectRef6.element = null;
                        if (e5.getCause() != null) {
                            ((ReturnResult) objectRef.element).updateError("targetMethod error::" + e5.getCause());
                        } else {
                            ((ReturnResult) objectRef.element).updateError("targetMethod error::" + e5);
                        }
                    }
                } else {
                    Object[] array2 = ((Collection) objectRef5.element).toArray(new Object[0]);
                    Method fieldFunMethod = fieldMethodDetector.getFieldFunMethod();
                    Intrinsics.checkNotNull(fieldFunMethod);
                    objectRef6.element = fieldFunMethod.invoke(fieldMethodDetector.getHostFunction(), Arrays.copyOf(array2, array2.length));
                }
                if (objectRef6.element != 0) {
                    if (objectRef6.element instanceof UTSJSONObject) {
                        T t3 = objectRef6.element;
                        Intrinsics.checkNotNull(t3, "null cannot be cast to non-null type io.dcloud.uts.UTSJSONObject");
                        ((ReturnResult) objectRef.element).updateJSON(((UTSJSONObject) t3).toJSONObject());
                    } else {
                        ((ReturnResult) objectRef.element).updateJSON(objectRef6.element);
                    }
                } else {
                    return ((ReturnResult) objectRef.element).toJSON();
                }
            }
        } catch (Exception e6) {
            e = e6;
            ((ReturnResult) objectRef.element).updateError(e.toString());
        }
        return ((ReturnResult) objectRef.element).toJSON();
        ((ReturnResult) objectRef.element).updateError(e.toString());
        return ((ReturnResult) objectRef.element).toJSON();
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeSync$2 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "Lkotlinx/coroutines/Job;", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeSync$2", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C22972 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Job>, Object> {
        final /* synthetic */ Ref.ObjectRef<ReturnResult> $errRet;
        final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
        final /* synthetic */ InputOption $inputOption;
        final /* synthetic */ Class<Object> $javaClazz;
        final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
        final /* synthetic */ KFunction<?> $targetFunction;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ ProxyModule this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C22972(Ref.ObjectRef<Object> objectRef, Ref.ObjectRef<ReturnResult> objectRef2, InputOption inputOption, Ref.ObjectRef<List<Object>> objectRef3, Class<Object> cls, ProxyModule proxyModule, KFunction<?> kFunction, Continuation<? super C22972> continuation) {
            super(2, continuation);
            this.$executeRet = objectRef;
            this.$errRet = objectRef2;
            this.$inputOption = inputOption;
            this.$paramList = objectRef3;
            this.$javaClazz = cls;
            this.this$0 = proxyModule;
            this.$targetFunction = kFunction;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C22972 c22972 = new C22972(this.$executeRet, this.$errRet, this.$inputOption, this.$paramList, this.$javaClazz, this.this$0, this.$targetFunction, continuation);
            c22972.L$0 = obj;
            return c22972;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Job> continuation) {
            return ((C22972) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                return BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.L$0, new ProxyModule$invokeSync$2$invokeSuspend$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.INSTANCE, this.$executeRet, this.$errRet), null, new AnonymousClass2(this.$inputOption, this.$paramList, this.$javaClazz, this.$executeRet, this.this$0, this.$targetFunction, null), 2, null);
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }

        /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeSync$2$2, reason: invalid class name */
        /* JADX INFO: compiled from: UTSProxyModule.kt */
        @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
        @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeSync$2$2", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {833}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
            final /* synthetic */ InputOption $inputOption;
            final /* synthetic */ Class<Object> $javaClazz;
            final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
            final /* synthetic */ KFunction<?> $targetFunction;
            Object L$0;
            int label;
            final /* synthetic */ ProxyModule this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(InputOption inputOption, Ref.ObjectRef<List<Object>> objectRef, Class<Object> cls, Ref.ObjectRef<Object> objectRef2, ProxyModule proxyModule, KFunction<?> kFunction, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$inputOption = inputOption;
                this.$paramList = objectRef;
                this.$javaClazz = cls;
                this.$executeRet = objectRef2;
                this.this$0 = proxyModule;
                this.$targetFunction = kFunction;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$inputOption, this.$paramList, this.$javaClazz, this.$executeRet, this.this$0, this.$targetFunction, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Ref.ObjectRef<Object> objectRef;
                T t;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    if (this.$inputOption.getIsCompanion()) {
                        List<Object> list = this.$paramList.element;
                        Object companionObject = KClasses.getCompanionObject(JvmClassMappingKt.getKotlinClass(this.$javaClazz));
                        Intrinsics.checkNotNull(companionObject, "null cannot be cast to non-null type kotlin.Nothing");
                        list.add(0, (Void) companionObject);
                    }
                    Object[] array = this.$paramList.element.toArray(new Object[0]);
                    Ref.ObjectRef<Object> objectRef2 = this.$executeRet;
                    ProxyModule proxyModule = this.this$0;
                    KFunction<?> kFunction = this.$targetFunction;
                    Intrinsics.checkNotNull(kFunction);
                    this.L$0 = objectRef2;
                    this.label = 1;
                    Object functionExecuteRet = proxyModule.getFunctionExecuteRet(kFunction, array, this);
                    if (functionExecuteRet == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    objectRef = objectRef2;
                    t = functionExecuteRet;
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    objectRef = (Ref.ObjectRef) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    t = obj;
                }
                objectRef.element = t;
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeSync$3 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "Lkotlinx/coroutines/Job;", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeSync$3", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C22983 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Job>, Object> {
        final /* synthetic */ Ref.ObjectRef<ReturnResult> $errRet;
        final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
        final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
        final /* synthetic */ Ref.ObjectRef<KFunction<?>> $targetFunction;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ ProxyModule this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C22983(Ref.ObjectRef<Object> objectRef, Ref.ObjectRef<ReturnResult> objectRef2, Ref.ObjectRef<List<Object>> objectRef3, ProxyModule proxyModule, Ref.ObjectRef<KFunction<?>> objectRef4, Continuation<? super C22983> continuation) {
            super(2, continuation);
            this.$executeRet = objectRef;
            this.$errRet = objectRef2;
            this.$paramList = objectRef3;
            this.this$0 = proxyModule;
            this.$targetFunction = objectRef4;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C22983 c22983 = new C22983(this.$executeRet, this.$errRet, this.$paramList, this.this$0, this.$targetFunction, continuation);
            c22983.L$0 = obj;
            return c22983;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Job> continuation) {
            return ((C22983) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                return BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.L$0, new ProxyModule$invokeSync$3$invokeSuspend$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.INSTANCE, this.$executeRet, this.$errRet), null, new AnonymousClass2(this.$paramList, this.$executeRet, this.this$0, this.$targetFunction, null), 2, null);
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }

        /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeSync$3$2, reason: invalid class name */
        /* JADX INFO: compiled from: UTSProxyModule.kt */
        @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
        @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeSync$3$2", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {988}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<Object> $executeRet;
            final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
            final /* synthetic */ Ref.ObjectRef<KFunction<?>> $targetFunction;
            Object L$0;
            int label;
            final /* synthetic */ ProxyModule this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(Ref.ObjectRef<List<Object>> objectRef, Ref.ObjectRef<Object> objectRef2, ProxyModule proxyModule, Ref.ObjectRef<KFunction<?>> objectRef3, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$paramList = objectRef;
                this.$executeRet = objectRef2;
                this.this$0 = proxyModule;
                this.$targetFunction = objectRef3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$paramList, this.$executeRet, this.this$0, this.$targetFunction, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Ref.ObjectRef<Object> objectRef;
                T t;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i = this.label;
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    Object[] array = this.$paramList.element.toArray(new Object[0]);
                    Ref.ObjectRef<Object> objectRef2 = this.$executeRet;
                    this.L$0 = objectRef2;
                    this.label = 1;
                    Object functionExecuteRet = this.this$0.getFunctionExecuteRet(this.$targetFunction.element, array, this);
                    if (functionExecuteRet == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    objectRef = objectRef2;
                    t = functionExecuteRet;
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    objectRef = (Ref.ObjectRef) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    t = obj;
                }
                objectRef.element = t;
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final <R> Object callSuspend(KCallable<? extends R> kCallable, Object[] objArr, Continuation<? super R> continuation) {
        C22931 c22931;
        if (continuation instanceof C22931) {
            c22931 = (C22931) continuation;
            if ((c22931.label & Integer.MIN_VALUE) != 0) {
                c22931.label -= Integer.MIN_VALUE;
            } else {
                c22931 = new C22931(continuation);
            }
        }
        Object objCall = c22931.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c22931.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objCall);
            if (!kCallable.isSuspend()) {
                return kCallable.call(Arrays.copyOf(objArr, objArr.length));
            }
            if (!(kCallable instanceof KFunction)) {
                throw new IllegalArgumentException("Cannot callSuspend on a property " + kCallable + ": suspend properties are not supported yet");
            }
            c22931.L$0 = kCallable;
            c22931.L$1 = objArr;
            c22931.label = 1;
            C22931 c229312 = c22931;
            List mutableList = ArraysKt.toMutableList(objArr);
            mutableList.add(c229312);
            Object[] array = mutableList.toArray(new Object[0]);
            objCall = kCallable.call(Arrays.copyOf(array, array.length));
            if (objCall == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                DebugProbesKt.probeCoroutineSuspended(c229312);
            }
            if (objCall == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            kCallable = (KCallable) c22931.L$0;
            ResultKt.throwOnFailure(objCall);
        }
        return (!Intrinsics.areEqual(kCallable.getReturnType().getClassifier(), Reflection.getOrCreateKotlinClass(Unit.class)) || kCallable.getReturnType().isMarkedNullable()) ? objCall : Unit.INSTANCE;
    }

    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0006\u0010\u0005\u001a\u00020\u0006J\u0006\u0010\u0007\u001a\u00020\bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\t"}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ProxyModule$ModuleChecker;", "", "inputOption", "Lio/dcloud/feature/utsplugin/ProxyModule$InputOption;", "(Lio/dcloud/feature/utsplugin/ProxyModule$InputOption;)V", "shallShowErrorDialog", "", "showErrorDialog", "", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
    public static final class ModuleChecker {
        private final InputOption inputOption;

        public ModuleChecker(InputOption inputOption) {
            Intrinsics.checkNotNullParameter(inputOption, "inputOption");
            this.inputOption = inputOption;
        }

        public final boolean shallShowErrorDialog() {
            if (StringsKt.equals("built-in", this.inputOption.getInputModuleType(), true)) {
                return !Intrinsics.areEqual("uni-getLocation-tencent-uni1", this.inputOption.getInputModuleName());
            }
            return false;
        }

        public final void showErrorDialog() {
            if (UTSAndroid.INSTANCE.getUniActivity() != null) {
                StringBuilder sb = new StringBuilder();
                Activity uniActivity = UTSAndroid.INSTANCE.getUniActivity();
                Intrinsics.checkNotNull(uniActivity);
                sb.append(uniActivity.getString(C1853R.string.dcloud_feature_error_tips2));
                sb.append("https://ask.dcloud.net.cn/article/283");
                ErrorDialogUtil.getLossDialog(UTSAndroid.INSTANCE.getUniActivity(), StringUtil.format(sb.toString(), this.inputOption.getInputModuleName()), "https://ask.dcloud.net.cn/article/283", this.inputOption.getInputModuleName()).show();
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v27, types: [T, kotlin.reflect.KFunction] */
    /* JADX WARN: Type inference failed for: r0v37, types: [T, kotlin.reflect.KFunction] */
    /* JADX WARN: Type inference failed for: r0v9, types: [T, kotlin.reflect.KFunction] */
    /* JADX WARN: Type inference failed for: r4v4, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r5v3, types: [T, java.util.List] */
    @UniJSMethod(uiThread = false)
    public Object invokeAsync(JSONObject jSONObject, JSCallback jSCallback, Continuation<? super Unit> continuation) {
        String string;
        Class<?> cls;
        String string2;
        String string3;
        AndroidUTSContext androidUTSContext = AndroidUTSContext.INSTANCE;
        AbsSDKInstance mUniSDKInstance = this.mUniSDKInstance;
        Intrinsics.checkNotNullExpressionValue(mUniSDKInstance, "mUniSDKInstance");
        androidUTSContext.initContext(mUniSDKInstance);
        InputOption inputOption = new InputOption(jSONObject);
        try {
            if (!inputOption.isValid()) {
                AppConsoleLogUtil.DCLog("UTS: " + inputOption.getCheckErrorMsg(), "ERROR");
                return Unit.INSTANCE;
            }
            if (inputOption.getIsInstanceAction()) {
                if (utsInstances.get(Boxing.boxInt(inputOption.getInstanceId())) == null) {
                    AppConsoleLogUtil.DCLog("UTS: instance does not exists", "ERROR");
                    return Unit.INSTANCE;
                }
                Object obj = utsInstances.get(Boxing.boxInt(inputOption.getInstanceId()));
                Intrinsics.checkNotNull(obj);
                Class<?> cls2 = obj.getClass();
                Object obj2 = utsInstances.get(Boxing.boxInt(inputOption.getInstanceId()));
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                objectRef.element = findTargetFunc(cls2, false, inputOption.getMethodName(), inputOption);
                if (objectRef.element == 0) {
                    AppConsoleLogUtil.DCLog("UTS: targetFunction does not exists", "ERROR");
                    return Unit.INSTANCE;
                }
                Ref.BooleanRef booleanRef = new Ref.BooleanRef();
                booleanRef.element = !Intrinsics.areEqual(((KFunction) objectRef.element).getReturnType(), Void.TYPE);
                Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                objectRef2.element = InputOption.obtainParamsWithDefault$default(inputOption, (KFunction) objectRef.element, jSCallback, false, 4, (Object) null);
                ((List) objectRef2.element).add(0, obj2);
                try {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new C22952(objectRef2, booleanRef, this, objectRef, jSCallback, null), 3, null);
                } catch (Exception e) {
                    if (e.getCause() != null) {
                        string3 = String.valueOf(e.getCause());
                    } else {
                        string3 = e.toString();
                    }
                    AppConsoleLogUtil.DCLog("UTS: targetFunction invoke error - " + string3, "ERROR");
                }
            } else {
                try {
                    cls = Class.forName(inputOption.getModuleName());
                } catch (ClassNotFoundException unused) {
                    cls = null;
                }
                if (cls == null) {
                    ModuleChecker moduleChecker = new ModuleChecker(inputOption);
                    if (moduleChecker.shallShowErrorDialog()) {
                        moduleChecker.showErrorDialog();
                    }
                    AppConsoleLogUtil.DCLog("error: " + inputOption.getInputModuleName() + " not found.", "ERROR");
                    return Unit.INSTANCE;
                }
                Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
                objectRef3.element = findTargetFunc(cls, inputOption.getIsCompanion(), inputOption.getMethodName(), inputOption);
                FieldMethodDetector fieldMethodDetector = new FieldMethodDetector(cls, inputOption);
                Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
                if (objectRef3.element == 0) {
                    fieldMethodDetector.init();
                    booleanRef2.element = fieldMethodDetector.isFieldMethod();
                    objectRef3.element = fieldMethodDetector.getTargetFunction();
                }
                if (objectRef3.element == 0) {
                    AppConsoleLogUtil.DCLog("UTS: targetFunction not exists", "ERROR");
                    return Unit.INSTANCE;
                }
                Ref.BooleanRef booleanRef3 = new Ref.BooleanRef();
                booleanRef3.element = !Intrinsics.areEqual(((KFunction) objectRef3.element).getReturnType(), Void.TYPE);
                Ref.ObjectRef objectRef4 = new Ref.ObjectRef();
                objectRef4.element = inputOption.obtainParamsWithDefault((KFunction<?>) objectRef3.element, jSCallback, booleanRef2.element);
                if (inputOption.getIsCompanion()) {
                    ((List) objectRef4.element).add(0, KClasses.getCompanionObjectInstance(JvmClassMappingKt.getKotlinClass(cls)));
                }
                try {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), new ProxyModule$invokeAsync$$inlined$CoroutineExceptionHandler$1(CoroutineExceptionHandler.INSTANCE), null, new C22964(objectRef4, booleanRef3, booleanRef2, this, objectRef3, fieldMethodDetector, jSCallback, null), 2, null);
                } catch (Exception e2) {
                    if (e2.getCause() != null) {
                        string2 = String.valueOf(e2.getCause());
                    } else {
                        string2 = e2.toString();
                    }
                    AppConsoleLogUtil.DCLog("UTS: targetFunction invoke error - " + string2, "ERROR");
                }
            }
        } catch (Exception e3) {
            if (e3.getCause() != null) {
                string = String.valueOf(e3.getCause());
            } else {
                string = e3.toString();
            }
            AppConsoleLogUtil.DCLog("UTS: targetFunction invoke error - " + string, "ERROR");
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeAsync$2 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeAsync$2", m7540f = "UTSProxyModule.kt", m7541i = {1}, m7542l = {1158, 1162, 1174}, m7543m = "invokeSuspend", m7544n = {"ret"}, m7545s = {"L$0"})
    static final class C22952 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ JSCallback $callback;
        final /* synthetic */ Ref.BooleanRef $needReturn;
        final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
        final /* synthetic */ Ref.ObjectRef<KFunction<?>> $targetFunction;
        Object L$0;
        int label;
        final /* synthetic */ ProxyModule this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C22952(Ref.ObjectRef<List<Object>> objectRef, Ref.BooleanRef booleanRef, ProxyModule proxyModule, Ref.ObjectRef<KFunction<?>> objectRef2, JSCallback jSCallback, Continuation<? super C22952> continuation) {
            super(2, continuation);
            this.$paramList = objectRef;
            this.$needReturn = booleanRef;
            this.this$0 = proxyModule;
            this.$targetFunction = objectRef2;
            this.$callback = jSCallback;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C22952(this.$paramList, this.$needReturn, this.this$0, this.$targetFunction, this.$callback, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C22952) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:19:0x0075 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0076  */
        /* JADX WARN: Removed duplicated region for block: B:23:0x007b  */
        /* JADX WARN: Removed duplicated region for block: B:24:0x0085  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            ReturnResult returnResult;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Object[] array = this.$paramList.element.toArray(new Object[0]);
                if (this.$needReturn.element) {
                    ProxyModule proxyModule = this.this$0;
                    KFunction<?> kFunction = this.$targetFunction.element;
                    Intrinsics.checkNotNull(kFunction);
                    this.label = 1;
                    obj = proxyModule.callSuspend(kFunction, Arrays.copyOf(array, array.length), this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                    ReturnResult returnResult2 = new ReturnResult();
                    this.L$0 = returnResult2;
                    this.label = 2;
                    obj = ((Deferred) obj).await(this);
                    if (obj != coroutine_suspended) {
                    }
                } else {
                    ProxyModule proxyModule2 = this.this$0;
                    KFunction<?> kFunction2 = this.$targetFunction.element;
                    Intrinsics.checkNotNull(kFunction2);
                    this.label = 3;
                    if (proxyModule2.callSuspend(kFunction2, Arrays.copyOf(array, array.length), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("params", new JSONArray());
                    JSCallback jSCallback = this.$callback;
                    Intrinsics.checkNotNull(jSCallback);
                    jSCallback.invoke(jSONObject);
                }
            } else if (i == 1) {
                ResultKt.throwOnFailure(obj);
                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                ReturnResult returnResult22 = new ReturnResult();
                this.L$0 = returnResult22;
                this.label = 2;
                obj = ((Deferred) obj).await(this);
                if (obj != coroutine_suspended) {
                    return coroutine_suspended;
                }
                returnResult = returnResult22;
                if (!(obj instanceof UTSJSONObject)) {
                }
                JSCallback jSCallback2 = this.$callback;
                Intrinsics.checkNotNull(jSCallback2);
                jSCallback2.invoke(returnResult);
            } else if (i == 2) {
                returnResult = (ReturnResult) this.L$0;
                ResultKt.throwOnFailure(obj);
                if (!(obj instanceof UTSJSONObject)) {
                    returnResult.updateJSON(((UTSJSONObject) obj).toJSONObject());
                } else {
                    returnResult.updateJSON(obj);
                }
                JSCallback jSCallback22 = this.$callback;
                Intrinsics.checkNotNull(jSCallback22);
                jSCallback22.invoke(returnResult);
            } else {
                if (i != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("params", new JSONArray());
                JSCallback jSCallback3 = this.$callback;
                Intrinsics.checkNotNull(jSCallback3);
                jSCallback3.invoke(jSONObject2);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.utsplugin.ProxyModule$invokeAsync$4 */
    /* JADX INFO: compiled from: UTSProxyModule.kt */
    @Metadata(m7525d1 = {"\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\u0010\u0002\u001a\u00020\u0001*\u00020\u0000H\u008a@"}, m7526d2 = {"Lkotlinx/coroutines/CoroutineScope;", "", "<anonymous>"}, m7527k = 3, m7528mv = {1, 8, 0})
    @DebugMetadata(m7539c = "io.dcloud.feature.utsplugin.ProxyModule$invokeAsync$4", m7540f = "UTSProxyModule.kt", m7541i = {}, m7542l = {1264, 1269, 1287}, m7543m = "invokeSuspend", m7544n = {}, m7545s = {})
    static final class C22964 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ JSCallback $callback;
        final /* synthetic */ FieldMethodDetector $fieldMethodDetector;
        final /* synthetic */ Ref.BooleanRef $isFieldMethod;
        final /* synthetic */ Ref.BooleanRef $needReturn;
        final /* synthetic */ Ref.ObjectRef<List<Object>> $paramList;
        final /* synthetic */ Ref.ObjectRef<KFunction<?>> $targetFunction;
        int label;
        final /* synthetic */ ProxyModule this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C22964(Ref.ObjectRef<List<Object>> objectRef, Ref.BooleanRef booleanRef, Ref.BooleanRef booleanRef2, ProxyModule proxyModule, Ref.ObjectRef<KFunction<?>> objectRef2, FieldMethodDetector fieldMethodDetector, JSCallback jSCallback, Continuation<? super C22964> continuation) {
            super(2, continuation);
            this.$paramList = objectRef;
            this.$needReturn = booleanRef;
            this.$isFieldMethod = booleanRef2;
            this.this$0 = proxyModule;
            this.$targetFunction = objectRef2;
            this.$fieldMethodDetector = fieldMethodDetector;
            this.$callback = jSCallback;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C22964(this.$paramList, this.$needReturn, this.$isFieldMethod, this.this$0, this.$targetFunction, this.$fieldMethodDetector, this.$callback, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C22964) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:23:0x008b A[RETURN] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) throws IllegalAccessException, InvocationTargetException {
            Deferred deferred;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Object[] array = this.$paramList.element.toArray(new Object[0]);
                if (this.$needReturn.element) {
                    if (!this.$isFieldMethod.element) {
                        this.label = 1;
                        obj = this.this$0.callSuspend(this.$targetFunction.element, Arrays.copyOf(array, array.length), this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                        deferred = (Deferred) obj;
                        this.label = 2;
                        obj = deferred.await(this);
                        if (obj == coroutine_suspended) {
                        }
                    } else {
                        Method fieldFunMethod = this.$fieldMethodDetector.getFieldFunMethod();
                        Intrinsics.checkNotNull(fieldFunMethod);
                        Object objInvoke = fieldFunMethod.invoke(this.$fieldMethodDetector.getHostFunction(), Arrays.copyOf(array, array.length));
                        Intrinsics.checkNotNull(objInvoke, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                        deferred = (Deferred) objInvoke;
                        this.label = 2;
                        obj = deferred.await(this);
                        if (obj == coroutine_suspended) {
                        }
                    }
                } else {
                    if (!this.$isFieldMethod.element) {
                        this.label = 3;
                        if (this.this$0.callSuspend(this.$targetFunction.element, Arrays.copyOf(array, array.length), this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        Method fieldFunMethod2 = this.$fieldMethodDetector.getFieldFunMethod();
                        Intrinsics.checkNotNull(fieldFunMethod2);
                        fieldFunMethod2.invoke(this.$fieldMethodDetector.getHostFunction(), Arrays.copyOf(array, array.length));
                    }
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("params", new JSONArray());
                    JSCallback jSCallback = this.$callback;
                    Intrinsics.checkNotNull(jSCallback);
                    jSCallback.invoke(jSONObject);
                    return Unit.INSTANCE;
                }
            } else if (i == 1) {
                ResultKt.throwOnFailure(obj);
                Intrinsics.checkNotNull(obj, "null cannot be cast to non-null type kotlinx.coroutines.Deferred<kotlin.Any?>");
                deferred = (Deferred) obj;
                this.label = 2;
                obj = deferred.await(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 2) {
                    if (i != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("params", new JSONArray());
                    JSCallback jSCallback2 = this.$callback;
                    Intrinsics.checkNotNull(jSCallback2);
                    jSCallback2.invoke(jSONObject2);
                    return Unit.INSTANCE;
                }
                ResultKt.throwOnFailure(obj);
            }
            if (obj instanceof UTSJSONObject) {
                obj = ((UTSJSONObject) obj).toJSONObject();
            }
            ReturnResult returnResult = new ReturnResult();
            returnResult.updateJSON(obj);
            JSCallback jSCallback3 = this.$callback;
            Intrinsics.checkNotNull(jSCallback3);
            jSCallback3.invoke(returnResult);
            return Unit.INSTANCE;
        }
    }

    @Override // io.dcloud.common.DHInterface.message.IObserveAble
    public EnumUniqueID getActionObserverID() {
        return EnumUniqueID.FEATURE_UTS;
    }
}
