package io.dcloud.uts.android;

import android.os.Build;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.uts.Date;
import io.dcloud.uts.IUTSSourceMap;
import io.dcloud.uts.NumberKt;
import io.dcloud.uts.StringKt;
import io.dcloud.uts.UTSAndroid;
import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSJSONObject;
import io.dcloud.uts.UTSNumber;
import io.dcloud.uts.UTSRegExp;
import io.dcloud.uts.UTSSourceMapPosition;
import io.dcloud.uts.gson.JsonArray;
import io.dcloud.uts.gson.JsonElement;
import io.dcloud.uts.gson.JsonObject;
import io.dcloud.uts.gson.JsonPrimitive;
import io.dcloud.uts.log.LogSelfV2;
import io.dcloud.uts.log.LogSelfV2Simple;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.NumberFormat;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.ExceptionsKt;
import kotlin.Function;
import kotlin.Metadata;
import kotlin.jvm.JvmClassMappingKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.reflect.KClass;
import kotlin.reflect.KFunction;
import kotlin.reflect.KParameter;
import kotlin.reflect.KProperty1;
import kotlin.reflect.full.KClasses;
import kotlin.reflect.jvm.KCallablesJvm;
import kotlin.reflect.jvm.ReflectLambdaKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ClassLogWrapper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J:\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00012\b\u0010\u0006\u001a\u0004\u0018\u00010\u00012\u0016\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\u00010\bj\b\u0012\u0004\u0012\u00020\u0001`\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002J\u0012\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u0001H\u0002J\u0014\u0010\u000f\u001a\u0004\u0018\u00010\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u0002J\u001c\u0010\u0010\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010\u0011\u001a\u00020\u0012H\u0002J\u001a\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u0014\u001a\u00020\r2\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u0002J<\u0010\u0016\u001a\u00020\u00042\b\u0010\u0005\u001a\u0004\u0018\u00010\u00012\b\u0010\u0006\u001a\u0004\u0018\u00010\u00012\u0016\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\u00010\bj\b\u0012\u0004\u0012\u00020\u0001`\t2\b\b\u0002\u0010\u0017\u001a\u00020\u000bJ<\u0010\u0018\u001a\u00020\u00192\n\u0010\u001a\u001a\u0006\u0012\u0002\b\u00030\u001b2\u0016\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\u00010\bj\b\u0012\u0004\u0012\u00020\u0001`\t2\u0006\u0010\u001c\u001a\u00020\u00192\u0006\u0010\n\u001a\u00020\u000bH\u0002J\u0010\u0010\u001d\u001a\u00020\r2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001¨\u0006\u001f"}, m7526d2 = {"Lio/dcloud/uts/android/ClassLogWrapper;", "", "()V", "doJsonConvert", "Lio/dcloud/uts/gson/JsonElement;", "objInstance", "parentField", "inputStock", "Ljava/util/HashSet;", "Lkotlin/collections/HashSet;", "nextLimitCounter", "Ljava/util/concurrent/atomic/AtomicInteger;", "logClassOf", "", "input", "logSubTypeOf", "logTypeOf", "isReturnTag", "", "needSubType", "type", "value", "wrapClass", "limitCounter", "wrapClassInfo", "Lio/dcloud/uts/gson/JsonObject;", "classObj", "Ljava/lang/Class;", "rootJsonObject", "wrapNumberText", "logValue", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class ClassLogWrapper {
    public static final ClassLogWrapper INSTANCE = new ClassLogWrapper();

    private ClassLogWrapper() {
    }

    public static /* synthetic */ JsonElement wrapClass$default(ClassLogWrapper classLogWrapper, Object obj, Object obj2, HashSet hashSet, AtomicInteger atomicInteger, int i, Object obj3) {
        if ((i & 8) != 0) {
            atomicInteger = new AtomicInteger(256);
        }
        return classLogWrapper.wrapClass(obj, obj2, hashSet, atomicInteger);
    }

    public final JsonElement wrapClass(Object objInstance, Object parentField, HashSet<Object> inputStock, AtomicInteger limitCounter) {
        Intrinsics.checkNotNullParameter(inputStock, "inputStock");
        Intrinsics.checkNotNullParameter(limitCounter, "limitCounter");
        if (objInstance == null) {
            if (parentField == null) {
                JsonObject jsonObject = new JsonObject();
                jsonObject.add("type", new JsonPrimitive("null"));
                jsonObject.add("value", new JsonPrimitive("null"));
                return jsonObject;
            }
            return new JsonPrimitive("null");
        }
        if (inputStock.contains(objInstance)) {
            inputStock.remove(objInstance);
            return new JsonPrimitive("[Circular]");
        }
        inputStock.add(objInstance);
        JsonPrimitive jsonPrimitive = new JsonPrimitive("null");
        try {
            jsonPrimitive = doJsonConvert(objInstance, parentField, inputStock, limitCounter);
        } catch (Throwable unused) {
        }
        inputStock.remove(objInstance);
        return jsonPrimitive;
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0040  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final String wrapNumberText(Object logValue) {
        if (logValue == null) {
            return "null";
        }
        if (logValue instanceof Number) {
            boolean zAreEqual = Intrinsics.areEqual(logValue, Float.valueOf(0.0f));
            String numText = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
            if (!zAreEqual && !Intrinsics.areEqual(logValue, Double.valueOf(0.0d)) && !Intrinsics.areEqual(logValue, (Object) 0L) && (!Intrinsics.areEqual(logValue, (Object) 0) || !(logValue instanceof Integer))) {
                Number number = (Number) logValue;
                if (number.intValue() != 0 || (!(logValue instanceof Short) && !(logValue instanceof Byte))) {
                    if (logValue instanceof UTSNumber) {
                        return wrapNumberText(Double.valueOf(((UTSNumber) logValue).getValue()));
                    }
                    if (Intrinsics.areEqual(NumberKt.div(number, Integer.valueOf(number.intValue())), Double.valueOf(1.0d))) {
                        numText = String.valueOf(number.intValue());
                    } else if ((logValue instanceof Double) || (logValue instanceof Float)) {
                        if (Intrinsics.areEqual(logValue, Double.valueOf(Double.NaN)) || Intrinsics.areEqual(logValue, Double.valueOf(Double.POSITIVE_INFINITY)) || Intrinsics.areEqual(logValue, Double.valueOf(Double.NEGATIVE_INFINITY))) {
                            numText = number.toString();
                        } else {
                            double dAbs = Math.abs(number.doubleValue());
                            if (dAbs < 1.0E-6d || dAbs >= 1.0E21d) {
                                String lowerCase = StringKt.toLowerCase(number.toString());
                                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".0e", false, 2, (Object) null)) {
                                    lowerCase = StringsKt.replace$default(lowerCase, ".0e", "e", false, 4, (Object) null);
                                }
                                String str = lowerCase;
                                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "e-", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) str, (CharSequence) "e", false, 2, (Object) null)) {
                                    return lowerCase;
                                }
                                List listSplit$default = StringsKt.split$default((CharSequence) str, new String[]{"e"}, false, 0, 6, (Object) null);
                                return ((String) listSplit$default.get(0)) + "e+" + ((String) listSplit$default.get(1));
                            }
                            if (Build.VERSION.SDK_INT <= 23) {
                                numText = new BigDecimal(number.toString()).setScale(16, RoundingMode.HALF_UP).stripTrailingZeros().toPlainString();
                            } else {
                                NumberFormat numberFormat = NumberFormat.getInstance();
                                numberFormat.setGroupingUsed(false);
                                numberFormat.setMaximumFractionDigits(16);
                                numText = numberFormat.format(logValue);
                            }
                        }
                    } else if (Build.VERSION.SDK_INT <= 23) {
                        numText = new BigDecimal(number.toString()).setScale(16, RoundingMode.HALF_UP).stripTrailingZeros().toPlainString();
                    } else {
                        NumberFormat numberFormat2 = NumberFormat.getInstance();
                        numberFormat2.setGroupingUsed(false);
                        numberFormat2.setMaximumFractionDigits(16);
                        numText = numberFormat2.format(logValue);
                    }
                }
            }
            Intrinsics.checkNotNullExpressionValue(numText, "numText");
            return numText;
        }
        return logValue.toString();
    }

    private final JsonObject wrapClassInfo(Class<?> classObj, HashSet<Object> inputStock, JsonObject rootJsonObject, AtomicInteger nextLimitCounter) {
        Field[] fieldArr;
        String strLogSubTypeOf;
        JsonObject jsonObject = new JsonObject();
        JsonArray jsonArray = new JsonArray();
        Field[] declaredFields = classObj.getDeclaredFields();
        Intrinsics.checkNotNullExpressionValue(declaredFields, "classObj.declaredFields");
        Field[] fieldArr2 = declaredFields;
        int length = fieldArr2.length;
        boolean z = false;
        int i = 0;
        while (i < length) {
            Field field = fieldArr2[i];
            Object obj = Modifier.isStatic(field.getModifiers()) ? field.get(classObj) : null;
            ClassLogWrapper classLogWrapper = INSTANCE;
            String strLogTypeOf$default = logTypeOf$default(classLogWrapper, obj, z, 2, null);
            if (Intrinsics.areEqual(field.getName(), "Companion") && obj != null) {
                Reflection.getOrCreateKotlinClass(obj.getClass()).isCompanion();
                fieldArr = fieldArr2;
            } else {
                JsonObject jsonObject2 = new JsonObject();
                jsonObject2.add("type", new JsonPrimitive(strLogTypeOf$default));
                if (classLogWrapper.needSubType(strLogTypeOf$default, obj) && (strLogSubTypeOf = classLogWrapper.logSubTypeOf(obj)) != null) {
                    jsonObject2.add("subType", new JsonPrimitive(strLogSubTypeOf));
                }
                jsonObject2.add("name", new JsonPrimitive(field.getName()));
                if (obj instanceof Function) {
                    KFunction kFunctionReflect = ReflectLambdaKt.reflect((Function) obj);
                    if (kFunctionReflect != null) {
                        JsonArray jsonArray2 = new JsonArray();
                        Iterator<T> it = kFunctionReflect.getParameters().iterator();
                        while (it.hasNext()) {
                            jsonArray2.add(new JsonPrimitive(INSTANCE.logTypeOf(((KParameter) it.next()).getType().toString(), true)));
                        }
                        jsonObject2.add("parameter", jsonArray2);
                        if (!Intrinsics.areEqual("kotlin.Unit", kFunctionReflect.getReturnType().toString())) {
                            jsonObject2.add("returned", new JsonPrimitive(INSTANCE.logTypeOf(kFunctionReflect.getReturnType().toString(), true)));
                        }
                    }
                    fieldArr = fieldArr2;
                } else {
                    JsonElement jsonElementWrapClass = classLogWrapper.wrapClass(obj, classObj, inputStock, nextLimitCounter);
                    if (Intrinsics.areEqual("object", strLogTypeOf$default)) {
                        fieldArr = fieldArr2;
                        if (jsonElementWrapClass instanceof JsonObject) {
                            Set<Map.Entry<String, JsonElement>> setEntrySet = ((JsonObject) jsonElementWrapClass).entrySet();
                            Intrinsics.checkNotNullExpressionValue(setEntrySet, "wrapObjectRet.entrySet()");
                            Iterator<T> it2 = setEntrySet.iterator();
                            while (it2.hasNext()) {
                                Map.Entry entry = (Map.Entry) it2.next();
                                jsonObject2.add((String) entry.getKey(), (JsonElement) entry.getValue());
                            }
                        }
                    } else {
                        fieldArr = fieldArr2;
                    }
                    if (Intrinsics.areEqual("object", strLogTypeOf$default) && Intrinsics.areEqual("\"[Circular]\"", jsonElementWrapClass.toString())) {
                        jsonObject2.add("value", jsonElementWrapClass);
                        Intrinsics.checkNotNull(obj);
                        jsonObject2.add("className", new JsonPrimitive(classLogWrapper.logClassOf(obj)));
                    } else {
                        jsonObject2.add("value", jsonElementWrapClass);
                    }
                }
                jsonArray.add(jsonObject2);
            }
            i++;
            fieldArr2 = fieldArr;
            z = false;
        }
        if (UTSJSONObject.class.isAssignableFrom(classObj) && !rootJsonObject.has("__$originalPosition")) {
            JsonObject jsonObject3 = new JsonObject();
            jsonObject3.add("name", new JsonPrimitive("UTSJSONObject"));
            rootJsonObject.add("__$originalPosition", jsonObject3);
        }
        jsonObject.add("properties", jsonArray);
        rootJsonObject.add("value", jsonObject);
        return rootJsonObject;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:138:0x04e2  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x055b  */
    /* JADX WARN: Removed duplicated region for block: B:256:0x08df  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final JsonElement doJsonConvert(Object objInstance, Object parentField, HashSet<Object> inputStock, AtomicInteger nextLimitCounter) {
        String str;
        JsonArray jsonArray;
        JsonObject jsonObject;
        JsonObject jsonObject2;
        String strStackTraceToString;
        JsonObject jsonObject3;
        Object objCall;
        boolean z;
        String str2;
        JsonArray jsonArray2;
        String strLogTypeOf$default;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        Object obj;
        JsonArray jsonArray3;
        String str8;
        String str9;
        String str10;
        JsonArray jsonArray4;
        String str11;
        String str12;
        boolean z2;
        Object objCall2;
        String str13;
        String str14;
        String strLogTypeOf$default2;
        String str15;
        String str16;
        String str17;
        String str18;
        Object obj2;
        JsonArray jsonArray5;
        String strLogSubTypeOf;
        Iterator<T> it;
        String str19;
        JsonObject jsonObject4;
        String str20;
        String strLogTypeOf$default3;
        ClassLogWrapper classLogWrapper;
        String str21;
        String str22;
        String str23;
        JsonArray jsonArray6;
        String strLogSubTypeOf2;
        nextLimitCounter.decrementAndGet();
        String str24 = "subType";
        String str25 = "type";
        if (objInstance instanceof LogSelfV2Simple) {
            Object logV2Simple = ((LogSelfV2Simple) objInstance).toLogV2Simple();
            if (logV2Simple instanceof JsonElement) {
                return (JsonElement) logV2Simple;
            }
        } else {
            if (objInstance instanceof UTSLogInfo) {
                UTSLogInfo uTSLogInfo = (UTSLogInfo) objInstance;
                String type = uTSLogInfo.getType();
                Object value = uTSLogInfo.getValue();
                String subtype = uTSLogInfo.getSubtype();
                JsonObject jsonObject5 = new JsonObject();
                jsonObject5.add("type", new JsonPrimitive(type));
                jsonObject5.add("value", new JsonPrimitive(wrapNumberText(value)));
                if (subtype.length() > 0) {
                    jsonObject5.add("subType", new JsonPrimitive(subtype));
                }
                return jsonObject5;
            }
            if (objInstance instanceof UTSNumber) {
                if (parentField == null) {
                    JsonObject jsonObject6 = new JsonObject();
                    jsonObject6.add("type", new JsonPrimitive("number"));
                    jsonObject6.add("subType", new JsonPrimitive("number"));
                    jsonObject6.add("value", new JsonPrimitive(wrapNumberText(Double.valueOf(((UTSNumber) objInstance).getValue()))));
                    return jsonObject6;
                }
                return new JsonPrimitive(wrapNumberText(Double.valueOf(((UTSNumber) objInstance).getValue())));
            }
            if (objInstance instanceof Number) {
                if (parentField == null) {
                    JsonObject jsonObject7 = new JsonObject();
                    jsonObject7.add("type", new JsonPrimitive(UTSAndroid.INSTANCE.typeof(objInstance)));
                    if (needSubType("number", objInstance)) {
                        jsonObject7.add("subType", new JsonPrimitive("number"));
                    }
                    jsonObject7.add("value", new JsonPrimitive(wrapNumberText(objInstance)));
                    return jsonObject7;
                }
                return new JsonPrimitive(wrapNumberText(objInstance));
            }
            if (objInstance instanceof String) {
                if (parentField == null) {
                    JsonObject jsonObject8 = new JsonObject();
                    jsonObject8.add("type", new JsonPrimitive("string"));
                    jsonObject8.add("value", new JsonPrimitive(objInstance.toString()));
                    return jsonObject8;
                }
                return new JsonPrimitive(objInstance.toString());
            }
            if (objInstance instanceof Character) {
                if (parentField == null) {
                    JsonObject jsonObject9 = new JsonObject();
                    jsonObject9.add("type", new JsonPrimitive("Char"));
                    jsonObject9.add("subType", new JsonPrimitive("string"));
                    jsonObject9.add("value", new JsonPrimitive(objInstance.toString()));
                    return jsonObject9;
                }
                return new JsonPrimitive(objInstance.toString());
            }
            if (objInstance instanceof Boolean) {
                if (parentField == null) {
                    JsonObject jsonObject10 = new JsonObject();
                    jsonObject10.add("type", new JsonPrimitive("boolean"));
                    jsonObject10.add("value", new JsonPrimitive(objInstance.toString()));
                    return jsonObject10;
                }
                return new JsonPrimitive(objInstance.toString());
            }
        }
        if (nextLimitCounter.get() < 0) {
            return new JsonPrimitive("[depth-max-limit]");
        }
        String str26 = "object";
        if (objInstance instanceof Map) {
            JsonObject jsonObject11 = new JsonObject();
            jsonObject11.add("type", new JsonPrimitive("object"));
            jsonObject11.add("subType", new JsonPrimitive("map"));
            StringBuilder sb = new StringBuilder("Map(");
            Map map = (Map) objInstance;
            sb.append(map.size());
            sb.append(Operators.BRACKET_END);
            String string = sb.toString();
            jsonObject11.add("description", new JsonPrimitive(string));
            JsonArray jsonArray7 = new JsonArray();
            for (Map.Entry entry : map.entrySet()) {
                JsonObject jsonObject12 = new JsonObject();
                ClassLogWrapper classLogWrapper2 = INSTANCE;
                jsonObject12.add(IApp.ConfigProperty.CONFIG_KEY, classLogWrapper2.wrapClass(entry.getKey(), null, inputStock, nextLimitCounter));
                jsonObject12.add("value", classLogWrapper2.wrapClass(entry.getValue(), null, inputStock, nextLimitCounter));
                jsonArray7.add(jsonObject12);
            }
            JsonObject jsonObject13 = new JsonObject();
            jsonObject13.add("entries", jsonArray7);
            jsonObject11.add("value", jsonObject13);
            jsonObject11.add("description", new JsonPrimitive(string));
            return jsonObject11;
        }
        if (objInstance instanceof Set) {
            JsonObject jsonObject14 = new JsonObject();
            jsonObject14.add("type", new JsonPrimitive("object"));
            jsonObject14.add("subType", new JsonPrimitive("set"));
            JsonArray jsonArray8 = new JsonArray();
            for (Object obj3 : (Iterable) objInstance) {
                JsonObject jsonObject15 = new JsonObject();
                jsonObject15.add("value", INSTANCE.wrapClass(obj3, null, inputStock, nextLimitCounter));
                jsonArray8.add(jsonObject15);
            }
            JsonObject jsonObject16 = new JsonObject();
            jsonObject16.add("entries", jsonArray8);
            jsonObject14.add("value", jsonObject16);
            jsonObject14.add("description", new JsonPrimitive("Set(" + ((Set) objInstance).size() + Operators.BRACKET_END));
            return jsonObject14;
        }
        if (objInstance instanceof Function) {
            JsonObject jsonObject17 = new JsonObject();
            if (parentField == null) {
                jsonObject17.add("type", new JsonPrimitive("function"));
            }
            KFunction kFunctionReflect = ReflectLambdaKt.reflect((Function) objInstance);
            if (kFunctionReflect != null) {
                JsonArray jsonArray9 = new JsonArray();
                Iterator<T> it2 = kFunctionReflect.getParameters().iterator();
                while (it2.hasNext()) {
                    jsonArray9.add(new JsonPrimitive(INSTANCE.logTypeOf(((KParameter) it2.next()).getType().toString(), true)));
                }
                jsonObject17.add("parameter", jsonArray9);
                if (!Intrinsics.areEqual("kotlin.Unit", kFunctionReflect.getReturnType().toString())) {
                    jsonObject17.add("returned", new JsonPrimitive(logTypeOf$default(this, kFunctionReflect.getReturnType().toString(), false, 2, null)));
                }
            }
            return jsonObject17;
        }
        JsonObject jsonObject18 = new JsonObject();
        String strLogTypeOf$default4 = logTypeOf$default(this, objInstance, false, 2, null);
        String strLogSubTypeOf3 = logSubTypeOf(objInstance);
        boolean zAreEqual = Intrinsics.areEqual("class", strLogTypeOf$default4);
        KClass orCreateKotlinClass = Reflection.getOrCreateKotlinClass(objInstance.getClass());
        boolean zIsAnonymousClass = JvmClassMappingKt.getJavaClass(orCreateKotlinClass).isAnonymousClass();
        String str27 = "value";
        jsonObject18.add("className", new JsonPrimitive(logClassOf(objInstance)));
        if (parentField == null) {
            jsonObject18.add("type", new JsonPrimitive(strLogTypeOf$default4));
            if (needSubType(strLogTypeOf$default4, objInstance)) {
                jsonObject18.add("subType", new JsonPrimitive(strLogSubTypeOf3));
            }
        }
        JsonObject jsonObject19 = new JsonObject();
        JsonArray jsonArray10 = new JsonArray();
        JsonArray jsonArray11 = new JsonArray();
        if (objInstance instanceof Class) {
            return wrapClassInfo((Class) objInstance, inputStock, jsonObject18, nextLimitCounter);
        }
        String objectInstanceClassJava = objInstance.getClass().getName();
        boolean z3 = objInstance instanceof Throwable;
        if (z3) {
            str = "className";
            jsonArray = jsonArray10;
        } else {
            Intrinsics.checkNotNullExpressionValue(objectInstanceClassJava, "objectInstanceClassJava");
            str = "className";
            jsonArray = jsonArray10;
            if (StringsKt.startsWith$default(objectInstanceClassJava, "android.", false, 2, (Object) null) || StringsKt.startsWith$default(objectInstanceClassJava, "java.lang.", false, 2, (Object) null) || StringsKt.startsWith$default(objectInstanceClassJava, "io.dcloud.uniapp.appframe.", false, 2, (Object) null)) {
                return jsonObject18;
            }
        }
        String str28 = "wrapObjectRet.entrySet()";
        String str29 = "\"[Circular]\"";
        String str30 = "kotlin.Number";
        String str31 = "properties";
        if (Intrinsics.areEqual("object", strLogSubTypeOf3)) {
            String str32 = "__$originalPosition";
            if (zAreEqual || !(objInstance instanceof LogSelfV2)) {
                String str33 = "wrapObjectRet.entrySet()";
                Object obj4 = "\"[Circular]\"";
                str8 = "properties";
                String str34 = "__$originalPosition";
                jsonObject = jsonObject18;
                String str35 = str27;
                if (Intrinsics.areEqual(orCreateKotlinClass.getObjectInstance(), objInstance)) {
                    str9 = str35;
                    str10 = str34;
                    jsonArray4 = jsonArray;
                } else {
                    Iterator it3 = KClasses.getDeclaredMemberProperties(orCreateKotlinClass).iterator();
                    while (it3.hasNext()) {
                        Iterator it4 = it3;
                        KProperty1 kProperty1 = (KProperty1) it3.next();
                        String str36 = str35;
                        String name = kProperty1.getName();
                        Object obj5 = obj4;
                        try {
                            str12 = str26;
                        } catch (Throwable unused) {
                            str12 = str26;
                        }
                        try {
                            KCallablesJvm.setAccessible(kProperty1, true);
                            objCall2 = kProperty1.call(objInstance);
                            z2 = false;
                        } catch (Throwable unused2) {
                            z2 = true;
                            objCall2 = null;
                        }
                        if (z2) {
                            str15 = str25;
                            str13 = str34;
                            str14 = str30;
                            str17 = str36;
                            jsonArray5 = jsonArray;
                            str18 = str;
                            obj2 = obj5;
                            str16 = str12;
                        } else if ((objCall2 instanceof UTSSourceMapPosition) && Intrinsics.areEqual(str34, name)) {
                            JsonObject jsonObject20 = new JsonObject();
                            UTSSourceMapPosition uTSSourceMapPosition = (UTSSourceMapPosition) objCall2;
                            jsonObject20.addProperty("name", uTSSourceMapPosition.getName());
                            jsonObject20.addProperty("file", uTSSourceMapPosition.getFile());
                            jsonObject20.addProperty("column", Integer.valueOf(uTSSourceMapPosition.getColumn()));
                            jsonObject20.addProperty("line", Integer.valueOf(uTSSourceMapPosition.getLine()));
                            jsonObject.add(str34, jsonObject20);
                            str15 = str25;
                            str13 = str34;
                            str14 = str30;
                            str17 = str36;
                            jsonArray5 = jsonArray;
                            str18 = str;
                            obj2 = obj5;
                            str16 = str12;
                        } else {
                            if (Intrinsics.areEqual(str30, kProperty1.getReturnType().toString())) {
                                strLogTypeOf$default2 = INSTANCE.logTypeOf(str30, true);
                                str13 = str34;
                                str14 = str30;
                            } else {
                                str13 = str34;
                                str14 = str30;
                                strLogTypeOf$default2 = logTypeOf$default(INSTANCE, objCall2, false, 2, null);
                            }
                            if (Intrinsics.areEqual(name, "Companion") && objCall2 != null) {
                                Reflection.getOrCreateKotlinClass(objCall2.getClass()).isCompanion();
                                str15 = str25;
                                str17 = str36;
                                jsonArray5 = jsonArray;
                                str18 = str;
                                obj2 = obj5;
                                str16 = str12;
                            } else {
                                JsonObject jsonObject21 = new JsonObject();
                                jsonObject21.add(str25, new JsonPrimitive(strLogTypeOf$default2));
                                ClassLogWrapper classLogWrapper3 = INSTANCE;
                                if (!classLogWrapper3.needSubType(strLogTypeOf$default2, objCall2) || (strLogSubTypeOf = classLogWrapper3.logSubTypeOf(objCall2)) == null) {
                                    str15 = str25;
                                } else {
                                    str15 = str25;
                                    jsonObject21.add("subType", new JsonPrimitive(strLogSubTypeOf));
                                }
                                jsonObject21.add("name", new JsonPrimitive(name));
                                if (objCall2 instanceof Function) {
                                    KFunction kFunctionReflect2 = ReflectLambdaKt.reflect((Function) objCall2);
                                    if (kFunctionReflect2 != null) {
                                        JsonArray jsonArray12 = new JsonArray();
                                        for (Iterator it5 = kFunctionReflect2.getParameters().iterator(); it5.hasNext(); it5 = it5) {
                                            jsonArray12.add(new JsonPrimitive(INSTANCE.logTypeOf(((KParameter) it5.next()).getType().toString(), true)));
                                        }
                                        jsonObject21.add("parameter", jsonArray12);
                                        if (!Intrinsics.areEqual("kotlin.Unit", kFunctionReflect2.getReturnType().toString())) {
                                            jsonObject21.add("returned", new JsonPrimitive(INSTANCE.logTypeOf(kFunctionReflect2.getReturnType().toString(), true)));
                                        }
                                    }
                                    str17 = str36;
                                    str18 = str;
                                    obj2 = obj5;
                                    str16 = str12;
                                } else {
                                    JsonElement jsonElementWrapClass = classLogWrapper3.wrapClass(objCall2, objInstance, inputStock, nextLimitCounter);
                                    str16 = str12;
                                    if (Intrinsics.areEqual(str16, strLogTypeOf$default2) && (jsonElementWrapClass instanceof JsonObject)) {
                                        Set<Map.Entry<String, JsonElement>> setEntrySet = ((JsonObject) jsonElementWrapClass).entrySet();
                                        String str37 = str33;
                                        Intrinsics.checkNotNullExpressionValue(setEntrySet, str37);
                                        Iterator<T> it6 = setEntrySet.iterator();
                                        while (it6.hasNext()) {
                                            Map.Entry entry2 = (Map.Entry) it6.next();
                                            jsonObject21.add((String) entry2.getKey(), (JsonElement) entry2.getValue());
                                        }
                                        str33 = str37;
                                        str17 = str36;
                                        str18 = str;
                                        obj2 = obj5;
                                    } else {
                                        String str38 = str33;
                                        if (Intrinsics.areEqual(str16, strLogTypeOf$default2)) {
                                            str33 = str38;
                                            obj2 = obj5;
                                            if (Intrinsics.areEqual(obj2, jsonElementWrapClass.toString())) {
                                                str17 = str36;
                                                jsonObject21.add(str17, jsonElementWrapClass);
                                                Intrinsics.checkNotNull(objCall2);
                                                JsonPrimitive jsonPrimitive = new JsonPrimitive(classLogWrapper3.logClassOf(objCall2));
                                                str18 = str;
                                                jsonObject21.add(str18, jsonPrimitive);
                                            } else {
                                                str17 = str36;
                                                str18 = str;
                                            }
                                        } else {
                                            str33 = str38;
                                            str17 = str36;
                                            str18 = str;
                                            obj2 = obj5;
                                        }
                                        jsonObject21.add(str17, jsonElementWrapClass);
                                    }
                                }
                                jsonArray5 = jsonArray;
                                jsonArray5.add(jsonObject21);
                            }
                        }
                        jsonArray = jsonArray5;
                        str35 = str17;
                        str = str18;
                        obj4 = obj2;
                        it3 = it4;
                        str34 = str13;
                        str30 = str14;
                        str26 = str16;
                        str25 = str15;
                    }
                    str9 = str35;
                    str11 = str34;
                    jsonArray4 = jsonArray;
                    if (zIsAnonymousClass && (!orCreateKotlinClass.getSupertypes().isEmpty())) {
                        JsonPrimitive jsonPrimitive2 = new JsonPrimitive(orCreateKotlinClass.getSupertypes().get(0).toString());
                        str10 = str11;
                        if (!jsonObject.has(str10)) {
                            JsonObject jsonObject22 = new JsonObject();
                            jsonObject22.add("name", jsonPrimitive2);
                            jsonObject.add(str10, jsonObject22);
                        }
                    } else {
                        str10 = str11;
                    }
                }
                jsonObject19.add(str8, jsonArray4);
                it = KClasses.getDeclaredMemberFunctions(orCreateKotlinClass).iterator();
                while (it.hasNext()) {
                    KFunction kFunction = (KFunction) it.next();
                    String name2 = kFunction.getName();
                    try {
                        KCallablesJvm.setAccessible(kFunction, true);
                        if ((objInstance instanceof IUTSSourceMap) && Intrinsics.areEqual("__$getOriginalPosition", name2)) {
                            R rCall = kFunction.call(objInstance);
                            if (rCall instanceof UTSSourceMapPosition) {
                                JsonObject jsonObject23 = new JsonObject();
                                UTSSourceMapPosition uTSSourceMapPosition2 = (UTSSourceMapPosition) rCall;
                                jsonObject23.addProperty("name", uTSSourceMapPosition2.getName());
                                jsonObject23.addProperty("file", uTSSourceMapPosition2.getFile());
                                jsonObject23.addProperty("column", Integer.valueOf(uTSSourceMapPosition2.getColumn()));
                                jsonObject23.addProperty("line", Integer.valueOf(uTSSourceMapPosition2.getLine()));
                                jsonObject.add(str10, jsonObject23);
                            }
                        }
                    } catch (Throwable unused3) {
                    }
                }
                jsonObject19.add("methods", jsonArray11);
                jsonObject.add(str9, jsonObject19);
            } else {
                Iterator<Map.Entry<String, Object>> it7 = ((LogSelfV2) objInstance).toLogMap().entrySet().iterator();
                while (it7.hasNext()) {
                    Map.Entry<String, Object> next = it7.next();
                    Iterator<Map.Entry<String, Object>> it8 = it7;
                    String key = next.getKey();
                    Object value2 = next.getValue();
                    String str39 = str31;
                    JsonObject jsonObject24 = new JsonObject();
                    String str40 = str29;
                    if (Intrinsics.areEqual(str32, key) && (value2 instanceof JsonObject)) {
                        jsonObject18.add(str32, (JsonElement) value2);
                        str19 = str32;
                        str20 = str28;
                        jsonObject4 = jsonObject18;
                        str21 = str27;
                        jsonArray6 = jsonArray;
                        str22 = str;
                        str23 = str40;
                    } else {
                        if (value2 instanceof UTSLogInfo) {
                            UTSLogInfo uTSLogInfo2 = (UTSLogInfo) value2;
                            str19 = str32;
                            jsonObject4 = jsonObject18;
                            strLogTypeOf$default3 = INSTANCE.logTypeOf(uTSLogInfo2.getType(), true);
                            value2 = uTSLogInfo2.getValue();
                        } else {
                            str19 = str32;
                            jsonObject4 = jsonObject18;
                            if (value2 instanceof UTSNumber) {
                                value2 = Double.valueOf(((UTSNumber) value2).getValue());
                                strLogTypeOf$default3 = "Number";
                            } else {
                                str20 = str28;
                                strLogTypeOf$default3 = logTypeOf$default(INSTANCE, value2, false, 2, null);
                                jsonObject24.add("type", new JsonPrimitive(strLogTypeOf$default3));
                                classLogWrapper = INSTANCE;
                                if (classLogWrapper.needSubType(strLogTypeOf$default3, value2) && (strLogSubTypeOf2 = classLogWrapper.logSubTypeOf(value2)) != null) {
                                    jsonObject24.add("subType", new JsonPrimitive(strLogSubTypeOf2));
                                }
                                jsonObject24.add("name", new JsonPrimitive(key));
                                if (!(value2 instanceof Function)) {
                                    KFunction kFunctionReflect3 = ReflectLambdaKt.reflect((Function) value2);
                                    if (kFunctionReflect3 != null) {
                                        JsonArray jsonArray13 = new JsonArray();
                                        for (Iterator it9 = kFunctionReflect3.getParameters().iterator(); it9.hasNext(); it9 = it9) {
                                            jsonArray13.add(new JsonPrimitive(INSTANCE.logTypeOf(((KParameter) it9.next()).getType().toString(), true)));
                                        }
                                        jsonObject24.add("parameter", jsonArray13);
                                        if (!Intrinsics.areEqual("kotlin.Unit", kFunctionReflect3.getReturnType().toString())) {
                                            jsonObject24.add("returned", new JsonPrimitive(logTypeOf$default(INSTANCE, kFunctionReflect3.getReturnType().toString(), false, 2, null)));
                                        }
                                    }
                                } else {
                                    JsonElement jsonElementWrapClass2 = classLogWrapper.wrapClass(value2, objInstance, inputStock, nextLimitCounter);
                                    if (Intrinsics.areEqual("object", strLogTypeOf$default3) && (jsonElementWrapClass2 instanceof JsonObject)) {
                                        Set<Map.Entry<String, JsonElement>> setEntrySet2 = ((JsonObject) jsonElementWrapClass2).entrySet();
                                        String str41 = str20;
                                        Intrinsics.checkNotNullExpressionValue(setEntrySet2, str41);
                                        Iterator<T> it10 = setEntrySet2.iterator();
                                        while (it10.hasNext()) {
                                            Map.Entry entry3 = (Map.Entry) it10.next();
                                            jsonObject24.add((String) entry3.getKey(), (JsonElement) entry3.getValue());
                                        }
                                        str20 = str41;
                                    } else {
                                        String str42 = str20;
                                        if (Intrinsics.areEqual("object", strLogTypeOf$default3)) {
                                            str20 = str42;
                                            str23 = str40;
                                            if (Intrinsics.areEqual(str23, jsonElementWrapClass2.toString())) {
                                                str21 = str27;
                                                jsonObject24.add(str21, jsonElementWrapClass2);
                                                Intrinsics.checkNotNull(value2);
                                                JsonPrimitive jsonPrimitive3 = new JsonPrimitive(classLogWrapper.logClassOf(value2));
                                                str22 = str;
                                                jsonObject24.add(str22, jsonPrimitive3);
                                                jsonArray6 = jsonArray;
                                                jsonArray6.add(jsonObject24);
                                            } else {
                                                str21 = str27;
                                                str22 = str;
                                            }
                                        } else {
                                            str20 = str42;
                                            str21 = str27;
                                            str22 = str;
                                            str23 = str40;
                                        }
                                        jsonObject24.add(str21, jsonElementWrapClass2);
                                        jsonArray6 = jsonArray;
                                        jsonArray6.add(jsonObject24);
                                    }
                                }
                                str21 = str27;
                                str22 = str;
                                str23 = str40;
                                jsonArray6 = jsonArray;
                                jsonArray6.add(jsonObject24);
                            }
                        }
                        str20 = str28;
                        jsonObject24.add("type", new JsonPrimitive(strLogTypeOf$default3));
                        classLogWrapper = INSTANCE;
                        if (classLogWrapper.needSubType(strLogTypeOf$default3, value2)) {
                            jsonObject24.add("subType", new JsonPrimitive(strLogSubTypeOf2));
                        }
                        jsonObject24.add("name", new JsonPrimitive(key));
                        if (!(value2 instanceof Function)) {
                        }
                        str21 = str27;
                        str22 = str;
                        str23 = str40;
                        jsonArray6 = jsonArray;
                        jsonArray6.add(jsonObject24);
                    }
                    str27 = str21;
                    str = str22;
                    jsonArray = jsonArray6;
                    str29 = str23;
                    it7 = it8;
                    str32 = str19;
                    str31 = str39;
                    jsonObject18 = jsonObject4;
                    str28 = str20;
                }
                str11 = str32;
                JsonObject jsonObject25 = jsonObject18;
                str8 = str31;
                String str43 = str27;
                JsonArray jsonArray14 = jsonArray;
                if (objInstance instanceof UTSJSONObject) {
                    jsonObject = jsonObject25;
                    if (!jsonObject.has(str11)) {
                        JsonObject jsonObject26 = new JsonObject();
                        jsonObject26.add("name", new JsonPrimitive("UTSJSONObject"));
                        jsonObject.add(str11, jsonObject26);
                    } else {
                        JsonElement jsonElement = jsonObject.get(str11);
                        if (jsonElement instanceof JsonObject) {
                            ((JsonObject) jsonElement).add("name", new JsonPrimitive("UTSJSONObject"));
                        }
                        jsonObject.add(str11, jsonElement);
                    }
                    str10 = str11;
                    str9 = str43;
                    jsonArray4 = jsonArray14;
                    jsonObject19.add(str8, jsonArray4);
                    it = KClasses.getDeclaredMemberFunctions(orCreateKotlinClass).iterator();
                    while (it.hasNext()) {
                    }
                    jsonObject19.add("methods", jsonArray11);
                    jsonObject.add(str9, jsonObject19);
                } else {
                    jsonObject = jsonObject25;
                    str9 = str43;
                    jsonArray4 = jsonArray14;
                    str10 = str11;
                    jsonObject19.add(str8, jsonArray4);
                    it = KClasses.getDeclaredMemberFunctions(orCreateKotlinClass).iterator();
                    while (it.hasNext()) {
                    }
                    jsonObject19.add("methods", jsonArray11);
                    jsonObject.add(str9, jsonObject19);
                }
            }
            return jsonObject2;
        }
        String str44 = "wrapObjectRet.entrySet()";
        String str45 = "type";
        Object obj6 = "kotlin.Number";
        String str46 = "properties";
        String str47 = str27;
        JsonArray jsonArray15 = jsonArray;
        jsonObject = jsonObject18;
        JsonObject jsonObject27 = jsonObject19;
        Object obj7 = "\"[Circular]\"";
        if (Intrinsics.areEqual("array", strLogSubTypeOf3)) {
            if (objInstance instanceof Object[]) {
                int i = 0;
                for (Object obj8 : (Object[]) objInstance) {
                    JsonElement jsonElementWrapClass3 = INSTANCE.wrapClass(obj8, null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass3 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass3).addProperty("name", Integer.valueOf(i));
                    }
                    jsonArray15.add(jsonElementWrapClass3);
                    i++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof byte[]) {
                int i2 = 0;
                for (byte b : (byte[]) objInstance) {
                    JsonElement jsonElementWrapClass4 = INSTANCE.wrapClass(Byte.valueOf(b), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass4 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass4).addProperty("name", Integer.valueOf(i2));
                    }
                    jsonArray15.add(jsonElementWrapClass4);
                    i2++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof char[]) {
                int i3 = 0;
                for (char c : (char[]) objInstance) {
                    JsonElement jsonElementWrapClass5 = INSTANCE.wrapClass(Character.valueOf(c), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass5 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass5).addProperty("name", Integer.valueOf(i3));
                    }
                    jsonArray15.add(jsonElementWrapClass5);
                    i3++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof short[]) {
                int i4 = 0;
                for (short s : (short[]) objInstance) {
                    JsonElement jsonElementWrapClass6 = INSTANCE.wrapClass(Short.valueOf(s), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass6 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass6).addProperty("name", Integer.valueOf(i4));
                    }
                    jsonArray15.add(jsonElementWrapClass6);
                    i4++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof int[]) {
                int i5 = 0;
                for (int i6 : (int[]) objInstance) {
                    JsonElement jsonElementWrapClass7 = INSTANCE.wrapClass(Integer.valueOf(i6), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass7 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass7).addProperty("name", Integer.valueOf(i5));
                    }
                    jsonArray15.add(jsonElementWrapClass7);
                    i5++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof long[]) {
                int i7 = 0;
                for (long j : (long[]) objInstance) {
                    JsonElement jsonElementWrapClass8 = INSTANCE.wrapClass(Long.valueOf(j), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass8 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass8).addProperty("name", Integer.valueOf(i7));
                    }
                    jsonArray15.add(jsonElementWrapClass8);
                    i7++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof float[]) {
                int i8 = 0;
                for (float f : (float[]) objInstance) {
                    JsonElement jsonElementWrapClass9 = INSTANCE.wrapClass(Float.valueOf(f), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass9 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass9).addProperty("name", Integer.valueOf(i8));
                    }
                    jsonArray15.add(jsonElementWrapClass9);
                    i8++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof double[]) {
                int i9 = 0;
                for (double d : (double[]) objInstance) {
                    JsonElement jsonElementWrapClass10 = INSTANCE.wrapClass(Double.valueOf(d), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass10 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass10).addProperty("name", Integer.valueOf(i9));
                    }
                    jsonArray15.add(jsonElementWrapClass10);
                    i9++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            if (objInstance instanceof boolean[]) {
                int i10 = 0;
                for (boolean z4 : (boolean[]) objInstance) {
                    JsonElement jsonElementWrapClass11 = INSTANCE.wrapClass(Boolean.valueOf(z4), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass11 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass11).addProperty("name", Integer.valueOf(i10));
                    }
                    jsonArray15.add(jsonElementWrapClass11);
                    i10++;
                }
                jsonObject27.add(str46, jsonArray15);
            } else if (objInstance instanceof List) {
                Iterator it11 = ((Iterable) objInstance).iterator();
                int i11 = 0;
                while (it11.hasNext()) {
                    JsonElement jsonElementWrapClass12 = INSTANCE.wrapClass(it11.next(), null, inputStock, nextLimitCounter);
                    if (jsonElementWrapClass12 instanceof JsonObject) {
                        ((JsonObject) jsonElementWrapClass12).addProperty("name", Integer.valueOf(i11));
                    }
                    jsonArray15.add(jsonElementWrapClass12);
                    i11++;
                }
                jsonObject27.add(str46, jsonArray15);
            }
            jsonObject.add(str47, jsonObject27);
        } else {
            if (Intrinsics.areEqual("error", strLogSubTypeOf3)) {
                if (z3) {
                    Iterator it12 = KClasses.getMemberProperties(Reflection.getOrCreateKotlinClass(objInstance.getClass())).iterator();
                    while (it12.hasNext()) {
                        KProperty1 kProperty12 = (KProperty1) it12.next();
                        Iterator it13 = it12;
                        String name3 = kProperty12.getName();
                        JsonObject jsonObject28 = jsonObject;
                        try {
                            jsonObject3 = jsonObject27;
                        } catch (Throwable unused4) {
                            jsonObject3 = jsonObject27;
                        }
                        try {
                            KCallablesJvm.setAccessible(kProperty12, true);
                            objCall = kProperty12.call(objInstance);
                            z = false;
                        } catch (Throwable unused5) {
                            objCall = null;
                            z = true;
                        }
                        if (z) {
                            str4 = str24;
                            str2 = str46;
                            str7 = str;
                            obj = obj7;
                            str5 = str44;
                            str6 = str47;
                            jsonArray3 = jsonArray15;
                        } else {
                            Object obj9 = obj6;
                            if (Intrinsics.areEqual(obj9, kProperty12.getReturnType().toString())) {
                                str2 = str46;
                                jsonArray2 = jsonArray15;
                                strLogTypeOf$default = INSTANCE.logTypeOf(obj9, true);
                                obj6 = obj9;
                            } else {
                                str2 = str46;
                                jsonArray2 = jsonArray15;
                                obj6 = obj9;
                                strLogTypeOf$default = logTypeOf$default(INSTANCE, objCall, false, 2, null);
                            }
                            if (Intrinsics.areEqual(name3, "Companion") && objCall != null) {
                                Reflection.getOrCreateKotlinClass(objCall.getClass()).isCompanion();
                                str6 = str47;
                                str4 = str24;
                                jsonArray3 = jsonArray2;
                                str7 = str;
                                obj = obj7;
                                str5 = str44;
                            } else {
                                JsonObject jsonObject29 = new JsonObject();
                                String str48 = str45;
                                jsonObject29.add(str48, new JsonPrimitive(strLogTypeOf$default));
                                ClassLogWrapper classLogWrapper4 = INSTANCE;
                                if (classLogWrapper4.needSubType(strLogTypeOf$default, objCall)) {
                                    str45 = str48;
                                    String strLogSubTypeOf4 = classLogWrapper4.logSubTypeOf(objCall);
                                    str3 = str47;
                                    if (strLogSubTypeOf4 != null) {
                                        jsonObject29.add(str24, new JsonPrimitive(strLogSubTypeOf4));
                                    }
                                } else {
                                    str3 = str47;
                                    str45 = str48;
                                }
                                jsonObject29.add("name", new JsonPrimitive(name3));
                                if (objCall instanceof Function) {
                                    KFunction kFunctionReflect4 = ReflectLambdaKt.reflect((Function) objCall);
                                    if (kFunctionReflect4 != null) {
                                        JsonArray jsonArray16 = new JsonArray();
                                        Iterator<T> it14 = kFunctionReflect4.getParameters().iterator();
                                        while (it14.hasNext()) {
                                            jsonArray16.add(new JsonPrimitive(INSTANCE.logTypeOf(((KParameter) it14.next()).getType().toString(), true)));
                                            str24 = str24;
                                        }
                                        str4 = str24;
                                        jsonObject29.add("parameter", jsonArray16);
                                        if (!Intrinsics.areEqual("kotlin.Unit", kFunctionReflect4.getReturnType().toString())) {
                                            jsonObject29.add("returned", new JsonPrimitive(INSTANCE.logTypeOf(kFunctionReflect4.getReturnType().toString(), true)));
                                        }
                                        str6 = str3;
                                        str7 = str;
                                        obj = obj7;
                                        str5 = str44;
                                    } else {
                                        str4 = str24;
                                    }
                                    str6 = str3;
                                    str7 = str;
                                    obj = obj7;
                                    str5 = str44;
                                } else {
                                    str4 = str24;
                                    JsonElement jsonElementWrapClass13 = classLogWrapper4.wrapClass(objCall, objInstance, inputStock, nextLimitCounter);
                                    if (Intrinsics.areEqual("object", strLogTypeOf$default) && (jsonElementWrapClass13 instanceof JsonObject)) {
                                        Set<Map.Entry<String, JsonElement>> setEntrySet3 = ((JsonObject) jsonElementWrapClass13).entrySet();
                                        str5 = str44;
                                        Intrinsics.checkNotNullExpressionValue(setEntrySet3, str5);
                                        Iterator<T> it15 = setEntrySet3.iterator();
                                        while (it15.hasNext()) {
                                            Map.Entry entry4 = (Map.Entry) it15.next();
                                            jsonObject29.add((String) entry4.getKey(), (JsonElement) entry4.getValue());
                                        }
                                        str6 = str3;
                                        str7 = str;
                                        obj = obj7;
                                    } else {
                                        str5 = str44;
                                        if (Intrinsics.areEqual("object", strLogTypeOf$default)) {
                                            obj = obj7;
                                            if (Intrinsics.areEqual(obj, jsonElementWrapClass13.toString())) {
                                                str6 = str3;
                                                jsonObject29.add(str6, jsonElementWrapClass13);
                                                Intrinsics.checkNotNull(objCall);
                                                JsonPrimitive jsonPrimitive4 = new JsonPrimitive(classLogWrapper4.logClassOf(objCall));
                                                str7 = str;
                                                jsonObject29.add(str7, jsonPrimitive4);
                                            } else {
                                                str6 = str3;
                                                str7 = str;
                                            }
                                        } else {
                                            str6 = str3;
                                            str7 = str;
                                            obj = obj7;
                                        }
                                        jsonObject29.add(str6, jsonElementWrapClass13);
                                    }
                                }
                                jsonArray3 = jsonArray2;
                                jsonArray3.add(jsonObject29);
                            }
                        }
                        it12 = it13;
                        jsonArray15 = jsonArray3;
                        str44 = str5;
                        str = str7;
                        str47 = str6;
                        obj7 = obj;
                        jsonObject27 = jsonObject3;
                        str24 = str4;
                        str46 = str2;
                        jsonObject = jsonObject28;
                    }
                }
                JsonObject jsonObject30 = jsonObject27;
                String str49 = str46;
                JsonObject jsonObject31 = jsonObject;
                String str50 = str47;
                JsonArray jsonArray17 = jsonArray15;
                if (objInstance instanceof InvocationTargetException) {
                    Throwable targetEx = ((InvocationTargetException) objInstance).getTargetException();
                    Intrinsics.checkNotNullExpressionValue(targetEx, "targetEx");
                    strStackTraceToString = ExceptionsKt.stackTraceToString(targetEx);
                } else {
                    strStackTraceToString = z3 ? ExceptionsKt.stackTraceToString((Throwable) objInstance) : "";
                }
                jsonObject30.add(str49, jsonArray17);
                jsonObject30.add("stack", new JsonPrimitive(strStackTraceToString));
                jsonObject2 = jsonObject31;
                jsonObject2.add(str50, jsonObject30);
            } else {
                jsonObject2 = jsonObject;
                if ((objInstance instanceof UTSRegExp) || (objInstance instanceof Date)) {
                    jsonObject2.add(str47, new JsonPrimitive(objInstance.toString()));
                } else if (objInstance instanceof java.util.Date) {
                    jsonObject2.add(str47, new JsonPrimitive(new Date(Long.valueOf(((java.util.Date) objInstance).getTime())).toString()));
                }
            }
            return jsonObject2;
        }
        jsonObject2 = jsonObject;
        return jsonObject2;
    }

    private final String logClassOf(Object input) {
        if (input instanceof Class) {
            return ((Class) input).getName();
        }
        if (input instanceof KClass) {
            return JvmClassMappingKt.getJavaClass((KClass) input).getName();
        }
        String qualifiedName = Reflection.getOrCreateKotlinClass(input.getClass()).getQualifiedName();
        return qualifiedName != null ? qualifiedName : input.getClass().getName();
    }

    private final boolean needSubType(String type, Object value) {
        return Intrinsics.areEqual(type, "object") || (value instanceof Number);
    }

    private final String logSubTypeOf(Object input) {
        return ((input instanceof UTSArray) || (input instanceof List) || (input instanceof Object[]) || (input instanceof byte[]) || (input instanceof char[]) || (input instanceof short[]) || (input instanceof float[]) || (input instanceof double[]) || (input instanceof int[]) || (input instanceof boolean[]) || (input instanceof long[])) ? "array" : ((input instanceof UTSRegExp) || (input instanceof Regex)) ? "regexp" : ((input instanceof Date) || (input instanceof java.util.Date)) ? "date" : input instanceof Number ? "number" : input instanceof String ? "string" : input instanceof Throwable ? "error" : input instanceof Set ? "set" : input instanceof Map ? "map" : input instanceof Function ? "function" : ((input instanceof Class) || (input instanceof KClass)) ? "class" : "object";
    }

    static /* synthetic */ String logTypeOf$default(ClassLogWrapper classLogWrapper, Object obj, boolean z, int i, Object obj2) {
        if ((i & 2) != 0) {
            z = false;
        }
        return classLogWrapper.logTypeOf(obj, z);
    }

    private final String logTypeOf(Object input, boolean isReturnTag) {
        if (input == null) {
            return "null";
        }
        if (isReturnTag && (input instanceof String)) {
            return Intrinsics.areEqual("kotlin.Number", input) ? "number" : Intrinsics.areEqual("kotlin.String", input) ? "string" : (String) input;
        }
        return UTSAndroid.INSTANCE.typeof(input);
    }
}
