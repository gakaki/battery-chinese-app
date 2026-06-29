package com.alibaba.fastjson.serializer;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.PropertyNamingStrategy;
import com.alibaba.fastjson.annotation.JSONField;
import com.alibaba.fastjson.annotation.JSONType;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.TypeUtils;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.constant.AbsoluteConst;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Type;
import java.lang.reflect.WildcardType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class JavaBeanSerializer extends SerializeFilterable implements ObjectSerializer {
    protected final SerializeBeanInfo beanInfo;
    protected final FieldSerializer[] getters;
    private volatile transient long[] hashArray;
    private volatile transient short[] hashArrayMapping;
    protected final FieldSerializer[] sortedGetters;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public JavaBeanSerializer(Class<?> cls) {
        this(cls, (Map<String, String>) null);
    }

    public JavaBeanSerializer(Class<?> cls, String... strArr) {
        this(cls, createAliasMap(strArr));
    }

    static Map<String, String> createAliasMap(String... strArr) {
        HashMap map = new HashMap();
        for (String str : strArr) {
            map.put(str, str);
        }
        return map;
    }

    public JSONType getJSONType() {
        return this.beanInfo.jsonType;
    }

    public Class<?> getType() {
        return this.beanInfo.beanType;
    }

    public JavaBeanSerializer(Class<?> cls, Map<String, String> map) {
        this(TypeUtils.buildBeanInfo(cls, map, null));
    }

    public JavaBeanSerializer(SerializeBeanInfo serializeBeanInfo) {
        this.beanInfo = serializeBeanInfo;
        this.sortedGetters = new FieldSerializer[serializeBeanInfo.sortedFields.length];
        int i = 0;
        while (true) {
            FieldSerializer[] fieldSerializerArr = this.sortedGetters;
            if (i >= fieldSerializerArr.length) {
                break;
            }
            fieldSerializerArr[i] = new FieldSerializer(serializeBeanInfo.beanType, serializeBeanInfo.sortedFields[i]);
            i++;
        }
        if (serializeBeanInfo.fields != serializeBeanInfo.sortedFields) {
            this.getters = new FieldSerializer[serializeBeanInfo.fields.length];
            int i2 = 0;
            while (true) {
                if (i2 >= this.getters.length) {
                    break;
                }
                FieldSerializer fieldSerializer = getFieldSerializer(serializeBeanInfo.fields[i2].name);
                if (fieldSerializer != null) {
                    this.getters[i2] = fieldSerializer;
                    i2++;
                } else {
                    FieldSerializer[] fieldSerializerArr2 = this.sortedGetters;
                    System.arraycopy(fieldSerializerArr2, 0, this.getters, 0, fieldSerializerArr2.length);
                    break;
                }
            }
        } else {
            this.getters = this.sortedGetters;
        }
        if (serializeBeanInfo.jsonType != null) {
            for (Class<? extends SerializeFilter> cls : serializeBeanInfo.jsonType.serialzeFilters()) {
                try {
                    addFilter(cls.getConstructor(new Class[0]).newInstance(new Object[0]));
                } catch (Exception unused) {
                }
            }
        }
    }

    public void writeDirectNonContext(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws Throwable {
        write(jSONSerializer, obj, obj2, type, i);
    }

    public void writeAsArray(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws Throwable {
        write(jSONSerializer, obj, obj2, type, i);
    }

    public void writeAsArrayNonContext(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws Throwable {
        write(jSONSerializer, obj, obj2, type, i);
    }

    @Override // com.alibaba.fastjson.serializer.ObjectSerializer
    public void write(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws Throwable {
        write(jSONSerializer, obj, obj2, type, i, false);
    }

    public void writeNoneASM(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws Throwable {
        write(jSONSerializer, obj, obj2, type, i, false);
    }

    /* JADX WARN: Removed duplicated region for block: B:102:0x015d  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x0163  */
    /* JADX WARN: Removed duplicated region for block: B:254:0x0364  */
    /* JADX WARN: Removed duplicated region for block: B:255:0x0366 A[Catch: all -> 0x0499, Exception -> 0x049d, TryCatch #20 {Exception -> 0x049d, all -> 0x0499, blocks: (B:112:0x019c, B:115:0x01a4, B:117:0x01b0, B:119:0x01bf, B:121:0x01c9, B:124:0x01d3, B:126:0x01de, B:128:0x01e2, B:131:0x01e9, B:133:0x01ed, B:134:0x01f3, B:136:0x01f8, B:138:0x01ff, B:141:0x0209, B:143:0x0214, B:145:0x0218, B:148:0x021f, B:151:0x0226, B:153:0x022b, B:156:0x0233, B:158:0x023b, B:160:0x0246, B:162:0x024a, B:165:0x0251, B:167:0x0255, B:168:0x025a, B:170:0x025f, B:172:0x0266, B:173:0x026b, B:175:0x0273, B:177:0x027e, B:179:0x0282, B:182:0x0289, B:184:0x028d, B:185:0x0292, B:187:0x0297, B:189:0x029e, B:191:0x02a5, B:193:0x02a9, B:195:0x02b3, B:199:0x02be, B:201:0x02c2, B:203:0x02cb, B:205:0x02d6, B:207:0x02dc, B:209:0x02e0, B:212:0x02eb, B:214:0x02ef, B:216:0x02f3, B:219:0x02fe, B:221:0x0302, B:223:0x0306, B:226:0x0311, B:228:0x0315, B:230:0x0319, B:233:0x0327, B:235:0x032b, B:237:0x032f, B:240:0x033c, B:242:0x0340, B:244:0x0344, B:247:0x0352, B:249:0x0356, B:251:0x035a, B:255:0x0366, B:257:0x036a, B:259:0x036e, B:262:0x037b, B:264:0x0386, B:267:0x038d), top: B:453:0x019c }] */
    /* JADX WARN: Removed duplicated region for block: B:266:0x038b  */
    /* JADX WARN: Removed duplicated region for block: B:275:0x03a0  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x03ee  */
    /* JADX WARN: Removed duplicated region for block: B:332:0x046b A[Catch: Exception -> 0x039d, all -> 0x0507, TryCatch #2 {all -> 0x0507, blocks: (B:271:0x0397, B:330:0x0467, B:332:0x046b, B:334:0x046f, B:337:0x0478, B:339:0x0480, B:340:0x0488, B:342:0x048e, B:278:0x03ab, B:279:0x03ae, B:281:0x03b4, B:283:0x03c0, B:290:0x03d5, B:295:0x03df, B:299:0x03f1, B:302:0x03fb, B:305:0x0405, B:307:0x040d, B:308:0x041a, B:310:0x0423, B:312:0x042a, B:313:0x042e, B:315:0x0435, B:316:0x0439, B:317:0x043d, B:319:0x0442, B:320:0x0446, B:321:0x044a, B:323:0x044e, B:325:0x0452, B:328:0x0460, B:329:0x0464, B:296:0x03e9, B:350:0x04a5, B:375:0x04f8, B:377:0x0500, B:383:0x050d), top: B:433:0x0397 }] */
    /* JADX WARN: Removed duplicated region for block: B:336:0x0477  */
    /* JADX WARN: Removed duplicated region for block: B:337:0x0478 A[Catch: Exception -> 0x039d, all -> 0x0507, TryCatch #2 {all -> 0x0507, blocks: (B:271:0x0397, B:330:0x0467, B:332:0x046b, B:334:0x046f, B:337:0x0478, B:339:0x0480, B:340:0x0488, B:342:0x048e, B:278:0x03ab, B:279:0x03ae, B:281:0x03b4, B:283:0x03c0, B:290:0x03d5, B:295:0x03df, B:299:0x03f1, B:302:0x03fb, B:305:0x0405, B:307:0x040d, B:308:0x041a, B:310:0x0423, B:312:0x042a, B:313:0x042e, B:315:0x0435, B:316:0x0439, B:317:0x043d, B:319:0x0442, B:320:0x0446, B:321:0x044a, B:323:0x044e, B:325:0x0452, B:328:0x0460, B:329:0x0464, B:296:0x03e9, B:350:0x04a5, B:375:0x04f8, B:377:0x0500, B:383:0x050d), top: B:433:0x0397 }] */
    /* JADX WARN: Removed duplicated region for block: B:405:0x055c A[Catch: all -> 0x05dd, TRY_ENTER, TryCatch #17 {all -> 0x05dd, blocks: (B:402:0x053a, B:405:0x055c, B:413:0x05ac, B:415:0x05b2, B:416:0x05ca, B:418:0x05ce, B:422:0x05d7, B:423:0x05dc, B:407:0x0571, B:409:0x0575, B:411:0x057b, B:412:0x0596), top: B:449:0x053a }] */
    /* JADX WARN: Removed duplicated region for block: B:406:0x056f  */
    /* JADX WARN: Removed duplicated region for block: B:415:0x05b2 A[Catch: all -> 0x05dd, TryCatch #17 {all -> 0x05dd, blocks: (B:402:0x053a, B:405:0x055c, B:413:0x05ac, B:415:0x05b2, B:416:0x05ca, B:418:0x05ce, B:422:0x05d7, B:423:0x05dc, B:407:0x0571, B:409:0x0575, B:411:0x057b, B:412:0x0596), top: B:449:0x053a }] */
    /* JADX WARN: Removed duplicated region for block: B:418:0x05ce A[Catch: all -> 0x05dd, TryCatch #17 {all -> 0x05dd, blocks: (B:402:0x053a, B:405:0x055c, B:413:0x05ac, B:415:0x05b2, B:416:0x05ca, B:418:0x05ce, B:422:0x05d7, B:423:0x05dc, B:407:0x0571, B:409:0x0575, B:411:0x057b, B:412:0x0596), top: B:449:0x053a }] */
    /* JADX WARN: Removed duplicated region for block: B:420:0x05d4  */
    /* JADX WARN: Removed duplicated region for block: B:421:0x05d5  */
    /* JADX WARN: Removed duplicated region for block: B:449:0x053a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:52:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0110  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void write(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i, boolean z) throws Throwable {
        JSONSerializer jSONSerializer2;
        Exception exc;
        SerialContext serialContext;
        Object obj3;
        FieldSerializer fieldSerializer;
        Throwable th;
        Throwable th2;
        Exception exc2;
        int i2;
        char c;
        char c2;
        FieldSerializer fieldSerializer2;
        Exception exc3;
        SerialContext serialContext2;
        Exception exc4;
        FieldSerializer fieldSerializer3;
        Field field;
        FieldInfo fieldInfo;
        String str;
        FieldSerializer[] fieldSerializerArr;
        Class<?> cls;
        char c3;
        boolean z2;
        Object propertyValueDirect;
        char c4;
        Map map;
        Class<?> cls2;
        JSONSerializer jSONSerializer3 = jSONSerializer;
        Object obj4 = obj;
        Type type2 = type;
        SerializeWriter serializeWriter = jSONSerializer3.out;
        if (obj4 == null) {
            serializeWriter.writeNull();
            return;
        }
        if (writeReference(jSONSerializer3, obj4, i)) {
            return;
        }
        FieldSerializer[] fieldSerializerArr2 = serializeWriter.sortField ? this.sortedGetters : this.getters;
        SerialContext serialContext3 = jSONSerializer3.context;
        if (!this.beanInfo.beanType.isEnum()) {
            jSONSerializer.setContext(serialContext3, obj, obj2, this.beanInfo.features, i);
        }
        boolean zIsWriteAsArray = isWriteAsArray(jSONSerializer3, i);
        char c5 = zIsWriteAsArray ? Operators.ARRAY_START : Operators.BLOCK_START;
        char c6 = zIsWriteAsArray ? Operators.ARRAY_END : Operators.BLOCK_END;
        if (!z) {
            try {
                try {
                    serializeWriter.append(c5);
                } catch (Exception e) {
                    exc = e;
                    serialContext = serialContext3;
                    jSONSerializer2 = jSONSerializer3;
                    obj3 = obj4;
                    fieldSerializer = null;
                    exc2 = exc;
                    String str2 = "write javaBean error, fastjson version 1.2.83";
                    if (obj3 != null) {
                    }
                    if (obj2 == null) {
                    }
                    if (exc2.getMessage() != null) {
                    }
                    if (exc2 instanceof InvocationTargetException) {
                    }
                    throw new JSONException(str2, cause != null ? exc2 : cause);
                }
            } catch (Throwable th3) {
                th = th3;
                serialContext = serialContext3;
                jSONSerializer2 = jSONSerializer3;
            }
        }
        try {
            try {
                if (fieldSerializerArr2.length > 0 && serializeWriter.isEnabled(SerializerFeature.PrettyFormat)) {
                    jSONSerializer.incrementIndent();
                    jSONSerializer.println();
                }
                i2 = this.beanInfo.features & SerializerFeature.WriteClassName.mask;
                c = Operators.ARRAY_SEPRATOR;
            } catch (Exception e2) {
                serialContext = serialContext3;
                jSONSerializer2 = jSONSerializer3;
                obj3 = obj4;
                exc = e2;
                fieldSerializer = null;
                exc2 = exc;
                String str22 = "write javaBean error, fastjson version 1.2.83";
                if (obj3 != null) {
                    try {
                        str22 = "write javaBean error, fastjson version 1.2.83, class " + obj.getClass().getName();
                    } catch (Throwable th4) {
                        th2 = th4;
                    }
                }
                if (obj2 == null) {
                    str22 = str22 + ", fieldName : " + obj2;
                } else if (fieldSerializer != null && fieldSerializer.fieldInfo != null) {
                    FieldInfo fieldInfo2 = fieldSerializer.fieldInfo;
                    if (fieldInfo2.method != null) {
                        str22 = str22 + ", method : " + fieldInfo2.method.getName();
                    } else {
                        str22 = str22 + ", fieldName : " + fieldSerializer.fieldInfo.name;
                    }
                }
                if (exc2.getMessage() != null) {
                    str22 = str22 + ", " + exc2.getMessage();
                }
                Throwable cause = exc2 instanceof InvocationTargetException ? exc2.getCause() : null;
                throw new JSONException(str22, cause != null ? exc2 : cause);
            }
        } catch (Throwable th5) {
            th2 = th5;
            serialContext = serialContext3;
            jSONSerializer2 = jSONSerializer3;
        }
        if (i2 != 0 || (SerializerFeature.WriteClassName.mask & i) != 0 || jSONSerializer3.isWriteClassName(type2, obj4)) {
            Class<?> cls3 = obj.getClass();
            if (cls3 != ((cls3 == type2 || !(type2 instanceof WildcardType)) ? type2 : TypeUtils.getClass(type))) {
                writeClassName(jSONSerializer3, this.beanInfo.typeKey, obj4);
                c2 = Operators.ARRAY_SEPRATOR;
            } else {
                c2 = 0;
            }
            boolean zIsEnabled = serializeWriter.isEnabled(SerializerFeature.WriteClassName);
            boolean z3 = writeBefore(jSONSerializer3, obj4, c2) == ',';
            boolean zIsEnabled2 = serializeWriter.isEnabled(SerializerFeature.SkipTransientField);
            boolean zIsEnabled3 = serializeWriter.isEnabled(SerializerFeature.IgnoreNonFieldGetter);
            boolean z4 = z3;
            FieldSerializer fieldSerializer4 = null;
            int i3 = 0;
            while (i3 < fieldSerializerArr2.length) {
                try {
                    try {
                        try {
                            fieldSerializer3 = fieldSerializerArr2[i3];
                            field = fieldSerializer3.fieldInfo.field;
                            fieldInfo = fieldSerializer3.fieldInfo;
                            str = fieldInfo.name;
                            fieldSerializerArr = fieldSerializerArr2;
                            cls = fieldInfo.fieldClass;
                            fieldSerializer2 = fieldSerializer4;
                        } catch (Throwable th6) {
                            th = th6;
                            serialContext2 = serialContext3;
                            jSONSerializer2 = jSONSerializer3;
                        }
                    } catch (Exception e3) {
                        e = e3;
                        fieldSerializer2 = fieldSerializer4;
                    }
                } catch (Exception e4) {
                    e = e4;
                    fieldSerializer2 = fieldSerializer4;
                    serialContext = serialContext3;
                    jSONSerializer2 = jSONSerializer3;
                    obj3 = obj4;
                }
                try {
                    int i4 = i3;
                    boolean zIsEnabled4 = SerializerFeature.isEnabled(serializeWriter.features, fieldInfo.serialzeFeatures, SerializerFeature.UseSingleQuotes);
                    boolean z5 = serializeWriter.quoteFieldNames && !zIsEnabled4;
                    if (zIsEnabled2) {
                        try {
                            if (fieldInfo.fieldTransient) {
                                c3 = c6;
                                serialContext2 = serialContext3;
                                jSONSerializer2 = jSONSerializer3;
                                c = Operators.ARRAY_SEPRATOR;
                                fieldSerializer4 = fieldSerializer2;
                            } else if (!zIsEnabled3 || field != null) {
                                if (!applyName(jSONSerializer3, obj4, str) || !applyLabel(jSONSerializer3, fieldInfo.label)) {
                                    z2 = zIsWriteAsArray;
                                    c3 = c6;
                                    serialContext2 = serialContext3;
                                    jSONSerializer2 = jSONSerializer3;
                                    c = Operators.ARRAY_SEPRATOR;
                                    fieldSerializer4 = fieldSerializer2;
                                }
                                if (!str.equals(this.beanInfo.typeKey) || !jSONSerializer3.isWriteClassName(type2, obj4)) {
                                    if (!z2) {
                                        try {
                                            propertyValueDirect = fieldSerializer3.getPropertyValueDirect(obj4);
                                        } catch (InvocationTargetException e5) {
                                            try {
                                                if (!serializeWriter.isEnabled(SerializerFeature.IgnoreErrorGetter)) {
                                                    fieldSerializer = fieldSerializer3;
                                                    serialContext2 = serialContext3;
                                                    jSONSerializer2 = jSONSerializer3;
                                                    try {
                                                        throw e5;
                                                    } catch (Exception e6) {
                                                        e = e6;
                                                        obj3 = obj;
                                                        exc4 = e;
                                                        serialContext = serialContext2;
                                                        exc2 = exc4;
                                                        String str222 = "write javaBean error, fastjson version 1.2.83";
                                                        if (obj3 != null) {
                                                        }
                                                        if (obj2 == null) {
                                                        }
                                                        if (exc2.getMessage() != null) {
                                                        }
                                                        if (exc2 instanceof InvocationTargetException) {
                                                        }
                                                        throw new JSONException(str222, cause != null ? exc2 : cause);
                                                    }
                                                }
                                                fieldSerializer2 = fieldSerializer3;
                                                propertyValueDirect = null;
                                            } catch (Exception e7) {
                                                e = e7;
                                                fieldSerializer = fieldSerializer3;
                                                serialContext2 = serialContext3;
                                                jSONSerializer2 = jSONSerializer3;
                                            }
                                        }
                                        if (apply(jSONSerializer3, obj4, str, propertyValueDirect)) {
                                        }
                                    } else {
                                        propertyValueDirect = null;
                                        if (apply(jSONSerializer3, obj4, str, propertyValueDirect)) {
                                            c3 = c6;
                                            serialContext2 = serialContext3;
                                            jSONSerializer2 = jSONSerializer3;
                                        } else {
                                            if (cls == String.class && AbsoluteConst.XML_TRIM.equals(fieldInfo.format) && propertyValueDirect != null) {
                                                propertyValueDirect = ((String) propertyValueDirect).trim();
                                            }
                                            Object obj5 = propertyValueDirect;
                                            String strProcessKey = processKey(jSONSerializer3, obj4, str, obj5);
                                            c3 = c6;
                                            serialContext2 = serialContext3;
                                            try {
                                                Object objProcessValue = processValue(jSONSerializer, fieldSerializer3.fieldContext, obj, str, obj5, i);
                                                if (objProcessValue == null) {
                                                    int iM717of = fieldInfo.serialzeFeatures;
                                                    JSONField annotation = fieldInfo.getAnnotation();
                                                    if (this.beanInfo.jsonType != null) {
                                                        iM717of |= SerializerFeature.m717of(this.beanInfo.jsonType.serialzeFeatures());
                                                    }
                                                    if (annotation != null && !"".equals(annotation.defaultValue())) {
                                                        objProcessValue = annotation.defaultValue();
                                                    } else if (cls == Boolean.class) {
                                                        int i5 = SerializerFeature.WriteNullBooleanAsFalse.mask;
                                                        int i6 = SerializerFeature.WriteMapNullValue.mask | i5;
                                                        if (!zIsWriteAsArray && (iM717of & i6) == 0 && (i6 & serializeWriter.features) == 0) {
                                                            jSONSerializer2 = jSONSerializer;
                                                        } else if ((iM717of & i5) != 0) {
                                                            objProcessValue = false;
                                                        } else if ((i5 & serializeWriter.features) != 0 && (iM717of & SerializerFeature.WriteMapNullValue.mask) == 0) {
                                                            objProcessValue = false;
                                                        }
                                                    } else if (cls == String.class) {
                                                        int i7 = SerializerFeature.WriteNullStringAsEmpty.mask;
                                                        int i8 = SerializerFeature.WriteMapNullValue.mask | i7;
                                                        if (!zIsWriteAsArray && (iM717of & i8) == 0 && (i8 & serializeWriter.features) == 0) {
                                                            jSONSerializer2 = jSONSerializer;
                                                        } else if ((iM717of & i7) != 0 || ((i7 & serializeWriter.features) != 0 && (iM717of & SerializerFeature.WriteMapNullValue.mask) == 0)) {
                                                            objProcessValue = "";
                                                        }
                                                    } else if (Number.class.isAssignableFrom(cls)) {
                                                        int i9 = SerializerFeature.WriteNullNumberAsZero.mask;
                                                        int i10 = SerializerFeature.WriteMapNullValue.mask | i9;
                                                        if (!zIsWriteAsArray && (iM717of & i10) == 0 && (i10 & serializeWriter.features) == 0) {
                                                            jSONSerializer2 = jSONSerializer;
                                                        } else if ((iM717of & i9) != 0) {
                                                            objProcessValue = 0;
                                                        } else if ((i9 & serializeWriter.features) != 0 && (iM717of & SerializerFeature.WriteMapNullValue.mask) == 0) {
                                                            objProcessValue = 0;
                                                        }
                                                    } else if (Collection.class.isAssignableFrom(cls)) {
                                                        int i11 = SerializerFeature.WriteNullListAsEmpty.mask;
                                                        int i12 = SerializerFeature.WriteMapNullValue.mask | i11;
                                                        if (!zIsWriteAsArray && (iM717of & i12) == 0 && (i12 & serializeWriter.features) == 0) {
                                                            jSONSerializer2 = jSONSerializer;
                                                        } else if ((iM717of & i11) != 0) {
                                                            objProcessValue = Collections.emptyList();
                                                        } else if ((i11 & serializeWriter.features) != 0 && (iM717of & SerializerFeature.WriteMapNullValue.mask) == 0) {
                                                            objProcessValue = Collections.emptyList();
                                                        }
                                                    } else {
                                                        if (zIsWriteAsArray || fieldSerializer3.writeNull || serializeWriter.isEnabled(SerializerFeature.WriteMapNullValue.mask) || (iM717of & SerializerFeature.WriteMapNullValue.mask) != 0) {
                                                        }
                                                        jSONSerializer2 = jSONSerializer;
                                                    }
                                                    if (objProcessValue != null || ((!serializeWriter.notWriteDefaultValue && (fieldInfo.serialzeFeatures & SerializerFeature.NotWriteDefaultValue.mask) == 0 && (this.beanInfo.features & SerializerFeature.NotWriteDefaultValue.mask) == 0) || (((cls2 = fieldInfo.fieldClass) != Byte.TYPE || !(objProcessValue instanceof Byte) || ((Byte) objProcessValue).byteValue() != 0) && ((cls2 != Short.TYPE || !(objProcessValue instanceof Short) || ((Short) objProcessValue).shortValue() != 0) && ((cls2 != Integer.TYPE || !(objProcessValue instanceof Integer) || ((Integer) objProcessValue).intValue() != 0) && ((cls2 != Long.TYPE || !(objProcessValue instanceof Long) || ((Long) objProcessValue).longValue() != 0) && ((cls2 != Float.TYPE || !(objProcessValue instanceof Float) || ((Float) objProcessValue).floatValue() != 0.0f) && ((cls2 != Double.TYPE || !(objProcessValue instanceof Double) || ((Double) objProcessValue).doubleValue() != 0.0d) && (cls2 != Boolean.TYPE || !(objProcessValue instanceof Boolean) || ((Boolean) objProcessValue).booleanValue()))))))))) {
                                                        if (z4) {
                                                            if (!fieldInfo.unwrapped || !(objProcessValue instanceof Map) || ((Map) objProcessValue).size() != 0) {
                                                                serializeWriter.write(44);
                                                                if (serializeWriter.isEnabled(SerializerFeature.PrettyFormat)) {
                                                                    jSONSerializer.println();
                                                                }
                                                            }
                                                        }
                                                        if (strProcessKey == str) {
                                                            if (!zIsWriteAsArray) {
                                                                serializeWriter.writeFieldName(strProcessKey, true);
                                                            }
                                                            jSONSerializer2 = jSONSerializer;
                                                            c = Operators.ARRAY_SEPRATOR;
                                                            try {
                                                                try {
                                                                    jSONSerializer2.write(objProcessValue);
                                                                } catch (Throwable th7) {
                                                                    th = th7;
                                                                    th = th;
                                                                    serialContext = serialContext2;
                                                                    jSONSerializer2.context = serialContext;
                                                                    throw th;
                                                                }
                                                            } catch (Exception e8) {
                                                                e = e8;
                                                                obj3 = obj;
                                                                exc4 = e;
                                                                fieldSerializer = fieldSerializer2;
                                                                serialContext = serialContext2;
                                                                exc2 = exc4;
                                                                String str2222 = "write javaBean error, fastjson version 1.2.83";
                                                                if (obj3 != null) {
                                                                }
                                                                if (obj2 == null) {
                                                                }
                                                                if (exc2.getMessage() != null) {
                                                                }
                                                                if (exc2 instanceof InvocationTargetException) {
                                                                }
                                                                throw new JSONException(str2222, cause != null ? exc2 : cause);
                                                            }
                                                        } else {
                                                            jSONSerializer2 = jSONSerializer;
                                                            c = Operators.ARRAY_SEPRATOR;
                                                            if (obj5 != objProcessValue) {
                                                                if (!zIsWriteAsArray) {
                                                                    fieldSerializer3.writePrefix(jSONSerializer2);
                                                                }
                                                                jSONSerializer2.write(objProcessValue);
                                                            } else if (!zIsWriteAsArray) {
                                                                boolean zIsAssignableFrom = Map.class.isAssignableFrom(cls);
                                                                boolean z6 = !(cls.isPrimitive() || cls.getName().startsWith("java.")) || cls == Object.class;
                                                                if (!zIsEnabled && fieldInfo.unwrapped && (zIsAssignableFrom || z6)) {
                                                                    c4 = 0;
                                                                } else if (z5) {
                                                                    c4 = 0;
                                                                    serializeWriter.write(fieldInfo.name_chars, 0, fieldInfo.name_chars.length);
                                                                } else {
                                                                    c4 = 0;
                                                                    fieldSerializer3.writePrefix(jSONSerializer2);
                                                                }
                                                                if (!zIsWriteAsArray) {
                                                                    JSONField annotation2 = fieldInfo.getAnnotation();
                                                                    if (cls == String.class && (annotation2 == null || annotation2.serializeUsing() == Void.class)) {
                                                                        if (objProcessValue == null) {
                                                                            int iM717of2 = fieldSerializer3.features;
                                                                            if (this.beanInfo.jsonType != null) {
                                                                                iM717of2 |= SerializerFeature.m717of(this.beanInfo.jsonType.serialzeFeatures());
                                                                            }
                                                                            if (((serializeWriter.features & SerializerFeature.WriteNullStringAsEmpty.mask) != 0 && (SerializerFeature.WriteMapNullValue.mask & iM717of2) == 0) || (iM717of2 & SerializerFeature.WriteNullStringAsEmpty.mask) != 0) {
                                                                                serializeWriter.writeString("");
                                                                            } else {
                                                                                serializeWriter.writeNull();
                                                                            }
                                                                        } else {
                                                                            String str3 = (String) objProcessValue;
                                                                            if (zIsEnabled4) {
                                                                                serializeWriter.writeStringWithSingleQuote(str3);
                                                                            } else {
                                                                                serializeWriter.writeStringWithDoubleQuote(str3, c4);
                                                                            }
                                                                        }
                                                                    } else if (fieldInfo.unwrapped && (objProcessValue instanceof Map) && ((Map) objProcessValue).size() == 0) {
                                                                        fieldSerializer4 = fieldSerializer2;
                                                                        z4 = false;
                                                                    } else {
                                                                        fieldSerializer3.writeValue(jSONSerializer2, objProcessValue);
                                                                    }
                                                                } else {
                                                                    fieldSerializer3.writeValue(jSONSerializer2, objProcessValue);
                                                                }
                                                                if (fieldInfo.unwrapped && (objProcessValue instanceof Map)) {
                                                                    map = (Map) objProcessValue;
                                                                    if (map.size() != 0) {
                                                                        if (!jSONSerializer2.isEnabled(SerializerFeature.WriteMapNullValue)) {
                                                                            Iterator it = map.values().iterator();
                                                                            while (it.hasNext()) {
                                                                                if (it.next() != null) {
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    fieldSerializer4 = fieldSerializer2;
                                                                }
                                                                fieldSerializer4 = fieldSerializer2;
                                                                z4 = true;
                                                                break;
                                                            }
                                                        }
                                                        if (fieldInfo.unwrapped) {
                                                            map = (Map) objProcessValue;
                                                            if (map.size() != 0) {
                                                            }
                                                            fieldSerializer4 = fieldSerializer2;
                                                        }
                                                        fieldSerializer4 = fieldSerializer2;
                                                        z4 = true;
                                                        break;
                                                        break;
                                                    }
                                                    jSONSerializer2 = jSONSerializer;
                                                } else if (objProcessValue != null) {
                                                    if (z4) {
                                                    }
                                                    if (strProcessKey == str) {
                                                    }
                                                    if (fieldInfo.unwrapped) {
                                                    }
                                                    fieldSerializer4 = fieldSerializer2;
                                                    z4 = true;
                                                    break;
                                                    break;
                                                }
                                            } catch (Exception e9) {
                                                e = e9;
                                                jSONSerializer2 = jSONSerializer;
                                            } catch (Throwable th8) {
                                                th = th8;
                                                jSONSerializer2 = jSONSerializer;
                                            }
                                        }
                                    }
                                }
                                c = Operators.ARRAY_SEPRATOR;
                                fieldSerializer4 = fieldSerializer2;
                            }
                            i3 = i4 + 1;
                            obj4 = obj;
                            type2 = type;
                            jSONSerializer3 = jSONSerializer2;
                            fieldSerializerArr2 = fieldSerializerArr;
                            c6 = c3;
                            serialContext3 = serialContext2;
                        } catch (Exception e10) {
                            exc3 = e10;
                            serialContext = serialContext3;
                            jSONSerializer2 = jSONSerializer3;
                            obj3 = obj4;
                            fieldSerializer = fieldSerializer2;
                            exc2 = exc3;
                            String str22222 = "write javaBean error, fastjson version 1.2.83";
                            if (obj3 != null) {
                            }
                            if (obj2 == null) {
                            }
                            if (exc2.getMessage() != null) {
                            }
                            if (exc2 instanceof InvocationTargetException) {
                            }
                            throw new JSONException(str22222, cause != null ? exc2 : cause);
                        }
                    }
                } catch (Exception e11) {
                    e = e11;
                    serialContext2 = serialContext3;
                    jSONSerializer2 = jSONSerializer3;
                    obj3 = obj;
                    exc4 = e;
                    fieldSerializer = fieldSerializer2;
                    serialContext = serialContext2;
                    exc2 = exc4;
                    String str222222 = "write javaBean error, fastjson version 1.2.83";
                    if (obj3 != null) {
                    }
                    if (obj2 == null) {
                    }
                    if (exc2.getMessage() != null) {
                    }
                    if (exc2 instanceof InvocationTargetException) {
                    }
                    throw new JSONException(str222222, cause != null ? exc2 : cause);
                }
                th = th2;
            }
            fieldSerializer2 = fieldSerializer4;
            char c7 = c6;
            serialContext2 = serialContext3;
            jSONSerializer2 = jSONSerializer3;
            FieldSerializer[] fieldSerializerArr3 = fieldSerializerArr2;
            obj3 = obj;
            if (!z4) {
                c = 0;
            }
            try {
                writeAfter(jSONSerializer2, obj3, c);
                if (fieldSerializerArr3.length > 0) {
                    try {
                        if (serializeWriter.isEnabled(SerializerFeature.PrettyFormat)) {
                            jSONSerializer.decrementIdent();
                            jSONSerializer.println();
                        }
                    } catch (Exception e12) {
                        e = e12;
                        exc4 = e;
                        fieldSerializer = fieldSerializer2;
                        serialContext = serialContext2;
                        exc2 = exc4;
                        String str2222222 = "write javaBean error, fastjson version 1.2.83";
                        if (obj3 != null) {
                        }
                        if (obj2 == null) {
                        }
                        if (exc2.getMessage() != null) {
                        }
                        if (exc2 instanceof InvocationTargetException) {
                        }
                        throw new JSONException(str2222222, cause != null ? exc2 : cause);
                    }
                }
                if (!z) {
                    serializeWriter.append(c7);
                }
                jSONSerializer2.context = serialContext2;
                return;
            } catch (Exception e13) {
                e = e13;
                serialContext = serialContext2;
                exc3 = e;
                fieldSerializer = fieldSerializer2;
                exc2 = exc3;
                String str22222222 = "write javaBean error, fastjson version 1.2.83";
                if (obj3 != null) {
                }
                if (obj2 == null) {
                }
                if (exc2.getMessage() != null) {
                }
                if (exc2 instanceof InvocationTargetException) {
                }
                throw new JSONException(str22222222, cause != null ? exc2 : cause);
            } catch (Throwable th9) {
                th2 = th9;
                serialContext = serialContext2;
            }
        }
        jSONSerializer2.context = serialContext;
        throw th;
    }

    protected void writeClassName(JSONSerializer jSONSerializer, String str, Object obj) {
        if (str == null) {
            str = jSONSerializer.config.typeKey;
        }
        jSONSerializer.out.writeFieldName(str, false);
        String name = this.beanInfo.typeName;
        if (name == null) {
            Class<?> superclass = obj.getClass();
            if (TypeUtils.isProxy(superclass)) {
                superclass = superclass.getSuperclass();
            }
            name = superclass.getName();
        }
        jSONSerializer.write(name);
    }

    public boolean writeReference(JSONSerializer jSONSerializer, Object obj, int i) {
        SerialContext serialContext = jSONSerializer.context;
        int i2 = SerializerFeature.DisableCircularReferenceDetect.mask;
        if (serialContext == null || (serialContext.features & i2) != 0 || (i & i2) != 0 || jSONSerializer.references == null || !jSONSerializer.references.containsKey(obj)) {
            return false;
        }
        jSONSerializer.writeReference(obj);
        return true;
    }

    protected boolean isWriteAsArray(JSONSerializer jSONSerializer) {
        return isWriteAsArray(jSONSerializer, 0);
    }

    protected boolean isWriteAsArray(JSONSerializer jSONSerializer, int i) {
        int i2 = SerializerFeature.BeanToArray.mask;
        return ((this.beanInfo.features & i2) == 0 && !jSONSerializer.out.beanToArray && (i & i2) == 0) ? false : true;
    }

    public Object getFieldValue(Object obj, String str) {
        FieldSerializer fieldSerializer = getFieldSerializer(str);
        if (fieldSerializer == null) {
            throw new JSONException("field not found. " + str);
        }
        try {
            return fieldSerializer.getPropertyValue(obj);
        } catch (IllegalAccessException e) {
            throw new JSONException("getFieldValue error." + str, e);
        } catch (InvocationTargetException e2) {
            throw new JSONException("getFieldValue error." + str, e2);
        }
    }

    public Object getFieldValue(Object obj, String str, long j, boolean z) {
        FieldSerializer fieldSerializer = getFieldSerializer(j);
        if (fieldSerializer == null) {
            if (!z) {
                return null;
            }
            throw new JSONException("field not found. " + str);
        }
        try {
            return fieldSerializer.getPropertyValue(obj);
        } catch (IllegalAccessException e) {
            throw new JSONException("getFieldValue error." + str, e);
        } catch (InvocationTargetException e2) {
            throw new JSONException("getFieldValue error." + str, e2);
        }
    }

    public FieldSerializer getFieldSerializer(String str) {
        if (str == null) {
            return null;
        }
        int length = this.sortedGetters.length - 1;
        int i = 0;
        while (i <= length) {
            int i2 = (i + length) >>> 1;
            int iCompareTo = this.sortedGetters[i2].fieldInfo.name.compareTo(str);
            if (iCompareTo < 0) {
                i = i2 + 1;
            } else {
                if (iCompareTo <= 0) {
                    return this.sortedGetters[i2];
                }
                length = i2 - 1;
            }
        }
        return null;
    }

    public FieldSerializer getFieldSerializer(long j) {
        PropertyNamingStrategy[] propertyNamingStrategyArrValues;
        int iBinarySearch;
        if (this.hashArray == null) {
            propertyNamingStrategyArrValues = PropertyNamingStrategy.values();
            long[] jArr = new long[this.sortedGetters.length * propertyNamingStrategyArrValues.length];
            int i = 0;
            int i2 = 0;
            while (true) {
                FieldSerializer[] fieldSerializerArr = this.sortedGetters;
                if (i >= fieldSerializerArr.length) {
                    break;
                }
                String str = fieldSerializerArr[i].fieldInfo.name;
                jArr[i2] = TypeUtils.fnv1a_64(str);
                i2++;
                for (PropertyNamingStrategy propertyNamingStrategy : propertyNamingStrategyArrValues) {
                    String strTranslate = propertyNamingStrategy.translate(str);
                    if (!str.equals(strTranslate)) {
                        jArr[i2] = TypeUtils.fnv1a_64(strTranslate);
                        i2++;
                    }
                }
                i++;
            }
            Arrays.sort(jArr, 0, i2);
            this.hashArray = new long[i2];
            System.arraycopy(jArr, 0, this.hashArray, 0, i2);
        } else {
            propertyNamingStrategyArrValues = null;
        }
        int iBinarySearch2 = Arrays.binarySearch(this.hashArray, j);
        if (iBinarySearch2 < 0) {
            return null;
        }
        if (this.hashArrayMapping == null) {
            if (propertyNamingStrategyArrValues == null) {
                propertyNamingStrategyArrValues = PropertyNamingStrategy.values();
            }
            short[] sArr = new short[this.hashArray.length];
            Arrays.fill(sArr, (short) -1);
            int i3 = 0;
            while (true) {
                FieldSerializer[] fieldSerializerArr2 = this.sortedGetters;
                if (i3 >= fieldSerializerArr2.length) {
                    break;
                }
                String str2 = fieldSerializerArr2[i3].fieldInfo.name;
                int iBinarySearch3 = Arrays.binarySearch(this.hashArray, TypeUtils.fnv1a_64(str2));
                if (iBinarySearch3 >= 0) {
                    sArr[iBinarySearch3] = (short) i3;
                }
                for (PropertyNamingStrategy propertyNamingStrategy2 : propertyNamingStrategyArrValues) {
                    String strTranslate2 = propertyNamingStrategy2.translate(str2);
                    if (!str2.equals(strTranslate2) && (iBinarySearch = Arrays.binarySearch(this.hashArray, TypeUtils.fnv1a_64(strTranslate2))) >= 0) {
                        sArr[iBinarySearch] = (short) i3;
                    }
                }
                i3++;
            }
            this.hashArrayMapping = sArr;
        }
        short s = this.hashArrayMapping[iBinarySearch2];
        if (s != -1) {
            return this.sortedGetters[s];
        }
        return null;
    }

    public List<Object> getFieldValues(Object obj) throws Exception {
        ArrayList arrayList = new ArrayList(this.sortedGetters.length);
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            arrayList.add(fieldSerializer.getPropertyValue(obj));
        }
        return arrayList;
    }

    public List<Object> getObjectFieldValues(Object obj) throws Exception {
        ArrayList arrayList = new ArrayList(this.sortedGetters.length);
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            Class<?> cls = fieldSerializer.fieldInfo.fieldClass;
            if (!cls.isPrimitive() && !cls.getName().startsWith("java.lang.")) {
                arrayList.add(fieldSerializer.getPropertyValue(obj));
            }
        }
        return arrayList;
    }

    public int getSize(Object obj) throws Exception {
        int i = 0;
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            if (fieldSerializer.getPropertyValueDirect(obj) != null) {
                i++;
            }
        }
        return i;
    }

    public Set<String> getFieldNames(Object obj) throws Exception {
        HashSet hashSet = new HashSet();
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            if (fieldSerializer.getPropertyValueDirect(obj) != null) {
                hashSet.add(fieldSerializer.fieldInfo.name);
            }
        }
        return hashSet;
    }

    public Map<String, Object> getFieldValuesMap(Object obj) throws Exception {
        LinkedHashMap linkedHashMap = new LinkedHashMap(this.sortedGetters.length);
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            boolean zIsEnabled = SerializerFeature.isEnabled(fieldSerializer.features, SerializerFeature.SkipTransientField);
            FieldInfo fieldInfo = fieldSerializer.fieldInfo;
            if (!zIsEnabled || fieldInfo == null || !fieldInfo.fieldTransient) {
                if (fieldSerializer.fieldInfo.unwrapped) {
                    Object json = JSON.toJSON(fieldSerializer.getPropertyValue(obj));
                    if (json instanceof Map) {
                        linkedHashMap.putAll((Map) json);
                    } else {
                        linkedHashMap.put(fieldSerializer.fieldInfo.name, fieldSerializer.getPropertyValue(obj));
                    }
                } else {
                    linkedHashMap.put(fieldSerializer.fieldInfo.name, fieldSerializer.getPropertyValue(obj));
                }
            }
        }
        return linkedHashMap;
    }

    protected BeanContext getBeanContext(int i) {
        return this.sortedGetters[i].fieldContext;
    }

    protected Type getFieldType(int i) {
        return this.sortedGetters[i].fieldInfo.fieldType;
    }

    protected char writeBefore(JSONSerializer jSONSerializer, Object obj, char c) {
        if (jSONSerializer.beforeFilters != null) {
            Iterator<BeforeFilter> it = jSONSerializer.beforeFilters.iterator();
            while (it.hasNext()) {
                c = it.next().writeBefore(jSONSerializer, obj, c);
            }
        }
        if (this.beforeFilters != null) {
            Iterator<BeforeFilter> it2 = this.beforeFilters.iterator();
            while (it2.hasNext()) {
                c = it2.next().writeBefore(jSONSerializer, obj, c);
            }
        }
        return c;
    }

    protected char writeAfter(JSONSerializer jSONSerializer, Object obj, char c) {
        if (jSONSerializer.afterFilters != null) {
            Iterator<AfterFilter> it = jSONSerializer.afterFilters.iterator();
            while (it.hasNext()) {
                c = it.next().writeAfter(jSONSerializer, obj, c);
            }
        }
        if (this.afterFilters != null) {
            Iterator<AfterFilter> it2 = this.afterFilters.iterator();
            while (it2.hasNext()) {
                c = it2.next().writeAfter(jSONSerializer, obj, c);
            }
        }
        return c;
    }

    protected boolean applyLabel(JSONSerializer jSONSerializer, String str) {
        if (jSONSerializer.labelFilters != null) {
            Iterator<LabelFilter> it = jSONSerializer.labelFilters.iterator();
            while (it.hasNext()) {
                if (!it.next().apply(str)) {
                    return false;
                }
            }
        }
        if (this.labelFilters == null) {
            return true;
        }
        Iterator<LabelFilter> it2 = this.labelFilters.iterator();
        while (it2.hasNext()) {
            if (!it2.next().apply(str)) {
                return false;
            }
        }
        return true;
    }
}
