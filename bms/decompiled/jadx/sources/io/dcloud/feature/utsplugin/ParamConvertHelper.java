package io.dcloud.feature.utsplugin;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.bridge.JSCallback;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSCallback;
import io.dcloud.uts.UTSJSONObject;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.ranges.RangesKt;
import kotlin.reflect.KFunction;
import kotlin.reflect.KParameter;
import kotlin.reflect.KType;
import kotlin.reflect.full.KClassifiers;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ParamConvertHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\b\b\b\u0016\u0018\u0000 52\u00020\u0001:\u00015B)\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u0012\u00103\u001a\u0004\u0018\u00010\u00012\b\u00104\u001a\u0004\u0018\u00010\u0001R\u0014\u0010\n\u001a\u00020\u0003X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\u0003X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0014\u0010\u000f\u001a\u00020\u0003X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR$\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0086\u000e¢\u0006\u0010\n\u0002\u0010\u0016\u001a\u0004\b\u0012\u0010\u0013\"\u0004\b\u0014\u0010\u0015R\u001a\u0010\u0017\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u0010\u0019\"\u0004\b\u001a\u0010\u001bR\u001a\u0010\u001c\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0019\"\u0004\b\u001d\u0010\u001bR\u001a\u0010\u001e\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u0019\"\u0004\b\u001f\u0010\u001bR\u001a\u0010 \u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010\u0019\"\u0004\b!\u0010\u001bR\u001a\u0010\"\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010\u0019\"\u0004\b#\u0010\u001bR\u001a\u0010$\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010\u0019\"\u0004\b%\u0010\u001bR\u001a\u0010&\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010\u0019\"\u0004\b'\u0010\u001bR\u001c\u0010(\u001a\u0004\u0018\u00010\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b)\u0010*\"\u0004\b+\u0010,R \u0010-\u001a\b\u0012\u0002\b\u0003\u0018\u00010.X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b/\u00100\"\u0004\b1\u00102¨\u00066"}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ParamConvertHelper;", "", "classTypeName", "", "actualTypeArguments", "", "Ljava/lang/reflect/Type;", "hostCallback", "Lcom/taobao/weex/bridge/JSCallback;", "(Ljava/lang/String;[Ljava/lang/reflect/Type;Lcom/taobao/weex/bridge/JSCallback;)V", "StringClassFlag", "getStringClassFlag", "()Ljava/lang/String;", "UTSCallbackType", "getUTSCallbackType", "UTSObjectType", "getUTSObjectType", "hostTypeArguments", "getHostTypeArguments", "()[Ljava/lang/reflect/Type;", "setHostTypeArguments", "([Ljava/lang/reflect/Type;)V", "[Ljava/lang/reflect/Type;", "isAnyType", "", "()Z", "setAnyType", "(Z)V", "isListType", "setListType", "isMapType", "setMapType", "isPrimitive", "setPrimitive", "isUTSArray", "setUTSArray", "isUTSCallback", "setUTSCallback", "isUTSObject", "setUTSObject", "mHostCallback", "getMHostCallback", "()Lcom/taobao/weex/bridge/JSCallback;", "setMHostCallback", "(Lcom/taobao/weex/bridge/JSCallback;)V", "tClass", "Ljava/lang/Class;", "getTClass", "()Ljava/lang/Class;", "setTClass", "(Ljava/lang/Class;)V", "getInstance", "value", "Companion", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public class ParamConvertHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final String StringClassFlag;
    private final String UTSCallbackType;
    private final String UTSObjectType;
    private Type[] hostTypeArguments;
    private boolean isAnyType;
    private boolean isListType;
    private boolean isMapType;
    private boolean isPrimitive;
    private boolean isUTSArray;
    private boolean isUTSCallback;
    private boolean isUTSObject;
    private JSCallback mHostCallback;
    private Class<?> tClass;

    public final Type[] getHostTypeArguments() {
        return this.hostTypeArguments;
    }

    public final JSCallback getMHostCallback() {
        return this.mHostCallback;
    }

    public final String getStringClassFlag() {
        return this.StringClassFlag;
    }

    public final Class<?> getTClass() {
        return this.tClass;
    }

    public final String getUTSCallbackType() {
        return this.UTSCallbackType;
    }

    public final String getUTSObjectType() {
        return this.UTSObjectType;
    }

    /* JADX INFO: renamed from: isAnyType, reason: from getter */
    public final boolean getIsAnyType() {
        return this.isAnyType;
    }

    /* JADX INFO: renamed from: isListType, reason: from getter */
    public final boolean getIsListType() {
        return this.isListType;
    }

    /* JADX INFO: renamed from: isMapType, reason: from getter */
    public final boolean getIsMapType() {
        return this.isMapType;
    }

    /* JADX INFO: renamed from: isPrimitive, reason: from getter */
    public final boolean getIsPrimitive() {
        return this.isPrimitive;
    }

    /* JADX INFO: renamed from: isUTSArray, reason: from getter */
    public final boolean getIsUTSArray() {
        return this.isUTSArray;
    }

    /* JADX INFO: renamed from: isUTSCallback, reason: from getter */
    public final boolean getIsUTSCallback() {
        return this.isUTSCallback;
    }

    /* JADX INFO: renamed from: isUTSObject, reason: from getter */
    public final boolean getIsUTSObject() {
        return this.isUTSObject;
    }

    public final void setAnyType(boolean z) {
        this.isAnyType = z;
    }

    public final void setHostTypeArguments(Type[] typeArr) {
        this.hostTypeArguments = typeArr;
    }

    public final void setListType(boolean z) {
        this.isListType = z;
    }

    public final void setMHostCallback(JSCallback jSCallback) {
        this.mHostCallback = jSCallback;
    }

    public final void setMapType(boolean z) {
        this.isMapType = z;
    }

    public final void setPrimitive(boolean z) {
        this.isPrimitive = z;
    }

    public final void setTClass(Class<?> cls) {
        this.tClass = cls;
    }

    public final void setUTSArray(boolean z) {
        this.isUTSArray = z;
    }

    public final void setUTSCallback(boolean z) {
        this.isUTSCallback = z;
    }

    public final void setUTSObject(boolean z) {
        this.isUTSObject = z;
    }

    /* JADX INFO: compiled from: ParamConvertHelper.kt */
    @Metadata(m7525d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\t\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006¨\u0006\u000b"}, m7526d2 = {"Lio/dcloud/feature/utsplugin/ParamConvertHelper$Companion;", "", "()V", "isAnyType", "", "classTypeName", "", "isListType", "isMapType", "isPrimitiveType", "isUTSArray", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isPrimitiveType(String classTypeName) {
            Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
            return Intrinsics.areEqual("int", classTypeName) || Intrinsics.areEqual("byte", classTypeName) || Intrinsics.areEqual("float", classTypeName) || Intrinsics.areEqual("double", classTypeName) || Intrinsics.areEqual("short", classTypeName) || Intrinsics.areEqual("kotlin.Int", classTypeName) || Intrinsics.areEqual("kotlin.Long", classTypeName) || Intrinsics.areEqual("kotlin.Double", classTypeName) || Intrinsics.areEqual("kotlin.Float", classTypeName) || Intrinsics.areEqual("kotlin.Byte", classTypeName) || Intrinsics.areEqual("kotlin.String", classTypeName) || Intrinsics.areEqual("java.lang.Number", classTypeName) || Intrinsics.areEqual("java.lang.String", classTypeName) || Intrinsics.areEqual("java.lang.Boolean", classTypeName) || Intrinsics.areEqual("java.lang.Byte", classTypeName) || Intrinsics.areEqual("boolean", classTypeName) || Intrinsics.areEqual("long", classTypeName);
        }

        public final boolean isListType(String classTypeName) {
            Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
            return StringsKt.startsWith$default(classTypeName, "java.util.List", false, 2, (Object) null);
        }

        public final boolean isUTSArray(String classTypeName) {
            Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
            return StringsKt.startsWith$default(classTypeName, "io.dcloud.uts.UTSArray", false, 2, (Object) null);
        }

        public final boolean isMapType(String classTypeName) {
            Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
            return Intrinsics.areEqual(classTypeName, "java.util.LinkedHashMap") || Intrinsics.areEqual(classTypeName, "io.dcloud.uts.Map");
        }

        public final boolean isAnyType(String classTypeName) {
            Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
            return Intrinsics.areEqual(classTypeName, "java.lang.Object") || Intrinsics.areEqual(classTypeName, "kotlin.Any");
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x0086  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public ParamConvertHelper(String classTypeName, Type[] typeArr, JSCallback jSCallback) throws ClassNotFoundException {
        Intrinsics.checkNotNullParameter(classTypeName, "classTypeName");
        this.UTSCallbackType = "io.dcloud.uts.UTSCallback";
        this.UTSObjectType = "io.dcloud.uts.UTSJSONObject";
        this.StringClassFlag = "java.lang.String";
        this.hostTypeArguments = typeArr;
        if (Intrinsics.areEqual("io.dcloud.uts.UTSJSONObject", classTypeName)) {
            this.isUTSObject = true;
            return;
        }
        Companion companion = INSTANCE;
        if (companion.isPrimitiveType(classTypeName)) {
            this.isPrimitive = true;
            return;
        }
        if (companion.isListType(classTypeName)) {
            this.isListType = true;
            return;
        }
        if (companion.isUTSArray(classTypeName)) {
            this.isUTSArray = true;
            return;
        }
        if (companion.isAnyType(classTypeName)) {
            this.isAnyType = true;
            return;
        }
        if (companion.isMapType(classTypeName)) {
            this.isMapType = true;
            return;
        }
        Class<?> cls = Class.forName(classTypeName);
        this.tClass = cls;
        Intrinsics.checkNotNull(cls);
        if (Intrinsics.areEqual("io.dcloud.uts.UTSCallback", cls.getName())) {
            this.isUTSCallback = true;
        } else {
            Class<?> cls2 = this.tClass;
            Intrinsics.checkNotNull(cls2);
            if (!cls2.isPrimitive()) {
                Class<?> cls3 = this.tClass;
                Intrinsics.checkNotNull(cls3);
                if (Intrinsics.areEqual("java.lang.String", cls3.getName())) {
                    this.isPrimitive = true;
                } else {
                    this.isUTSCallback = false;
                    this.isPrimitive = false;
                }
            }
        }
        this.mHostCallback = jSCallback;
    }

    /* JADX WARN: Removed duplicated region for block: B:181:0x038a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object getInstance(Object value) {
        Object obj;
        Type[] actualTypeArguments;
        Class<?> cls;
        Object objNewInstance;
        JSONArray array;
        Type[] typeArr;
        int iIntValue;
        if (value == null || Intrinsics.areEqual("UTSNull", value)) {
            return null;
        }
        if (this.isUTSObject) {
            UTSJSONObject uTSJSONObject = new UTSJSONObject();
            JSONObject inputJSON = JSON.parseObject(value.toString());
            Intrinsics.checkNotNullExpressionValue(inputJSON, "inputJSON");
            uTSJSONObject.fillJSON(inputJSON);
            return uTSJSONObject;
        }
        if (this.isMapType) {
            JSONObject object = JSON.parseObject(value.toString());
            Intrinsics.checkNotNullExpressionValue(object, "parseObject(value.toString())");
            return new LinkedHashMap(MapsKt.toMap(object));
        }
        if (this.isAnyType) {
            if (value instanceof JSONObject) {
                return new UTSJSONObject(value);
            }
            return value instanceof JSONArray ? new UTSArray((List) value) : value;
        }
        boolean z = this.isPrimitive;
        if (!z && !this.isListType && !this.isUTSArray && this.tClass == null) {
            return null;
        }
        if (this.isUTSCallback) {
            Integer intOrNull = StringsKt.toIntOrNull(value.toString());
            if (intOrNull == null || (iIntValue = intOrNull.intValue()) == -1) {
                return null;
            }
            try {
                Class<?> cls2 = this.tClass;
                Intrinsics.checkNotNull(cls2);
                return cls2.getConstructor(JSCallback.class, Integer.TYPE, String.class).newInstance(this.mHostCallback, Integer.valueOf(iIntValue), "");
            } catch (IllegalAccessException e) {
                e.printStackTrace();
                return null;
            } catch (InstantiationException e2) {
                e2.printStackTrace();
                return null;
            } catch (NoSuchMethodException e3) {
                e3.printStackTrace();
                return null;
            } catch (InvocationTargetException e4) {
                e4.printStackTrace();
                return null;
            }
        }
        if (z) {
            return value;
        }
        if (this.isUTSArray) {
            if (!(value instanceof JSONArray) || (typeArr = this.hostTypeArguments) == null || typeArr.length == 0) {
                return null;
            }
            UTSArray uTSArray = new UTSArray();
            Type[] typeArr2 = this.hostTypeArguments;
            Intrinsics.checkNotNull(typeArr2);
            String typeName = typeArr2[0].getTypeName();
            Intrinsics.checkNotNullExpressionValue(typeName, "hostTypeArguments!![0].typeName");
            ParamConvertHelper paramConvertHelper = new ParamConvertHelper(typeName, null, null);
            Iterator it = ((Iterable) value).iterator();
            while (it.hasNext()) {
                uTSArray.add(paramConvertHelper.getInstance(it.next()));
            }
            return uTSArray;
        }
        if (this.isListType) {
            if (value instanceof JSONArray) {
                return CollectionsKt.toList((Iterable) value);
            }
            if ((value instanceof String) && (array = JSON.parseArray((String) value)) != null) {
                return CollectionsKt.toList(array);
            }
        }
        JSONObject object2 = JSONObject.parseObject(value.toString());
        if (object2 == null) {
            return null;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            cls = this.tClass;
        } catch (IllegalAccessException e5) {
            e5.printStackTrace();
        } catch (InstantiationException e6) {
            e6.printStackTrace();
        }
        if (cls != null) {
            Intrinsics.checkNotNull(cls);
            if (JvmClassMappingKt.getKotlinClass(cls).getConstructors().isEmpty()) {
                obj = null;
            } else {
                Class<?> cls3 = this.tClass;
                Intrinsics.checkNotNull(cls3);
                if (JvmClassMappingKt.getKotlinClass(cls3).getConstructors().size() == 1) {
                    Class<?> cls4 = this.tClass;
                    Intrinsics.checkNotNull(cls4);
                    KFunction kFunction = (KFunction) CollectionsKt.first(JvmClassMappingKt.getKotlinClass(cls4).getConstructors());
                    if (!kFunction.getParameters().isEmpty()) {
                        Map<String, Object> innerMap = object2.getInnerMap();
                        List<KParameter> parameters = kFunction.getParameters();
                        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(parameters, 10)), 16));
                        for (Object obj2 : parameters) {
                            LinkedHashMap linkedHashMap2 = linkedHashMap;
                            KParameter kParameter = (KParameter) obj2;
                            Object obj3 = innerMap.get(kParameter.getName());
                            if (obj3 != null && !Reflection.getOrCreateKotlinClass(obj3.getClass()).getSupertypes().contains(kParameter.getType()) && !Intrinsics.areEqual(KClassifiers.createType$default(Reflection.getOrCreateKotlinClass(obj3.getClass()), null, false, null, 7, null), kParameter.getType()) && Intrinsics.areEqual(kParameter.getType().getClassifier(), Reflection.getOrCreateKotlinClass(UTSArray.class)) && (obj3 instanceof JSONArray)) {
                                KType type = kParameter.getType().getArguments().get(0).getType();
                                Intrinsics.checkNotNull(type);
                                ParamConvertHelper paramConvertHelper2 = new ParamConvertHelper(type.toString(), null, null);
                                UTSArray uTSArray2 = new UTSArray();
                                Iterator it2 = ((Iterable) obj3).iterator();
                                while (it2.hasNext()) {
                                    uTSArray2.add(paramConvertHelper2.getInstance(it2.next()));
                                }
                                obj3 = uTSArray2;
                            }
                            if (kParameter.getName() != null) {
                                String name = kParameter.getName();
                                Intrinsics.checkNotNull(name);
                                linkedHashSet.add(name);
                            }
                            linkedHashMap2.put(obj2, obj3);
                        }
                        objNewInstance = kFunction.callBy(linkedHashMap);
                    } else {
                        objNewInstance = kFunction.call(new Object[0]);
                    }
                } else {
                    Class<?> cls5 = this.tClass;
                    Intrinsics.checkNotNull(cls5);
                    objNewInstance = cls5.newInstance();
                }
                obj = objNewInstance;
            }
        } else {
            obj = null;
        }
        if (obj == null) {
            return null;
        }
        Class<?> cls6 = this.tClass;
        Intrinsics.checkNotNull(cls6);
        Field[] fields = cls6.getDeclaredFields();
        Intrinsics.checkNotNullExpressionValue(fields, "fields");
        for (Field field : fields) {
            String filedName = field.getName();
            Class<?> type2 = field.getType();
            String fieldTypeName = field.getType().getName();
            if (object2.containsKey(filedName)) {
                field.setAccessible(true);
                if (Intrinsics.areEqual(this.UTSCallbackType, fieldTypeName)) {
                    int intValue = object2.getIntValue(filedName);
                    JSCallback jSCallback = this.mHostCallback;
                    Intrinsics.checkNotNullExpressionValue(filedName, "filedName");
                    try {
                        field.set(obj, new UTSCallback(jSCallback, intValue, filedName));
                    } catch (IllegalAccessException e7) {
                        e7.printStackTrace();
                    }
                } else if (!type2.isPrimitive()) {
                    Companion companion = INSTANCE;
                    Intrinsics.checkNotNullExpressionValue(fieldTypeName, "fieldTypeName");
                    if (companion.isPrimitiveType(fieldTypeName)) {
                        try {
                            field.set(obj, object2.get(filedName));
                        } catch (IllegalAccessException e8) {
                            e8.printStackTrace();
                        }
                    } else if ((object2.get(filedName) instanceof Boolean) || (object2.get(filedName) instanceof Number)) {
                        try {
                            field.set(obj, object2.get(filedName));
                        } catch (IllegalAccessException e9) {
                            e9.printStackTrace();
                        }
                    } else if (Intrinsics.areEqual("io.dcloud.uts.UTSArray", fieldTypeName)) {
                        new ParamConvertHelper(fieldTypeName, null, this.mHostCallback);
                        if (field.getGenericType() instanceof ParameterizedType) {
                            Type genericType = field.getGenericType();
                            Intrinsics.checkNotNull(genericType, "null cannot be cast to non-null type java.lang.reflect.ParameterizedType");
                            actualTypeArguments = ((ParameterizedType) genericType).getActualTypeArguments();
                        } else {
                            actualTypeArguments = null;
                        }
                        try {
                            field.set(obj, new ParamConvertHelper(fieldTypeName, actualTypeArguments, this.mHostCallback).getInstance(object2.get(filedName)));
                        } catch (IllegalAccessException e10) {
                            e10.printStackTrace();
                        }
                    } else {
                        String name2 = field.getType().getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "field.type.name");
                        try {
                            field.set(obj, new ParamConvertHelper(name2, null, this.mHostCallback).getInstance(object2.get(filedName)));
                        } catch (IllegalAccessException e11) {
                            e11.printStackTrace();
                        }
                    }
                }
            }
        }
        return obj;
    }
}
