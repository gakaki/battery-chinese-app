package com.alibaba.fastjson.util;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.PropertyNamingStrategy;
import com.alibaba.fastjson.annotation.JSONCreator;
import com.alibaba.fastjson.annotation.JSONField;
import com.alibaba.fastjson.annotation.JSONPOJOBuilder;
import com.alibaba.fastjson.annotation.JSONType;
import com.alibaba.fastjson.parser.Feature;
import com.alibaba.fastjson.serializer.SerializerFeature;
import com.amap.api.col.p1093sl.C0757jv;
import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.IApp;
import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

/* JADX INFO: loaded from: classes.dex */
public class JavaBeanInfo {
    public final Method buildMethod;
    public final Class<?> builderClass;
    public final Class<?> clazz;
    public final Constructor<?> creatorConstructor;
    public Type[] creatorConstructorParameterTypes;
    public String[] creatorConstructorParameters;
    public final Constructor<?> defaultConstructor;
    public final int defaultConstructorParameterSize;
    public final Method factoryMethod;
    public final FieldInfo[] fields;
    public final JSONType jsonType;

    /* JADX INFO: renamed from: kotlin, reason: collision with root package name */
    public boolean f7326kotlin;
    public Constructor<?> kotlinDefaultConstructor;
    public String[] orders;
    public final int parserFeatures;
    public final FieldInfo[] sortedFields;
    public final String typeKey;
    public final String typeName;

    public JavaBeanInfo(Class<?> cls, Class<?> cls2, Constructor<?> constructor, Constructor<?> constructor2, Method method, Method method2, JSONType jSONType, List<FieldInfo> list) {
        JSONField jSONField;
        this.clazz = cls;
        this.builderClass = cls2;
        this.defaultConstructor = constructor;
        this.creatorConstructor = constructor2;
        this.factoryMethod = method;
        this.parserFeatures = TypeUtils.getParserFeatures(cls);
        this.buildMethod = method2;
        this.jsonType = jSONType;
        if (jSONType != null) {
            String strTypeName = jSONType.typeName();
            String strTypeKey = jSONType.typeKey();
            this.typeKey = strTypeKey.length() <= 0 ? null : strTypeKey;
            if (strTypeName.length() != 0) {
                this.typeName = strTypeName;
            } else {
                this.typeName = cls.getName();
            }
            String[] strArrOrders = jSONType.orders();
            this.orders = strArrOrders.length == 0 ? null : strArrOrders;
        } else {
            this.typeName = cls.getName();
            this.typeKey = null;
            this.orders = null;
        }
        FieldInfo[] fieldInfoArr = new FieldInfo[list.size()];
        this.fields = fieldInfoArr;
        list.toArray(fieldInfoArr);
        FieldInfo[] fieldInfoArr2 = new FieldInfo[fieldInfoArr.length];
        int i = 0;
        if (this.orders != null) {
            LinkedHashMap linkedHashMap = new LinkedHashMap(list.size());
            for (FieldInfo fieldInfo : fieldInfoArr) {
                linkedHashMap.put(fieldInfo.name, fieldInfo);
            }
            int i2 = 0;
            for (String str : this.orders) {
                FieldInfo fieldInfo2 = (FieldInfo) linkedHashMap.get(str);
                if (fieldInfo2 != null) {
                    fieldInfoArr2[i2] = fieldInfo2;
                    linkedHashMap.remove(str);
                    i2++;
                }
            }
            Iterator it = linkedHashMap.values().iterator();
            while (it.hasNext()) {
                fieldInfoArr2[i2] = (FieldInfo) it.next();
                i2++;
            }
        } else {
            System.arraycopy(fieldInfoArr, 0, fieldInfoArr2, 0, fieldInfoArr.length);
            Arrays.sort(fieldInfoArr2);
        }
        this.sortedFields = Arrays.equals(this.fields, fieldInfoArr2) ? this.fields : fieldInfoArr2;
        if (constructor != null) {
            this.defaultConstructorParameterSize = constructor.getParameterTypes().length;
        } else if (method != null) {
            this.defaultConstructorParameterSize = method.getParameterTypes().length;
        } else {
            this.defaultConstructorParameterSize = 0;
        }
        if (constructor2 != null) {
            this.creatorConstructorParameterTypes = constructor2.getParameterTypes();
            boolean zIsKotlin = TypeUtils.isKotlin(cls);
            this.f7326kotlin = zIsKotlin;
            if (zIsKotlin) {
                this.creatorConstructorParameters = TypeUtils.getKoltinConstructorParameters(cls);
                try {
                    this.kotlinDefaultConstructor = cls.getConstructor(new Class[0]);
                } catch (Throwable unused) {
                }
                Annotation[][] parameterAnnotations = TypeUtils.getParameterAnnotations(constructor2);
                for (int i3 = 0; i3 < this.creatorConstructorParameters.length && i3 < parameterAnnotations.length; i3++) {
                    Annotation[] annotationArr = parameterAnnotations[i3];
                    int length = annotationArr.length;
                    int i4 = 0;
                    while (true) {
                        if (i4 >= length) {
                            jSONField = null;
                            break;
                        }
                        Annotation annotation = annotationArr[i4];
                        if (annotation instanceof JSONField) {
                            jSONField = (JSONField) annotation;
                            break;
                        }
                        i4++;
                    }
                    if (jSONField != null) {
                        String strName = jSONField.name();
                        if (strName.length() > 0) {
                            this.creatorConstructorParameters[i3] = strName;
                        }
                    }
                }
                return;
            }
            if (this.creatorConstructorParameterTypes.length == this.fields.length) {
                while (true) {
                    Type[] typeArr = this.creatorConstructorParameterTypes;
                    if (i >= typeArr.length) {
                        return;
                    }
                    if (typeArr[i] != this.fields[i].fieldClass) {
                        break;
                    } else {
                        i++;
                    }
                }
            }
            this.creatorConstructorParameters = ASMUtils.lookupParameterNames(constructor2);
        }
    }

    private static FieldInfo getField(List<FieldInfo> list, String str) {
        for (FieldInfo fieldInfo : list) {
            if (fieldInfo.name.equals(str)) {
                return fieldInfo;
            }
            Field field = fieldInfo.field;
            if (field != null && fieldInfo.getAnnotation() != null && field.getName().equals(str)) {
                return fieldInfo;
            }
        }
        return null;
    }

    static boolean add(List<FieldInfo> list, FieldInfo fieldInfo) {
        for (int size = list.size() - 1; size >= 0; size--) {
            FieldInfo fieldInfo2 = list.get(size);
            if (fieldInfo2.name.equals(fieldInfo.name) && (!fieldInfo2.getOnly || fieldInfo.getOnly)) {
                if (fieldInfo2.fieldClass.isAssignableFrom(fieldInfo.fieldClass)) {
                    list.set(size, fieldInfo);
                    return true;
                }
                if (fieldInfo2.compareTo(fieldInfo) >= 0) {
                    return false;
                }
                list.set(size, fieldInfo);
                return true;
            }
        }
        list.add(fieldInfo);
        return true;
    }

    public static JavaBeanInfo build(Class<?> cls, Type type, PropertyNamingStrategy propertyNamingStrategy) {
        return build(cls, type, propertyNamingStrategy, false, TypeUtils.compatibleWithJavaBean, false);
    }

    private static Map<TypeVariable, Type> buildGenericInfo(Class<?> cls) {
        Class<? super Object> superclass = cls.getSuperclass();
        HashMap map = null;
        if (superclass == null) {
            return null;
        }
        while (true) {
            Class<? super Object> cls2 = superclass;
            Class<?> cls3 = cls;
            cls = cls2;
            if (cls == null || cls == Object.class) {
                break;
            }
            if (cls3.getGenericSuperclass() instanceof ParameterizedType) {
                Type[] actualTypeArguments = ((ParameterizedType) cls3.getGenericSuperclass()).getActualTypeArguments();
                TypeVariable<Class<?>>[] typeParameters = cls.getTypeParameters();
                for (int i = 0; i < actualTypeArguments.length; i++) {
                    if (map == null) {
                        map = new HashMap();
                    }
                    if (map.containsKey(actualTypeArguments[i])) {
                        map.put(typeParameters[i], map.get(actualTypeArguments[i]));
                    } else {
                        map.put(typeParameters[i], actualTypeArguments[i]);
                    }
                }
            }
            superclass = cls.getSuperclass();
        }
        return map;
    }

    public static JavaBeanInfo build(Class<?> cls, Type type, PropertyNamingStrategy propertyNamingStrategy, boolean z, boolean z2) {
        return build(cls, type, propertyNamingStrategy, z, z2, false);
    }

    /* JADX WARN: Code restructure failed: missing block: B:142:0x02ab, code lost:
    
        r7 = r1;
        r22 = r3;
     */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0260  */
    /* JADX WARN: Removed duplicated region for block: B:178:0x032b  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x0331  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x045e  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x062c  */
    /* JADX WARN: Removed duplicated region for block: B:302:0x0640  */
    /* JADX WARN: Removed duplicated region for block: B:404:0x0859  */
    /* JADX WARN: Removed duplicated region for block: B:412:0x088e  */
    /* JADX WARN: Removed duplicated region for block: B:423:0x090c  */
    /* JADX WARN: Removed duplicated region for block: B:426:0x091f  */
    /* JADX WARN: Removed duplicated region for block: B:431:0x0969  */
    /* JADX WARN: Removed duplicated region for block: B:477:0x0a3a  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00c2  */
    /* JADX WARN: Removed duplicated region for block: B:493:0x0aaf A[LOOP:7: B:492:0x0aad->B:493:0x0aaf, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:514:0x094e A[EDGE_INSN: B:514:0x094e->B:429:0x094e BREAK  A[LOOP:4: B:298:0x0627->B:428:0x093d], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x01a4  */
    /* JADX WARN: Removed duplicated region for block: B:91:0x01ae  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static JavaBeanInfo build(Class<?> cls, Type type, PropertyNamingStrategy propertyNamingStrategy, boolean z, boolean z2, boolean z3) {
        Constructor<?> defaultConstructor;
        Constructor<?> constructor;
        ArrayList arrayList;
        PropertyNamingStrategy propertyNamingStrategy2;
        Method[] methodArr;
        Constructor<?> constructor2;
        String str;
        Field[] fieldArr;
        Class<?> cls2;
        JSONType jSONType;
        PropertyNamingStrategy propertyNamingStrategy3;
        Method[] methodArr2;
        char c;
        int length;
        int i;
        String str2;
        int i2;
        int length2;
        int i3;
        Class<?> superclass;
        JSONField jSONField;
        String propertyNameByMethodName;
        Field[] fieldArr2;
        Field field;
        Field[] fieldArr3;
        int i4;
        String str3;
        int i5;
        Method[] methodArr3;
        int i6;
        int i7;
        ArrayList arrayList2;
        Class<?> cls3;
        Field[] fieldArr4;
        String propertyNameByMethodName2;
        Field field2;
        Field[] fieldArr5;
        String str4;
        Class<?> cls4;
        Method[] methodArr4;
        JSONField jSONField2;
        int i8;
        PropertyNamingStrategy propertyNamingStrategy4;
        PropertyNamingStrategy propertyNamingStrategy5;
        Field[] fieldArr6;
        int i9;
        int i10;
        Method[] methodArr5;
        String str5;
        String str6;
        Field[] fieldArr7;
        Class<?> cls5;
        JSONType jSONType2;
        PropertyNamingStrategy propertyNamingStrategy6;
        int i11;
        Method[] methodArr6;
        int i12;
        int i13;
        int i14;
        String str7;
        StringBuilder sb;
        String str8;
        String str9;
        char cCharAt;
        Constructor<?> creatorConstructor;
        String[] strArr;
        String[] strArrLookupParameterNames;
        String[] strArrLookupParameterNames2;
        JSONField jSONField3;
        int iM716of;
        int i15;
        int i16;
        JSONField jSONField4;
        String strName;
        int i17;
        int i18;
        int iM716of2;
        JSONField jSONField5;
        Field field3;
        String strName2;
        int iOrdinal;
        int iM717of;
        int iM716of3;
        Field field4;
        Field field5;
        String[] strArr2;
        Constructor<?> creatorConstructor2;
        PropertyNamingStrategy propertyNamingStrategyNaming;
        Class<?> cls6 = cls;
        boolean z4 = z3;
        JSONType jSONType3 = (JSONType) TypeUtils.getAnnotation(cls6, JSONType.class);
        PropertyNamingStrategy propertyNamingStrategy7 = (jSONType3 == null || (propertyNamingStrategyNaming = jSONType3.naming()) == null || propertyNamingStrategyNaming == PropertyNamingStrategy.CamelCase) ? propertyNamingStrategy : propertyNamingStrategyNaming;
        Class<?> builderClass = getBuilderClass(cls6, jSONType3);
        Field[] declaredFields = cls.getDeclaredFields();
        Method[] methods = cls.getMethods();
        Map<TypeVariable, Type> mapBuildGenericInfo = buildGenericInfo(cls);
        boolean zIsKotlin = TypeUtils.isKotlin(cls);
        Constructor<?>[] declaredConstructors = cls.getDeclaredConstructors();
        if (!zIsKotlin || declaredConstructors.length == 1) {
            if (builderClass == null) {
                defaultConstructor = getDefaultConstructor(cls6, declaredConstructors);
            } else {
                defaultConstructor = getDefaultConstructor(builderClass, builderClass.getDeclaredConstructors());
            }
            constructor = defaultConstructor;
        } else {
            constructor = null;
        }
        Method method = null;
        Method factoryMethod = null;
        ArrayList arrayList3 = new ArrayList();
        if (z) {
            for (Class<?> superclass2 = cls6; superclass2 != null; superclass2 = superclass2.getSuperclass()) {
                computeFields(cls6, type, propertyNamingStrategy7, arrayList3, superclass2.getDeclaredFields());
            }
            if (constructor != null) {
                TypeUtils.setAccessible(constructor);
            }
            return new JavaBeanInfo(cls, builderClass, constructor, null, null, null, jSONType3, arrayList3);
        }
        boolean z5 = cls.isInterface() || Modifier.isAbstract(cls.getModifiers());
        if ((constructor == null && builderClass == null) || z5) {
            Type mixInAnnotations = JSON.getMixInAnnotations(cls);
            if (!(mixInAnnotations instanceof Class) || (creatorConstructor2 = getCreatorConstructor(((Class) mixInAnnotations).getConstructors())) == null) {
                creatorConstructor = null;
                if (creatorConstructor == null) {
                    creatorConstructor = getCreatorConstructor(declaredConstructors);
                }
                constructor2 = creatorConstructor;
                if (constructor2 == null && !z5) {
                    TypeUtils.setAccessible(constructor2);
                    Class<?>[] parameterTypes = constructor2.getParameterTypes();
                    if (parameterTypes.length > 0) {
                        String[] strArrLookupParameterNames3 = null;
                        int i19 = 0;
                        for (Annotation[][] parameterAnnotations = TypeUtils.getParameterAnnotations(constructor2); i19 < parameterTypes.length && i19 < parameterAnnotations.length; parameterAnnotations = parameterAnnotations) {
                            Annotation[] annotationArr = parameterAnnotations[i19];
                            int length3 = annotationArr.length;
                            int i20 = 0;
                            while (true) {
                                if (i20 >= length3) {
                                    jSONField5 = null;
                                    break;
                                }
                                Annotation annotation = annotationArr[i20];
                                Annotation[] annotationArr2 = annotationArr;
                                if (annotation instanceof JSONField) {
                                    jSONField5 = (JSONField) annotation;
                                    break;
                                }
                                i20++;
                                annotationArr = annotationArr2;
                            }
                            Class<?> cls7 = parameterTypes[i19];
                            Type type2 = constructor2.getGenericParameterTypes()[i19];
                            if (jSONField5 != null) {
                                field3 = TypeUtils.getField(cls6, jSONField5.name(), declaredFields);
                                iOrdinal = jSONField5.ordinal();
                                iM717of = SerializerFeature.m717of(jSONField5.serialzeFeatures());
                                iM716of3 = Feature.m716of(jSONField5.parseFeatures());
                                strName2 = jSONField5.name();
                            } else {
                                field3 = null;
                                strName2 = null;
                                iOrdinal = 0;
                                iM717of = 0;
                                iM716of3 = 0;
                            }
                            if (strName2 == null || strName2.length() == 0) {
                                if (strArrLookupParameterNames3 == null) {
                                    strArrLookupParameterNames3 = ASMUtils.lookupParameterNames(constructor2);
                                }
                                strName2 = strArrLookupParameterNames3[i19];
                            }
                            if (field3 == null) {
                                if (strArrLookupParameterNames3 == null) {
                                    if (zIsKotlin) {
                                        strArrLookupParameterNames3 = TypeUtils.getKoltinConstructorParameters(cls);
                                    } else {
                                        strArrLookupParameterNames3 = ASMUtils.lookupParameterNames(constructor2);
                                    }
                                }
                                field4 = field3;
                                if (strArrLookupParameterNames3.length > i19) {
                                    strArr2 = strArrLookupParameterNames3;
                                    field5 = TypeUtils.getField(cls6, strArrLookupParameterNames3[i19], declaredFields);
                                }
                                ArrayList arrayList4 = arrayList3;
                                add(arrayList4, new FieldInfo(strName2, cls, cls7, type2, field5, iOrdinal, iM717of, iM716of3));
                                i19++;
                                parameterTypes = parameterTypes;
                                methods = methods;
                                arrayList3 = arrayList4;
                                propertyNamingStrategy7 = propertyNamingStrategy7;
                                strArrLookupParameterNames3 = strArr2;
                            } else {
                                field4 = field3;
                            }
                            field5 = field4;
                            strArr2 = strArrLookupParameterNames3;
                            ArrayList arrayList42 = arrayList3;
                            add(arrayList42, new FieldInfo(strName2, cls, cls7, type2, field5, iOrdinal, iM717of, iM716of3));
                            i19++;
                            parameterTypes = parameterTypes;
                            methods = methods;
                            arrayList3 = arrayList42;
                            propertyNamingStrategy7 = propertyNamingStrategy7;
                            strArrLookupParameterNames3 = strArr2;
                        }
                    }
                    arrayList = arrayList3;
                    propertyNamingStrategy2 = propertyNamingStrategy7;
                    methodArr = methods;
                } else {
                    arrayList = arrayList3;
                    propertyNamingStrategy2 = propertyNamingStrategy7;
                    methodArr = methods;
                    factoryMethod = getFactoryMethod(cls6, methodArr, z4);
                    if (factoryMethod == null) {
                        TypeUtils.setAccessible(factoryMethod);
                        Class<?>[] parameterTypes2 = factoryMethod.getParameterTypes();
                        if (parameterTypes2.length > 0) {
                            Annotation[][] parameterAnnotations2 = TypeUtils.getParameterAnnotations(factoryMethod);
                            String[] strArrLookupParameterNames4 = null;
                            int i21 = 0;
                            while (i21 < parameterTypes2.length) {
                                Annotation[] annotationArr3 = parameterAnnotations2[i21];
                                int length4 = annotationArr3.length;
                                int i22 = 0;
                                while (true) {
                                    if (i22 >= length4) {
                                        jSONField4 = null;
                                        break;
                                    }
                                    Annotation annotation2 = annotationArr3[i22];
                                    if (annotation2 instanceof JSONField) {
                                        jSONField4 = (JSONField) annotation2;
                                        break;
                                    }
                                    i22++;
                                }
                                if (jSONField4 == null && (!z4 || !TypeUtils.isJacksonCreator(factoryMethod))) {
                                    throw new JSONException("illegal json creator");
                                }
                                if (jSONField4 != null) {
                                    strName = jSONField4.name();
                                    int iOrdinal2 = jSONField4.ordinal();
                                    int iM717of2 = SerializerFeature.m717of(jSONField4.serialzeFeatures());
                                    i17 = iOrdinal2;
                                    iM716of2 = Feature.m716of(jSONField4.parseFeatures());
                                    i18 = iM717of2;
                                } else {
                                    strName = null;
                                    i17 = 0;
                                    i18 = 0;
                                    iM716of2 = 0;
                                }
                                if (strName == null || strName.length() == 0) {
                                    if (strArrLookupParameterNames4 == null) {
                                        strArrLookupParameterNames4 = ASMUtils.lookupParameterNames(factoryMethod);
                                    }
                                    strName = strArrLookupParameterNames4[i21];
                                }
                                String[] strArr3 = strArrLookupParameterNames4;
                                add(arrayList, new FieldInfo(strName, cls, parameterTypes2[i21], factoryMethod.getGenericParameterTypes()[i21], TypeUtils.getField(cls6, strName, declaredFields), i17, i18, iM716of2));
                                i21++;
                                z4 = z3;
                                parameterTypes2 = parameterTypes2;
                                strArrLookupParameterNames4 = strArr3;
                            }
                            return new JavaBeanInfo(cls, builderClass, null, null, factoryMethod, null, jSONType3, arrayList);
                        }
                    } else if (!z5) {
                        String name = cls.getName();
                        if (zIsKotlin && declaredConstructors.length > 0) {
                            String[] koltinConstructorParameters = TypeUtils.getKoltinConstructorParameters(cls);
                            Constructor<?> kotlinConstructor = TypeUtils.getKotlinConstructor(declaredConstructors, koltinConstructorParameters);
                            TypeUtils.setAccessible(kotlinConstructor);
                            constructor2 = kotlinConstructor;
                            strArr = koltinConstructorParameters;
                        } else {
                            int length5 = declaredConstructors.length;
                            String[] strArr4 = null;
                            int i23 = 0;
                            while (true) {
                                if (i23 >= length5) {
                                    strArr = strArr4;
                                    break;
                                }
                                Constructor<?> constructor3 = declaredConstructors[i23];
                                Class<?>[] parameterTypes3 = constructor3.getParameterTypes();
                                if (name.equals("org.springframework.security.web.authentication.WebAuthenticationDetails")) {
                                    if (parameterTypes3.length == 2 && parameterTypes3[0] == String.class && parameterTypes3[1] == String.class) {
                                        constructor3.setAccessible(true);
                                        strArrLookupParameterNames2 = ASMUtils.lookupParameterNames(constructor3);
                                        break;
                                    }
                                    i23++;
                                } else if (name.equals("org.springframework.security.web.authentication.preauth.PreAuthenticatedAuthenticationToken")) {
                                    if (parameterTypes3.length == 3 && parameterTypes3[0] == Object.class && parameterTypes3[1] == Object.class && parameterTypes3[2] == Collection.class) {
                                        constructor3.setAccessible(true);
                                        strArrLookupParameterNames2 = new String[]{"principal", "credentials", "authorities"};
                                        break;
                                    }
                                    i23++;
                                } else {
                                    if (name.equals("org.springframework.security.core.authority.SimpleGrantedAuthority")) {
                                        if (parameterTypes3.length == 1 && parameterTypes3[0] == String.class) {
                                            strArr = new String[]{IApp.ConfigProperty.CONFIG_AUTHORITY};
                                            constructor2 = constructor3;
                                            break;
                                        }
                                    } else if ((constructor3.getModifiers() & 1) != 0 && (strArrLookupParameterNames = ASMUtils.lookupParameterNames(constructor3)) != null && strArrLookupParameterNames.length != 0 && (constructor2 == null || strArr4 == null || strArrLookupParameterNames.length > strArr4.length)) {
                                        constructor2 = constructor3;
                                        strArr4 = strArrLookupParameterNames;
                                    }
                                    i23++;
                                }
                            }
                            Class<?>[] parameterTypes4 = strArr == null ? constructor2.getParameterTypes() : null;
                            if (strArr == null && parameterTypes4.length == strArr.length) {
                                Annotation[][] parameterAnnotations3 = TypeUtils.getParameterAnnotations(constructor2);
                                int i24 = 0;
                                while (i24 < parameterTypes4.length) {
                                    Annotation[] annotationArr4 = parameterAnnotations3[i24];
                                    String str10 = strArr[i24];
                                    int length6 = annotationArr4.length;
                                    int i25 = 0;
                                    while (true) {
                                        if (i25 >= length6) {
                                            jSONField3 = null;
                                            break;
                                        }
                                        Annotation annotation3 = annotationArr4[i25];
                                        if (annotation3 instanceof JSONField) {
                                            jSONField3 = (JSONField) annotation3;
                                            break;
                                        }
                                        i25++;
                                    }
                                    Class<?> cls8 = parameterTypes4[i24];
                                    Type type3 = constructor2.getGenericParameterTypes()[i24];
                                    Field field6 = TypeUtils.getField(cls6, str10, declaredFields);
                                    if (field6 != null && jSONField3 == null) {
                                        jSONField3 = (JSONField) TypeUtils.getAnnotation(field6, JSONField.class);
                                    }
                                    if (jSONField3 == null) {
                                        if ("org.springframework.security.core.userdetails.User".equals(name) && Constants.Value.PASSWORD.equals(str10)) {
                                            iM716of = Feature.InitStringFieldAsEmpty.mask;
                                            i16 = 0;
                                            i15 = 0;
                                        } else {
                                            i16 = 0;
                                            i15 = 0;
                                            iM716of = 0;
                                        }
                                    } else {
                                        String strName3 = jSONField3.name();
                                        if (strName3.length() != 0) {
                                            str10 = strName3;
                                        }
                                        int iOrdinal3 = jSONField3.ordinal();
                                        int iM717of3 = SerializerFeature.m717of(jSONField3.serialzeFeatures());
                                        iM716of = Feature.m716of(jSONField3.parseFeatures());
                                        i15 = iM717of3;
                                        i16 = iOrdinal3;
                                    }
                                    add(arrayList, new FieldInfo(str10, cls, cls8, type3, field6, i16, i15, iM716of));
                                    i24++;
                                    name = name;
                                    strArr = strArr;
                                    parameterTypes4 = parameterTypes4;
                                }
                                if (!zIsKotlin && !cls.getName().equals("javax.servlet.http.Cookie")) {
                                    return new JavaBeanInfo(cls, builderClass, null, constructor2, null, null, jSONType3, arrayList);
                                }
                            } else {
                                throw new JSONException("default constructor not found. " + cls6);
                            }
                        }
                        if (strArr == null) {
                        }
                        if (strArr == null) {
                        }
                        throw new JSONException("default constructor not found. " + cls6);
                    }
                }
            } else {
                try {
                    creatorConstructor = cls6.getConstructor(creatorConstructor2.getParameterTypes());
                } catch (NoSuchMethodException unused) {
                    creatorConstructor = null;
                }
                if (creatorConstructor == null) {
                }
                constructor2 = creatorConstructor;
                if (constructor2 == null) {
                    arrayList = arrayList3;
                    propertyNamingStrategy2 = propertyNamingStrategy7;
                    methodArr = methods;
                    factoryMethod = getFactoryMethod(cls6, methodArr, z4);
                    if (factoryMethod == null) {
                    }
                }
            }
        } else {
            arrayList = arrayList3;
            propertyNamingStrategy2 = propertyNamingStrategy7;
            methodArr = methods;
            constructor2 = null;
        }
        if (constructor != null) {
            TypeUtils.setAccessible(constructor);
        }
        String str11 = "set";
        if (builderClass != null) {
            JSONPOJOBuilder jSONPOJOBuilder = (JSONPOJOBuilder) TypeUtils.getAnnotation(builderClass, JSONPOJOBuilder.class);
            String strWithPrefix = jSONPOJOBuilder != null ? jSONPOJOBuilder.withPrefix() : null;
            if (strWithPrefix == null) {
                strWithPrefix = "with";
            }
            String str12 = strWithPrefix;
            Method[] methods2 = builderClass.getMethods();
            int length7 = methods2.length;
            int i26 = 0;
            while (i26 < length7) {
                Method method2 = methods2[i26];
                if (!Modifier.isStatic(method2.getModifiers()) && method2.getReturnType().equals(builderClass)) {
                    JSONField superMethodAnnotation = (JSONField) TypeUtils.getAnnotation(method2, JSONField.class);
                    if (superMethodAnnotation == null) {
                        superMethodAnnotation = TypeUtils.getSuperMethodAnnotation(cls6, method2);
                    }
                    JSONField jSONField6 = superMethodAnnotation;
                    if (jSONField6 == null) {
                        i9 = i26;
                        i10 = length7;
                        methodArr5 = methods2;
                        str5 = str12;
                        str6 = str11;
                        fieldArr7 = declaredFields;
                        cls5 = builderClass;
                        jSONType2 = jSONType3;
                        propertyNamingStrategy6 = propertyNamingStrategy2;
                        i11 = 3;
                        methodArr6 = methodArr;
                        i12 = 0;
                        i13 = 0;
                        i14 = 0;
                    } else if (jSONField6.deserialize()) {
                        int iOrdinal4 = jSONField6.ordinal();
                        int iM717of4 = SerializerFeature.m717of(jSONField6.serialzeFeatures());
                        int iM716of4 = Feature.m716of(jSONField6.parseFeatures());
                        if (jSONField6.name().length() != 0) {
                            i9 = i26;
                            i10 = length7;
                            methodArr5 = methods2;
                            fieldArr7 = declaredFields;
                            cls5 = builderClass;
                            jSONType2 = jSONType3;
                            propertyNamingStrategy6 = propertyNamingStrategy2;
                            methodArr6 = methodArr;
                            add(arrayList, new FieldInfo(jSONField6.name(), method2, null, cls, type, iOrdinal4, iM717of4, iM716of4, jSONField6, null, null, mapBuildGenericInfo));
                            str8 = str12;
                            str9 = str11;
                        } else {
                            i9 = i26;
                            i10 = length7;
                            methodArr5 = methods2;
                            str5 = str12;
                            str6 = str11;
                            fieldArr7 = declaredFields;
                            cls5 = builderClass;
                            jSONType2 = jSONType3;
                            propertyNamingStrategy6 = propertyNamingStrategy2;
                            i11 = 3;
                            methodArr6 = methodArr;
                            i12 = iOrdinal4;
                            i13 = iM717of4;
                            i14 = iM716of4;
                        }
                    } else {
                        i9 = i26;
                        i10 = length7;
                        methodArr5 = methods2;
                        str9 = str11;
                        fieldArr7 = declaredFields;
                        cls5 = builderClass;
                        jSONType2 = jSONType3;
                        propertyNamingStrategy6 = propertyNamingStrategy2;
                        str8 = str12;
                        methodArr6 = methodArr;
                    }
                    String name2 = method2.getName();
                    String str13 = str6;
                    if (name2.startsWith(str13) && name2.length() > i11) {
                        sb = new StringBuilder(name2.substring(i11));
                    } else if (str5.length() == 0) {
                        sb = new StringBuilder(name2);
                    } else {
                        str7 = str5;
                        if (name2.startsWith(str7) && name2.length() > str7.length()) {
                            sb = new StringBuilder(name2.substring(str7.length()));
                            cCharAt = sb.charAt(0);
                            if (str7.length() != 0 || Character.isUpperCase(cCharAt)) {
                                sb.setCharAt(0, Character.toLowerCase(cCharAt));
                                str8 = str7;
                                str9 = str13;
                                add(arrayList, new FieldInfo(sb.toString(), method2, null, cls, type, i12, i13, i14, jSONField6, null, null, mapBuildGenericInfo));
                            }
                        }
                        str8 = str7;
                        str9 = str13;
                    }
                    str7 = str5;
                    cCharAt = sb.charAt(0);
                    if (str7.length() != 0) {
                    }
                    sb.setCharAt(0, Character.toLowerCase(cCharAt));
                    str8 = str7;
                    str9 = str13;
                    add(arrayList, new FieldInfo(sb.toString(), method2, null, cls, type, i12, i13, i14, jSONField6, null, null, mapBuildGenericInfo));
                }
                i26 = i9 + 1;
                cls6 = cls;
                methodArr = methodArr6;
                str12 = str8;
                jSONType3 = jSONType2;
                length7 = i10;
                methods2 = methodArr5;
                declaredFields = fieldArr7;
                builderClass = cls5;
                propertyNamingStrategy2 = propertyNamingStrategy6;
                str11 = str9;
            }
            str = str11;
            fieldArr = declaredFields;
            cls2 = builderClass;
            jSONType = jSONType3;
            propertyNamingStrategy3 = propertyNamingStrategy2;
            methodArr2 = methodArr;
            if (cls2 != null) {
                JSONPOJOBuilder jSONPOJOBuilder2 = (JSONPOJOBuilder) TypeUtils.getAnnotation(cls2, JSONPOJOBuilder.class);
                String strBuildMethod = jSONPOJOBuilder2 != null ? jSONPOJOBuilder2.buildMethod() : null;
                if (strBuildMethod == null || strBuildMethod.length() == 0) {
                    strBuildMethod = "build";
                }
                c = 0;
                try {
                    method = cls2.getMethod(strBuildMethod, new Class[0]);
                } catch (NoSuchMethodException | SecurityException unused2) {
                }
                if (method == null) {
                    try {
                        method = cls2.getMethod("create", new Class[0]);
                    } catch (NoSuchMethodException | SecurityException unused3) {
                    }
                }
                if (method == null) {
                    throw new JSONException("buildMethod not found.");
                }
                TypeUtils.setAccessible(method);
            }
            length = methodArr2.length;
            i = 0;
            while (true) {
                str2 = "get";
                i2 = 4;
                if (i < length) {
                    break;
                }
                Method method3 = methodArr2[i];
                int iOrdinal5 = 0;
                int iM717of5 = 0;
                int iM716of5 = 0;
                String name3 = method3.getName();
                if (Modifier.isStatic(method3.getModifiers())) {
                    i6 = i;
                    i7 = length;
                    cls4 = cls2;
                    methodArr4 = methodArr2;
                    fieldArr5 = fieldArr;
                    propertyNamingStrategy5 = propertyNamingStrategy3;
                    str4 = str;
                } else {
                    Class<?> returnType = method3.getReturnType();
                    if ((returnType.equals(Void.TYPE) || returnType.equals(method3.getDeclaringClass())) && method3.getDeclaringClass() != Object.class) {
                        Class<?>[] parameterTypes5 = method3.getParameterTypes();
                        if (parameterTypes5.length != 0 && parameterTypes5.length <= 2) {
                            JSONField superMethodAnnotation2 = (JSONField) TypeUtils.getAnnotation(method3, JSONField.class);
                            if (superMethodAnnotation2 != null && parameterTypes5.length == 2 && parameterTypes5[c] == String.class && parameterTypes5[1] == Object.class) {
                                i6 = i;
                                i7 = length;
                                add(arrayList, new FieldInfo("", method3, null, cls, type, 0, 0, 0, superMethodAnnotation2, null, null, mapBuildGenericInfo));
                            } else {
                                i6 = i;
                                i7 = length;
                                if (parameterTypes5.length == 1) {
                                    if (superMethodAnnotation2 == null) {
                                        superMethodAnnotation2 = TypeUtils.getSuperMethodAnnotation(cls, method3);
                                    }
                                    if (superMethodAnnotation2 != null || name3.length() >= 4) {
                                        if (superMethodAnnotation2 != null) {
                                            if (superMethodAnnotation2.deserialize()) {
                                                iOrdinal5 = superMethodAnnotation2.ordinal();
                                                iM717of5 = SerializerFeature.m717of(superMethodAnnotation2.serialzeFeatures());
                                                iM716of5 = Feature.m716of(superMethodAnnotation2.parseFeatures());
                                                if (superMethodAnnotation2.name().length() != 0) {
                                                    add(arrayList, new FieldInfo(superMethodAnnotation2.name(), method3, null, cls, type, iOrdinal5, iM717of5, iM716of5, superMethodAnnotation2, null, null, mapBuildGenericInfo));
                                                }
                                            }
                                        }
                                        String str14 = str;
                                        if ((superMethodAnnotation2 != null || name3.startsWith(str14)) && cls2 == null) {
                                            char cCharAt2 = name3.charAt(3);
                                            if (zIsKotlin) {
                                                arrayList2 = new ArrayList();
                                                for (int i27 = 0; i27 < methodArr2.length; i27++) {
                                                    if (methodArr2[i27].getName().startsWith("get")) {
                                                        arrayList2.add(methodArr2[i27].getName());
                                                    }
                                                }
                                            } else {
                                                arrayList2 = null;
                                            }
                                            if (Character.isUpperCase(cCharAt2) || cCharAt2 > 512) {
                                                cls3 = cls;
                                                fieldArr4 = fieldArr;
                                                if (zIsKotlin) {
                                                    propertyNameByMethodName2 = TypeUtils.getPropertyNameByMethodName(C0757jv.f1885f + name3.substring(1));
                                                } else if (TypeUtils.compatibleWithJavaBean) {
                                                    propertyNameByMethodName2 = TypeUtils.decapitalize(name3.substring(3));
                                                } else {
                                                    propertyNameByMethodName2 = TypeUtils.getPropertyNameByMethodName(name3);
                                                }
                                            } else {
                                                if (cCharAt2 != '_') {
                                                    cls3 = cls;
                                                    fieldArr6 = fieldArr;
                                                    if (cCharAt2 == 'f') {
                                                        propertyNameByMethodName2 = name3.substring(3);
                                                    } else if (name3.length() >= 5 && Character.isUpperCase(name3.charAt(4))) {
                                                        propertyNameByMethodName2 = TypeUtils.decapitalize(name3.substring(3));
                                                    } else {
                                                        propertyNameByMethodName2 = name3.substring(3);
                                                        field2 = TypeUtils.getField(cls3, propertyNameByMethodName2, fieldArr6);
                                                        if (field2 == null) {
                                                            fieldArr5 = fieldArr6;
                                                            str4 = str14;
                                                            cls4 = cls2;
                                                            methodArr4 = methodArr2;
                                                        }
                                                    }
                                                    fieldArr4 = fieldArr6;
                                                } else if (zIsKotlin) {
                                                    propertyNameByMethodName2 = arrayList2.contains(C0757jv.f1885f + name3.substring(1)) ? name3.substring(3) : "is" + name3.substring(3);
                                                    cls3 = cls;
                                                    fieldArr6 = fieldArr;
                                                    field2 = TypeUtils.getField(cls3, propertyNameByMethodName2, fieldArr6);
                                                } else {
                                                    cls3 = cls;
                                                    fieldArr6 = fieldArr;
                                                    String strSubstring = name3.substring(4);
                                                    Field field7 = TypeUtils.getField(cls3, strSubstring, fieldArr6);
                                                    if (field7 != null || (field7 = TypeUtils.getField(cls3, (propertyNameByMethodName2 = name3.substring(3)), fieldArr6)) == null) {
                                                        propertyNameByMethodName2 = strSubstring;
                                                    }
                                                    field2 = field7;
                                                }
                                                fieldArr4 = fieldArr6;
                                                if (field2 == null) {
                                                    field2 = TypeUtils.getField(cls3, propertyNameByMethodName2, fieldArr4);
                                                }
                                                if (field2 != null && parameterTypes5[0] == Boolean.TYPE) {
                                                    field2 = TypeUtils.getField(cls3, "is" + Character.toUpperCase(propertyNameByMethodName2.charAt(0)) + propertyNameByMethodName2.substring(1), fieldArr4);
                                                }
                                                if (field2 == null) {
                                                    JSONField jSONField7 = (JSONField) TypeUtils.getAnnotation(field2, JSONField.class);
                                                    if (jSONField7 == null) {
                                                        fieldArr5 = fieldArr4;
                                                        str4 = str14;
                                                        methodArr4 = methodArr2;
                                                        i8 = iM716of5;
                                                    } else if (jSONField7.deserialize()) {
                                                        iOrdinal5 = jSONField7.ordinal();
                                                        iM717of5 = SerializerFeature.m717of(jSONField7.serialzeFeatures());
                                                        int iM716of6 = Feature.m716of(jSONField7.parseFeatures());
                                                        if (jSONField7.name().length() != 0) {
                                                            fieldArr5 = fieldArr4;
                                                            methodArr4 = methodArr2;
                                                            str4 = str14;
                                                            add(arrayList, new FieldInfo(jSONField7.name(), method3, field2, cls, type, iOrdinal5, iM717of5, iM716of6, superMethodAnnotation2, jSONField7, null, mapBuildGenericInfo));
                                                            cls4 = cls2;
                                                            propertyNamingStrategy5 = propertyNamingStrategy3;
                                                        } else {
                                                            fieldArr5 = fieldArr4;
                                                            str4 = str14;
                                                            methodArr4 = methodArr2;
                                                            i8 = iM716of6;
                                                        }
                                                    } else {
                                                        fieldArr5 = fieldArr4;
                                                        str4 = str14;
                                                        cls4 = cls2;
                                                        methodArr4 = methodArr2;
                                                    }
                                                    jSONField2 = jSONField7;
                                                } else {
                                                    fieldArr5 = fieldArr4;
                                                    str4 = str14;
                                                    methodArr4 = methodArr2;
                                                    jSONField2 = null;
                                                    i8 = iM716of5;
                                                }
                                                propertyNamingStrategy4 = propertyNamingStrategy3;
                                                if (propertyNamingStrategy4 != null) {
                                                    propertyNameByMethodName2 = propertyNamingStrategy4.translate(propertyNameByMethodName2);
                                                }
                                                cls4 = cls2;
                                                propertyNamingStrategy5 = propertyNamingStrategy4;
                                                add(arrayList, new FieldInfo(propertyNameByMethodName2, method3, field2, cls, type, iOrdinal5, iM717of5, i8, superMethodAnnotation2, jSONField2, null, mapBuildGenericInfo));
                                            }
                                            field2 = null;
                                            if (field2 == null) {
                                            }
                                            if (field2 != null) {
                                            }
                                            if (field2 == null) {
                                            }
                                            propertyNamingStrategy4 = propertyNamingStrategy3;
                                            if (propertyNamingStrategy4 != null) {
                                            }
                                            cls4 = cls2;
                                            propertyNamingStrategy5 = propertyNamingStrategy4;
                                            add(arrayList, new FieldInfo(propertyNameByMethodName2, method3, field2, cls, type, iOrdinal5, iM717of5, i8, superMethodAnnotation2, jSONField2, null, mapBuildGenericInfo));
                                        } else {
                                            str4 = str14;
                                            cls4 = cls2;
                                            methodArr4 = methodArr2;
                                            fieldArr5 = fieldArr;
                                        }
                                        propertyNamingStrategy5 = propertyNamingStrategy3;
                                    }
                                }
                            }
                            cls4 = cls2;
                            methodArr4 = methodArr2;
                            fieldArr5 = fieldArr;
                            propertyNamingStrategy5 = propertyNamingStrategy3;
                            str4 = str;
                        }
                    }
                }
                i = i6 + 1;
                propertyNamingStrategy3 = propertyNamingStrategy5;
                length = i7;
                methodArr2 = methodArr4;
                str = str4;
                cls2 = cls4;
                fieldArr = fieldArr5;
                c = 0;
            }
            Class<?> cls9 = cls2;
            Field[] fieldArr8 = fieldArr;
            PropertyNamingStrategy propertyNamingStrategy8 = propertyNamingStrategy3;
            computeFields(cls, type, propertyNamingStrategy8, arrayList, cls.getFields());
            Method[] methods3 = cls.getMethods();
            length2 = methods3.length;
            i3 = 0;
            while (i3 < length2) {
                Method method4 = methods3[i3];
                String name4 = method4.getName();
                if (name4.length() >= i2 && !Modifier.isStatic(method4.getModifiers()) && cls9 == null && name4.startsWith(str2) && Character.isUpperCase(name4.charAt(3)) && method4.getParameterTypes().length == 0 && ((Collection.class.isAssignableFrom(method4.getReturnType()) || Map.class.isAssignableFrom(method4.getReturnType()) || AtomicBoolean.class == method4.getReturnType() || AtomicInteger.class == method4.getReturnType() || AtomicLong.class == method4.getReturnType()) && ((jSONField = (JSONField) TypeUtils.getAnnotation(method4, JSONField.class)) == null || !jSONField.deserialize()))) {
                    if (jSONField != null && jSONField.name().length() > 0) {
                        propertyNameByMethodName = jSONField.name();
                        field = null;
                        fieldArr2 = fieldArr8;
                    } else {
                        propertyNameByMethodName = TypeUtils.getPropertyNameByMethodName(name4);
                        fieldArr2 = fieldArr8;
                        Field field8 = TypeUtils.getField(cls, propertyNameByMethodName, fieldArr2);
                        if (field8 == null) {
                            field = null;
                        } else {
                            JSONField jSONField8 = (JSONField) TypeUtils.getAnnotation(field8, JSONField.class);
                            if (jSONField8 == null || jSONField8.deserialize()) {
                                if (Collection.class.isAssignableFrom(method4.getReturnType()) || Map.class.isAssignableFrom(method4.getReturnType())) {
                                    field = field8;
                                }
                            }
                            fieldArr3 = fieldArr2;
                            i4 = i3;
                            str3 = str2;
                            i5 = length2;
                            methodArr3 = methods3;
                        }
                        i3 = i4 + 1;
                        length2 = i5;
                        str2 = str3;
                        methods3 = methodArr3;
                        fieldArr8 = fieldArr3;
                        i2 = 4;
                    }
                    if (propertyNamingStrategy8 != null) {
                        propertyNameByMethodName = propertyNamingStrategy8.translate(propertyNameByMethodName);
                    }
                    String str15 = propertyNameByMethodName;
                    if (getField(arrayList, str15) == null) {
                        fieldArr3 = fieldArr2;
                        i4 = i3;
                        str3 = str2;
                        i5 = length2;
                        methodArr3 = methods3;
                        add(arrayList, new FieldInfo(str15, method4, field, cls, type, 0, 0, 0, jSONField, null, null, mapBuildGenericInfo));
                        i3 = i4 + 1;
                        length2 = i5;
                        str2 = str3;
                        methods3 = methodArr3;
                        fieldArr8 = fieldArr3;
                        i2 = 4;
                    }
                    fieldArr3 = fieldArr2;
                    i4 = i3;
                    str3 = str2;
                    i5 = length2;
                    methodArr3 = methods3;
                } else {
                    i4 = i3;
                    str3 = str2;
                    i5 = length2;
                    methodArr3 = methods3;
                    fieldArr3 = fieldArr8;
                }
                i3 = i4 + 1;
                length2 = i5;
                str2 = str3;
                methods3 = methodArr3;
                fieldArr8 = fieldArr3;
                i2 = 4;
            }
            Field[] fieldArr9 = fieldArr8;
            if (arrayList.size() == 0 && (TypeUtils.isXmlField(cls) || z)) {
                for (superclass = cls; superclass != null; superclass = superclass.getSuperclass()) {
                    computeFields(cls, type, propertyNamingStrategy8, arrayList, fieldArr9);
                }
            }
            return new JavaBeanInfo(cls, cls9, constructor, constructor2, factoryMethod, method, jSONType, arrayList);
        }
        str = "set";
        fieldArr = declaredFields;
        cls2 = builderClass;
        jSONType = jSONType3;
        propertyNamingStrategy3 = propertyNamingStrategy2;
        methodArr2 = methodArr;
        c = 0;
        length = methodArr2.length;
        i = 0;
        while (true) {
            str2 = "get";
            i2 = 4;
            if (i < length) {
            }
            i = i6 + 1;
            propertyNamingStrategy3 = propertyNamingStrategy5;
            length = i7;
            methodArr2 = methodArr4;
            str = str4;
            cls2 = cls4;
            fieldArr = fieldArr5;
            c = 0;
        }
        Class<?> cls92 = cls2;
        Field[] fieldArr82 = fieldArr;
        PropertyNamingStrategy propertyNamingStrategy82 = propertyNamingStrategy3;
        computeFields(cls, type, propertyNamingStrategy82, arrayList, cls.getFields());
        Method[] methods32 = cls.getMethods();
        length2 = methods32.length;
        i3 = 0;
        while (i3 < length2) {
        }
        Field[] fieldArr92 = fieldArr82;
        if (arrayList.size() == 0) {
            while (superclass != null) {
            }
        }
        return new JavaBeanInfo(cls, cls92, constructor, constructor2, factoryMethod, method, jSONType, arrayList);
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0050  */
    /* JADX WARN: Removed duplicated region for block: B:6:0x0018 A[EDGE_INSN: B:44:0x0018->B:6:0x0018 BREAK  A[LOOP:1: B:20:0x0054->B:45:?]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static void computeFields(Class<?> cls, Type type, PropertyNamingStrategy propertyNamingStrategy, List<FieldInfo> list, Field[] fieldArr) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        Map<TypeVariable, Type> mapBuildGenericInfo = buildGenericInfo(cls);
        int length = fieldArr.length;
        int i6 = 0;
        while (i6 < length) {
            Field field = fieldArr[i6];
            int modifiers = field.getModifiers();
            if ((modifiers & 8) == 0) {
                if ((modifiers & 16) != 0) {
                    Class<?> type2 = field.getType();
                    if (Map.class.isAssignableFrom(type2) || Collection.class.isAssignableFrom(type2) || AtomicLong.class.equals(type2) || AtomicInteger.class.equals(type2) || AtomicBoolean.class.equals(type2)) {
                        Iterator<FieldInfo> it = list.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (it.next().name.equals(field.getName())) {
                                    break;
                                }
                            } else {
                                String name = field.getName();
                                JSONField jSONField = (JSONField) TypeUtils.getAnnotation(field, JSONField.class);
                                if (jSONField == null) {
                                    i = 0;
                                    i2 = 0;
                                    i3 = 0;
                                } else if (jSONField.deserialize()) {
                                    int iOrdinal = jSONField.ordinal();
                                    int iM717of = SerializerFeature.m717of(jSONField.serialzeFeatures());
                                    int iM716of = Feature.m716of(jSONField.parseFeatures());
                                    if (jSONField.name().length() != 0) {
                                        name = jSONField.name();
                                    }
                                    i = iOrdinal;
                                    i2 = iM717of;
                                    i3 = iM716of;
                                }
                                if (propertyNamingStrategy != null) {
                                    name = propertyNamingStrategy.translate(name);
                                }
                                i4 = i6;
                                i5 = length;
                                add(list, new FieldInfo(name, null, field, cls, type, i, i2, i3, null, jSONField, null, mapBuildGenericInfo));
                            }
                        }
                        i4 = i6;
                        i5 = length;
                    } else {
                        i4 = i6;
                        i5 = length;
                    }
                }
            }
            i6 = i4 + 1;
            length = i5;
        }
    }

    static Constructor<?> getDefaultConstructor(Class<?> cls, Constructor<?>[] constructorArr) {
        Constructor<?> constructor = null;
        if (Modifier.isAbstract(cls.getModifiers())) {
            return null;
        }
        int length = constructorArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            Constructor<?> constructor2 = constructorArr[i];
            if (constructor2.getParameterTypes().length == 0) {
                constructor = constructor2;
                break;
            }
            i++;
        }
        if (constructor != null || !cls.isMemberClass() || Modifier.isStatic(cls.getModifiers())) {
            return constructor;
        }
        for (Constructor<?> constructor3 : constructorArr) {
            Class<?>[] parameterTypes = constructor3.getParameterTypes();
            if (parameterTypes.length == 1 && parameterTypes[0].equals(cls.getDeclaringClass())) {
                return constructor3;
            }
        }
        return constructor;
    }

    public static Constructor<?> getCreatorConstructor(Constructor[] constructorArr) {
        Constructor constructor = null;
        for (Constructor constructor2 : constructorArr) {
            if (((JSONCreator) constructor2.getAnnotation(JSONCreator.class)) != null) {
                if (constructor != null) {
                    throw new JSONException("multi-JSONCreator");
                }
                constructor = constructor2;
            }
        }
        if (constructor != null) {
            return constructor;
        }
        for (Constructor constructor3 : constructorArr) {
            Annotation[][] parameterAnnotations = TypeUtils.getParameterAnnotations(constructor3);
            if (parameterAnnotations.length != 0) {
                int length = parameterAnnotations.length;
                int i = 0;
                while (true) {
                    if (i < length) {
                        for (Annotation annotation : parameterAnnotations[i]) {
                            if (annotation instanceof JSONField) {
                                break;
                            }
                        }
                    } else {
                        if (constructor != null) {
                            throw new JSONException("multi-JSONCreator");
                        }
                        constructor = constructor3;
                    }
                    i++;
                }
            }
        }
        return constructor;
    }

    private static Method getFactoryMethod(Class<?> cls, Method[] methodArr, boolean z) {
        Method method = null;
        for (Method method2 : methodArr) {
            if (Modifier.isStatic(method2.getModifiers()) && cls.isAssignableFrom(method2.getReturnType()) && ((JSONCreator) TypeUtils.getAnnotation(method2, JSONCreator.class)) != null) {
                if (method != null) {
                    throw new JSONException("multi-JSONCreator");
                }
                method = method2;
            }
        }
        if (method != null || !z) {
            return method;
        }
        for (Method method3 : methodArr) {
            if (TypeUtils.isJacksonCreator(method3)) {
                return method3;
            }
        }
        return method;
    }

    public static Class<?> getBuilderClass(JSONType jSONType) {
        return getBuilderClass(null, jSONType);
    }

    public static Class<?> getBuilderClass(Class<?> cls, JSONType jSONType) {
        Class<?> clsBuilder;
        if (cls != null && cls.getName().equals("org.springframework.security.web.savedrequest.DefaultSavedRequest")) {
            return TypeUtils.loadClass("org.springframework.security.web.savedrequest.DefaultSavedRequest$Builder");
        }
        if (jSONType == null || (clsBuilder = jSONType.builder()) == Void.class) {
            return null;
        }
        return clsBuilder;
    }
}
