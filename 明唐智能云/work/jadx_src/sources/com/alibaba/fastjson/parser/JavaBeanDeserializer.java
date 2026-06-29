package com.alibaba.fastjson.parser;

import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.parser.deserializer.ExtraProcessable;
import com.alibaba.fastjson.parser.deserializer.ExtraProcessor;
import com.alibaba.fastjson.parser.deserializer.ExtraTypeProvider;
import com.alibaba.fastjson.parser.deserializer.FieldDeserializer;
import com.alibaba.fastjson.parser.deserializer.ObjectDeserializer;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.TypeUtils;
import com.umeng.analytics.pro.ak;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.lang.reflect.Type;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.text.Typography;

/* JADX INFO: loaded from: classes.dex */
public class JavaBeanDeserializer implements ObjectDeserializer {
    public final JavaBeanInfo beanInfo;
    private final Class<?> clazz;
    private final FieldDeserializer[] fieldDeserializers;
    private final FieldDeserializer[] sortedFieldDeserializers;

    public JavaBeanDeserializer(ParserConfig parserConfig, Class<?> cls, Type type) {
        this(parserConfig, cls, type, JavaBeanInfo.build(cls, cls.getModifiers(), type, false, true, true, true, parserConfig.propertyNamingStrategy));
    }

    public JavaBeanDeserializer(ParserConfig parserConfig, Class<?> cls, Type type, JavaBeanInfo javaBeanInfo) {
        this.clazz = cls;
        this.beanInfo = javaBeanInfo;
        this.sortedFieldDeserializers = new FieldDeserializer[javaBeanInfo.sortedFields.length];
        int length = javaBeanInfo.sortedFields.length;
        for (int i = 0; i < length; i++) {
            this.sortedFieldDeserializers[i] = parserConfig.createFieldDeserializer(parserConfig, cls, javaBeanInfo.sortedFields[i]);
        }
        this.fieldDeserializers = new FieldDeserializer[javaBeanInfo.fields.length];
        int length2 = javaBeanInfo.fields.length;
        for (int i2 = 0; i2 < length2; i2++) {
            this.fieldDeserializers[i2] = getFieldDeserializer(javaBeanInfo.fields[i2].name);
        }
    }

    protected Object createInstance(DefaultJSONParser defaultJSONParser, Type type) {
        if ((type instanceof Class) && this.clazz.isInterface()) {
            return Proxy.newProxyInstance(Thread.currentThread().getContextClassLoader(), new Class[]{(Class) type}, new JSONObject((defaultJSONParser.lexer.features & Feature.OrderedField.mask) != 0));
        }
        if (this.beanInfo.defaultConstructor == null) {
            return null;
        }
        try {
            Constructor<?> constructor = this.beanInfo.defaultConstructor;
            Object objNewInstance = this.beanInfo.defaultConstructorParameterSize == 0 ? constructor.newInstance(new Object[0]) : constructor.newInstance(defaultJSONParser.contex.object);
            if (defaultJSONParser != null && (defaultJSONParser.lexer.features & Feature.InitStringFieldAsEmpty.mask) != 0) {
                for (FieldInfo fieldInfo : this.beanInfo.fields) {
                    if (fieldInfo.fieldClass == String.class) {
                        fieldInfo.set(objNewInstance, "");
                    }
                }
            }
            return objNewInstance;
        } catch (Exception e) {
            throw new JSONException("create instance error, class " + this.clazz.getName(), e);
        }
    }

    @Override // com.alibaba.fastjson.parser.deserializer.ObjectDeserializer
    public <T> T deserialze(DefaultJSONParser defaultJSONParser, Type type, Object obj) {
        return (T) deserialze(defaultJSONParser, type, obj, null);
    }

    private <T> T deserialzeArrayMapping(DefaultJSONParser defaultJSONParser, Type type, Object obj, Object obj2) {
        Enum enumValueOf;
        String strScanStringValue;
        JSONLexer jSONLexer = defaultJSONParser.lexer;
        T t = (T) createInstance(defaultJSONParser, type);
        int length = this.sortedFieldDeserializers.length;
        int i = 0;
        while (i < length) {
            char c = i == length + (-1) ? ']' : ',';
            FieldDeserializer fieldDeserializer = this.sortedFieldDeserializers[i];
            FieldInfo fieldInfo = fieldDeserializer.fieldInfo;
            Class<?> cls = fieldInfo.fieldClass;
            try {
                if (cls == Integer.TYPE) {
                    int iScanLongValue = (int) jSONLexer.scanLongValue();
                    if (fieldInfo.fieldAccess) {
                        fieldInfo.field.setInt(t, iScanLongValue);
                    } else {
                        fieldDeserializer.setValue(t, new Integer(iScanLongValue));
                    }
                    if (jSONLexer.ch == ',') {
                        int i2 = jSONLexer.bp + 1;
                        jSONLexer.bp = i2;
                        jSONLexer.ch = i2 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i2);
                        jSONLexer.token = 16;
                    } else if (jSONLexer.ch == ']') {
                        int i3 = jSONLexer.bp + 1;
                        jSONLexer.bp = i3;
                        jSONLexer.ch = i3 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i3);
                        jSONLexer.token = 15;
                    } else {
                        jSONLexer.nextToken();
                    }
                } else if (cls == String.class) {
                    if (jSONLexer.ch == '\"') {
                        strScanStringValue = jSONLexer.scanStringValue(Typography.quote);
                    } else if (jSONLexer.ch == 'n' && jSONLexer.text.startsWith("null", jSONLexer.bp)) {
                        jSONLexer.bp += 4;
                        jSONLexer.ch = jSONLexer.bp >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(jSONLexer.bp);
                        strScanStringValue = null;
                    } else {
                        throw new JSONException("not match string. feild : " + obj);
                    }
                    if (fieldInfo.fieldAccess) {
                        fieldInfo.field.set(t, strScanStringValue);
                    } else {
                        fieldDeserializer.setValue(t, strScanStringValue);
                    }
                    if (jSONLexer.ch == ',') {
                        int i4 = jSONLexer.bp + 1;
                        jSONLexer.bp = i4;
                        jSONLexer.ch = i4 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i4);
                        jSONLexer.token = 16;
                    } else if (jSONLexer.ch == ']') {
                        int i5 = jSONLexer.bp + 1;
                        jSONLexer.bp = i5;
                        jSONLexer.ch = i5 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i5);
                        jSONLexer.token = 15;
                    } else {
                        jSONLexer.nextToken();
                    }
                } else {
                    if (cls == Long.TYPE) {
                        long jScanLongValue = jSONLexer.scanLongValue();
                        if (fieldInfo.fieldAccess) {
                            fieldInfo.field.setLong(t, jScanLongValue);
                        } else {
                            fieldDeserializer.setValue(t, new Long(jScanLongValue));
                        }
                        if (jSONLexer.ch == ',') {
                            int i6 = jSONLexer.bp + 1;
                            jSONLexer.bp = i6;
                            jSONLexer.ch = i6 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i6);
                            jSONLexer.token = 16;
                        } else if (jSONLexer.ch == ']') {
                            int i7 = jSONLexer.bp + 1;
                            jSONLexer.bp = i7;
                            jSONLexer.ch = i7 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i7);
                            jSONLexer.token = 15;
                        } else {
                            jSONLexer.nextToken();
                        }
                    } else if (cls == Boolean.TYPE) {
                        boolean zScanBoolean = jSONLexer.scanBoolean();
                        if (fieldInfo.fieldAccess) {
                            fieldInfo.field.setBoolean(t, zScanBoolean);
                        } else {
                            fieldDeserializer.setValue(t, Boolean.valueOf(zScanBoolean));
                        }
                        if (jSONLexer.ch == ',') {
                            int i8 = jSONLexer.bp + 1;
                            jSONLexer.bp = i8;
                            jSONLexer.ch = i8 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i8);
                            jSONLexer.token = 16;
                        } else if (jSONLexer.ch == ']') {
                            int i9 = jSONLexer.bp + 1;
                            jSONLexer.bp = i9;
                            jSONLexer.ch = i9 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i9);
                            jSONLexer.token = 15;
                        } else {
                            jSONLexer.nextToken();
                        }
                    } else if (cls.isEnum()) {
                        char c2 = jSONLexer.ch;
                        if (c2 == '\"') {
                            String strScanSymbol = jSONLexer.scanSymbol(defaultJSONParser.symbolTable);
                            enumValueOf = strScanSymbol == null ? null : Enum.valueOf(cls, strScanSymbol);
                        } else if (c2 >= '0' && c2 <= '9') {
                            enumValueOf = ((EnumDeserializer) ((DefaultFieldDeserializer) fieldDeserializer).getFieldValueDeserilizer(defaultJSONParser.config)).values[(int) jSONLexer.scanLongValue()];
                        } else {
                            throw new JSONException("illegal enum." + jSONLexer.info());
                        }
                        fieldDeserializer.setValue(t, enumValueOf);
                        if (jSONLexer.ch == ',') {
                            int i10 = jSONLexer.bp + 1;
                            jSONLexer.bp = i10;
                            jSONLexer.ch = i10 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i10);
                            jSONLexer.token = 16;
                        } else if (jSONLexer.ch == ']') {
                            int i11 = jSONLexer.bp + 1;
                            jSONLexer.bp = i11;
                            jSONLexer.ch = i11 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i11);
                            jSONLexer.token = 15;
                        } else {
                            jSONLexer.nextToken();
                        }
                    } else if (cls == Date.class && jSONLexer.ch == '1') {
                        fieldDeserializer.setValue(t, new Date(jSONLexer.scanLongValue()));
                        if (jSONLexer.ch == ',') {
                            int i12 = jSONLexer.bp + 1;
                            jSONLexer.bp = i12;
                            jSONLexer.ch = i12 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i12);
                            jSONLexer.token = 16;
                        } else if (jSONLexer.ch == ']') {
                            int i13 = jSONLexer.bp + 1;
                            jSONLexer.bp = i13;
                            jSONLexer.ch = i13 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i13);
                            jSONLexer.token = 15;
                        } else {
                            jSONLexer.nextToken();
                        }
                    } else {
                        if (jSONLexer.ch == '[') {
                            int i14 = jSONLexer.bp + 1;
                            jSONLexer.bp = i14;
                            jSONLexer.ch = i14 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i14);
                            jSONLexer.token = 14;
                        } else if (jSONLexer.ch == '{') {
                            int i15 = jSONLexer.bp + 1;
                            jSONLexer.bp = i15;
                            jSONLexer.ch = i15 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i15);
                            jSONLexer.token = 12;
                        } else {
                            jSONLexer.nextToken();
                        }
                        fieldDeserializer.parseField(defaultJSONParser, t, fieldInfo.fieldType, null);
                        if (c == ']') {
                            if (jSONLexer.token != 15) {
                                throw new JSONException("syntax error");
                            }
                        } else if (c == ',' && jSONLexer.token != 16) {
                            throw new JSONException("syntax error");
                        }
                    }
                    i++;
                }
                i++;
            } catch (IllegalAccessException e) {
                throw new JSONException("set " + fieldInfo.name + "error", e);
            }
        }
        if (jSONLexer.ch == ',') {
            int i16 = jSONLexer.bp + 1;
            jSONLexer.bp = i16;
            jSONLexer.ch = i16 >= jSONLexer.len ? JSONLexer.EOI : jSONLexer.text.charAt(i16);
            jSONLexer.token = 16;
        } else {
            jSONLexer.nextToken();
        }
        return t;
    }

    /* JADX WARN: Code restructure failed: missing block: B:217:0x0308, code lost:
    
        r15 = (T) r1;
        r1 = r17;
        r6 = r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:219:0x031e, code lost:
    
        r3 = getSeeAlso(r31.config, r30.beanInfo, r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:220:0x0326, code lost:
    
        if (r3 != null) goto L230;
     */
    /* JADX WARN: Code restructure failed: missing block: B:221:0x0328, code lost:
    
        r12 = com.alibaba.fastjson.util.TypeUtils.loadClass(r2, r31.config.defaultClassLoader);
        r0 = com.alibaba.fastjson.util.TypeUtils.getClass(r32);
     */
    /* JADX WARN: Code restructure failed: missing block: B:222:0x0334, code lost:
    
        if (r0 == null) goto L229;
     */
    /* JADX WARN: Code restructure failed: missing block: B:223:0x0336, code lost:
    
        if (r12 == null) goto L227;
     */
    /* JADX WARN: Code restructure failed: missing block: B:225:0x033c, code lost:
    
        if (r0.isAssignableFrom(r12) == false) goto L227;
     */
    /* JADX WARN: Code restructure failed: missing block: B:228:0x0346, code lost:
    
        throw new com.alibaba.fastjson.JSONException("type not match");
     */
    /* JADX WARN: Code restructure failed: missing block: B:229:0x0347, code lost:
    
        r3 = r31.config.getDeserializer(r12);
     */
    /* JADX WARN: Code restructure failed: missing block: B:230:0x034e, code lost:
    
        r12 = null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:231:0x034f, code lost:
    
        r0 = (T) r3.deserialze(r31, r12, r33);
     */
    /* JADX WARN: Code restructure failed: missing block: B:232:0x0353, code lost:
    
        if (r6 == 0) goto L234;
     */
    /* JADX WARN: Code restructure failed: missing block: B:233:0x0355, code lost:
    
        r6.object = r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:234:0x0357, code lost:
    
        r31.setContext(r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:235:0x035a, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:349:0x04dd, code lost:
    
        r6 = r17;
        r1 = r18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:350:0x04e1, code lost:
    
        if (r15 != null) goto L378;
     */
    /* JADX WARN: Code restructure failed: missing block: B:351:0x04e3, code lost:
    
        if (r1 != 0) goto L359;
     */
    /* JADX WARN: Code restructure failed: missing block: B:352:0x04e5, code lost:
    
        r1 = (T) createInstance(r31, r32);
        r6 = r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:353:0x04e9, code lost:
    
        if (r6 != 0) goto L355;
     */
    /* JADX WARN: Code restructure failed: missing block: B:354:0x04eb, code lost:
    
        r6 = r31.setContext(r14, r1, r33);
     */
    /* JADX WARN: Code restructure failed: missing block: B:355:0x04ef, code lost:
    
        if (r6 == 0) goto L357;
     */
    /* JADX WARN: Code restructure failed: missing block: B:356:0x04f1, code lost:
    
        r6.object = r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:357:0x04f3, code lost:
    
        r31.setContext(r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:358:0x04f6, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:359:0x04f7, code lost:
    
        r0 = r30.fieldDeserializers.length;
        r2 = new java.lang.Object[r0];
        r3 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:360:0x04fd, code lost:
    
        if (r3 >= r0) goto L427;
     */
    /* JADX WARN: Code restructure failed: missing block: B:361:0x04ff, code lost:
    
        r2[r3] = r1.get(r30.fieldDeserializers[r3].fieldInfo.name);
        r3 = r3 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:363:0x0514, code lost:
    
        if (r30.beanInfo.creatorConstructor == null) goto L369;
     */
    /* JADX WARN: Code restructure failed: missing block: B:364:0x0516, code lost:
    
        r15 = (T) r30.beanInfo.creatorConstructor.newInstance(r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:366:0x051f, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:368:0x053e, code lost:
    
        throw new com.alibaba.fastjson.JSONException("create instance error, " + r30.beanInfo.creatorConstructor.toGenericString(), r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:370:0x0543, code lost:
    
        if (r30.beanInfo.factoryMethod == null) goto L378;
     */
    /* JADX WARN: Code restructure failed: missing block: B:371:0x0545, code lost:
    
        r15 = (T) r30.beanInfo.factoryMethod.invoke(null, r2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:373:0x054f, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:375:0x056e, code lost:
    
        throw new com.alibaba.fastjson.JSONException("create factory method error, " + r30.beanInfo.factoryMethod.toString(), r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:376:0x056f, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:377:0x0570, code lost:
    
        r12 = r6;
        r1 = (T) r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:378:0x0573, code lost:
    
        if (r6 == 0) goto L380;
     */
    /* JADX WARN: Code restructure failed: missing block: B:379:0x0575, code lost:
    
        r6.object = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:380:0x0577, code lost:
    
        r31.setContext(r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:381:0x057a, code lost:
    
        return (T) r15;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0206 A[Catch: all -> 0x00cd, TryCatch #6 {all -> 0x00cd, blocks: (B:64:0x00c4, B:70:0x00dc, B:75:0x00eb, B:82:0x00f9, B:160:0x0206, B:162:0x0210, B:164:0x021a, B:354:0x04eb, B:167:0x0225, B:173:0x023a, B:175:0x0242, B:177:0x024e, B:195:0x029d, B:197:0x02a6, B:202:0x02b6, B:203:0x02bd, B:178:0x0252, B:180:0x025a, B:182:0x0260, B:183:0x0263, B:184:0x026f, B:187:0x0278, B:189:0x027c, B:190:0x027f, B:192:0x0283, B:193:0x0286, B:194:0x0292, B:204:0x02be, B:205:0x02d8, B:208:0x02dd, B:210:0x02e5, B:212:0x02f2, B:214:0x02ff, B:216:0x0305, B:219:0x031e, B:221:0x0328, B:224:0x0338, B:227:0x033f, B:228:0x0346, B:229:0x0347, B:231:0x034f, B:236:0x035b, B:237:0x0362, B:241:0x036e, B:243:0x0374, B:245:0x0380, B:85:0x0108, B:89:0x0115, B:94:0x011f, B:99:0x0128, B:104:0x0131, B:106:0x0135, B:108:0x013f, B:110:0x0149, B:111:0x0151, B:116:0x0166, B:119:0x0173, B:122:0x017c, B:125:0x0182, B:128:0x0199, B:132:0x01ac, B:135:0x01ba, B:138:0x01bf, B:142:0x01cf, B:145:0x01d4, B:149:0x01e6), top: B:413:0x00c4 }] */
    /* JADX WARN: Removed duplicated region for block: B:238:0x0363  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x036c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:243:0x0374 A[Catch: all -> 0x00cd, TryCatch #6 {all -> 0x00cd, blocks: (B:64:0x00c4, B:70:0x00dc, B:75:0x00eb, B:82:0x00f9, B:160:0x0206, B:162:0x0210, B:164:0x021a, B:354:0x04eb, B:167:0x0225, B:173:0x023a, B:175:0x0242, B:177:0x024e, B:195:0x029d, B:197:0x02a6, B:202:0x02b6, B:203:0x02bd, B:178:0x0252, B:180:0x025a, B:182:0x0260, B:183:0x0263, B:184:0x026f, B:187:0x0278, B:189:0x027c, B:190:0x027f, B:192:0x0283, B:193:0x0286, B:194:0x0292, B:204:0x02be, B:205:0x02d8, B:208:0x02dd, B:210:0x02e5, B:212:0x02f2, B:214:0x02ff, B:216:0x0305, B:219:0x031e, B:221:0x0328, B:224:0x0338, B:227:0x033f, B:228:0x0346, B:229:0x0347, B:231:0x034f, B:236:0x035b, B:237:0x0362, B:241:0x036e, B:243:0x0374, B:245:0x0380, B:85:0x0108, B:89:0x0115, B:94:0x011f, B:99:0x0128, B:104:0x0131, B:106:0x0135, B:108:0x013f, B:110:0x0149, B:111:0x0151, B:116:0x0166, B:119:0x0173, B:122:0x017c, B:125:0x0182, B:128:0x0199, B:132:0x01ac, B:135:0x01ba, B:138:0x01bf, B:142:0x01cf, B:145:0x01d4, B:149:0x01e6), top: B:413:0x00c4 }] */
    /* JADX WARN: Removed duplicated region for block: B:245:0x0380 A[Catch: all -> 0x00cd, TRY_LEAVE, TryCatch #6 {all -> 0x00cd, blocks: (B:64:0x00c4, B:70:0x00dc, B:75:0x00eb, B:82:0x00f9, B:160:0x0206, B:162:0x0210, B:164:0x021a, B:354:0x04eb, B:167:0x0225, B:173:0x023a, B:175:0x0242, B:177:0x024e, B:195:0x029d, B:197:0x02a6, B:202:0x02b6, B:203:0x02bd, B:178:0x0252, B:180:0x025a, B:182:0x0260, B:183:0x0263, B:184:0x026f, B:187:0x0278, B:189:0x027c, B:190:0x027f, B:192:0x0283, B:193:0x0286, B:194:0x0292, B:204:0x02be, B:205:0x02d8, B:208:0x02dd, B:210:0x02e5, B:212:0x02f2, B:214:0x02ff, B:216:0x0305, B:219:0x031e, B:221:0x0328, B:224:0x0338, B:227:0x033f, B:228:0x0346, B:229:0x0347, B:231:0x034f, B:236:0x035b, B:237:0x0362, B:241:0x036e, B:243:0x0374, B:245:0x0380, B:85:0x0108, B:89:0x0115, B:94:0x011f, B:99:0x0128, B:104:0x0131, B:106:0x0135, B:108:0x013f, B:110:0x0149, B:111:0x0151, B:116:0x0166, B:119:0x0173, B:122:0x017c, B:125:0x0182, B:128:0x0199, B:132:0x01ac, B:135:0x01ba, B:138:0x01bf, B:142:0x01cf, B:145:0x01d4, B:149:0x01e6), top: B:413:0x00c4 }] */
    /* JADX WARN: Removed duplicated region for block: B:248:0x038d  */
    /* JADX WARN: Removed duplicated region for block: B:334:0x049c A[Catch: all -> 0x05bd, TryCatch #5 {all -> 0x05bd, blocks: (B:388:0x058a, B:249:0x038f, B:343:0x04cc, B:346:0x04d4, B:348:0x04da, B:383:0x057c, B:385:0x0582, B:389:0x0598, B:390:0x05b4, B:252:0x039f, B:257:0x03a8, B:262:0x03b1, B:267:0x03ba, B:277:0x03dd, B:331:0x0492, B:273:0x03c6, B:274:0x03ce, B:275:0x03d4, B:276:0x03d9, B:281:0x03ec, B:286:0x03f6, B:291:0x03ff, B:296:0x0408, B:301:0x0411, B:302:0x0418, B:304:0x041c, B:306:0x0420, B:307:0x0425, B:308:0x042e, B:310:0x0432, B:312:0x0436, B:313:0x043a, B:314:0x0443, B:316:0x0447, B:318:0x044b, B:319:0x0451, B:320:0x045b, B:322:0x045f, B:324:0x0463, B:325:0x0469, B:330:0x048d, B:328:0x0474, B:329:0x048c, B:334:0x049c, B:336:0x04b5, B:338:0x04bb, B:341:0x04c6, B:391:0x05b5, B:392:0x05bc), top: B:412:0x058a, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:345:0x04d2  */
    /* JADX WARN: Removed duplicated region for block: B:346:0x04d4 A[Catch: all -> 0x05bd, TryCatch #5 {all -> 0x05bd, blocks: (B:388:0x058a, B:249:0x038f, B:343:0x04cc, B:346:0x04d4, B:348:0x04da, B:383:0x057c, B:385:0x0582, B:389:0x0598, B:390:0x05b4, B:252:0x039f, B:257:0x03a8, B:262:0x03b1, B:267:0x03ba, B:277:0x03dd, B:331:0x0492, B:273:0x03c6, B:274:0x03ce, B:275:0x03d4, B:276:0x03d9, B:281:0x03ec, B:286:0x03f6, B:291:0x03ff, B:296:0x0408, B:301:0x0411, B:302:0x0418, B:304:0x041c, B:306:0x0420, B:307:0x0425, B:308:0x042e, B:310:0x0432, B:312:0x0436, B:313:0x043a, B:314:0x0443, B:316:0x0447, B:318:0x044b, B:319:0x0451, B:320:0x045b, B:322:0x045f, B:324:0x0463, B:325:0x0469, B:330:0x048d, B:328:0x0474, B:329:0x048c, B:334:0x049c, B:336:0x04b5, B:338:0x04bb, B:341:0x04c6, B:391:0x05b5, B:392:0x05bc), top: B:412:0x058a, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:398:0x05c8  */
    /* JADX WARN: Type inference failed for: r12v0 */
    /* JADX WARN: Type inference failed for: r12v1, types: [com.alibaba.fastjson.parser.ParseContext] */
    /* JADX WARN: Type inference failed for: r12v15 */
    /* JADX WARN: Type inference failed for: r12v19 */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v20 */
    /* JADX WARN: Type inference failed for: r12v5, types: [com.alibaba.fastjson.parser.deserializer.FieldDeserializer] */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1 */
    /* JADX WARN: Type inference failed for: r17v10 */
    /* JADX WARN: Type inference failed for: r17v11 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r17v3 */
    /* JADX WARN: Type inference failed for: r17v4 */
    /* JADX WARN: Type inference failed for: r17v5 */
    /* JADX WARN: Type inference failed for: r17v6 */
    /* JADX WARN: Type inference failed for: r17v7 */
    /* JADX WARN: Type inference failed for: r17v8 */
    /* JADX WARN: Type inference failed for: r17v9 */
    /* JADX WARN: Type inference failed for: r18v0 */
    /* JADX WARN: Type inference failed for: r18v1 */
    /* JADX WARN: Type inference failed for: r18v10 */
    /* JADX WARN: Type inference failed for: r18v11 */
    /* JADX WARN: Type inference failed for: r18v12 */
    /* JADX WARN: Type inference failed for: r18v13 */
    /* JADX WARN: Type inference failed for: r18v2 */
    /* JADX WARN: Type inference failed for: r18v3 */
    /* JADX WARN: Type inference failed for: r18v4 */
    /* JADX WARN: Type inference failed for: r18v5 */
    /* JADX WARN: Type inference failed for: r18v6 */
    /* JADX WARN: Type inference failed for: r18v7 */
    /* JADX WARN: Type inference failed for: r18v8 */
    /* JADX WARN: Type inference failed for: r18v9 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v55, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v61 */
    /* JADX WARN: Type inference failed for: r29v0, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r30v0, types: [com.alibaba.fastjson.parser.JavaBeanDeserializer] */
    /* JADX WARN: Type inference failed for: r31v0, types: [com.alibaba.fastjson.parser.DefaultJSONParser] */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v10, types: [com.alibaba.fastjson.parser.ParseContext] */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v15 */
    /* JADX WARN: Type inference failed for: r6v16 */
    /* JADX WARN: Type inference failed for: r6v2, types: [com.alibaba.fastjson.parser.ParseContext] */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4 */
    /* JADX WARN: Type inference failed for: r6v6 */
    /* JADX WARN: Type inference failed for: r6v7 */
    /* JADX WARN: Type inference failed for: r6v8, types: [com.alibaba.fastjson.parser.ParseContext] */
    /* JADX WARN: Type inference failed for: r6v9, types: [com.alibaba.fastjson.parser.ParseContext] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private <T> T deserialze(com.alibaba.fastjson.parser.DefaultJSONParser r31, java.lang.reflect.Type r32, java.lang.Object r33, java.lang.Object r34) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1491
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JavaBeanDeserializer.deserialze(com.alibaba.fastjson.parser.DefaultJSONParser, java.lang.reflect.Type, java.lang.Object, java.lang.Object):java.lang.Object");
    }

    protected FieldDeserializer getFieldDeserializer(String str) {
        if (str == null) {
            return null;
        }
        int i = 0;
        if (!this.beanInfo.ordered) {
            int length = this.sortedFieldDeserializers.length - 1;
            while (i <= length) {
                int i2 = (i + length) >>> 1;
                int iCompareTo = this.sortedFieldDeserializers[i2].fieldInfo.name.compareTo(str);
                if (iCompareTo < 0) {
                    i = i2 + 1;
                } else {
                    if (iCompareTo <= 0) {
                        return this.sortedFieldDeserializers[i2];
                    }
                    length = i2 - 1;
                }
            }
            return null;
        }
        while (true) {
            FieldDeserializer[] fieldDeserializerArr = this.sortedFieldDeserializers;
            if (i >= fieldDeserializerArr.length) {
                return null;
            }
            if (fieldDeserializerArr[i].fieldInfo.name.equalsIgnoreCase(str)) {
                return this.sortedFieldDeserializers[i];
            }
            i++;
        }
    }

    private boolean parseField(DefaultJSONParser defaultJSONParser, String str, Object obj, Type type, Map<String, Object> map) {
        JSONLexer jSONLexer = defaultJSONParser.lexer;
        FieldDeserializer fieldDeserializer = getFieldDeserializer(str);
        if (fieldDeserializer == null) {
            boolean zStartsWith = str.startsWith(ak.ae);
            for (FieldDeserializer fieldDeserializer2 : this.sortedFieldDeserializers) {
                FieldInfo fieldInfo = fieldDeserializer2.fieldInfo;
                Class<?> cls = fieldInfo.fieldClass;
                String str2 = fieldInfo.name;
                if (str2.equalsIgnoreCase(str) || (zStartsWith && ((cls == Boolean.TYPE || cls == Boolean.class) && str2.equalsIgnoreCase(str.substring(2))))) {
                    fieldDeserializer = fieldDeserializer2;
                    break;
                }
            }
        }
        if (fieldDeserializer == null) {
            parseExtra(defaultJSONParser, obj, str);
            return false;
        }
        jSONLexer.nextTokenWithChar(':');
        fieldDeserializer.parseField(defaultJSONParser, obj, type, map);
        return true;
    }

    void parseExtra(DefaultJSONParser defaultJSONParser, Object obj, String str) {
        Object object;
        JSONLexer jSONLexer = defaultJSONParser.lexer;
        if ((defaultJSONParser.lexer.features & Feature.IgnoreNotMatch.mask) == 0) {
            throw new JSONException("setter not found, class " + this.clazz.getName() + ", property " + str);
        }
        jSONLexer.nextTokenWithChar(':');
        Type extraType = null;
        List<ExtraTypeProvider> list = defaultJSONParser.extraTypeProviders;
        if (list != null) {
            Iterator<ExtraTypeProvider> it = list.iterator();
            while (it.hasNext()) {
                extraType = it.next().getExtraType(obj, str);
            }
        }
        if (extraType == null) {
            object = defaultJSONParser.parse();
        } else {
            object = defaultJSONParser.parseObject(extraType);
        }
        if (obj instanceof ExtraProcessable) {
            ((ExtraProcessable) obj).processExtra(str, object);
            return;
        }
        List<ExtraProcessor> list2 = defaultJSONParser.extraProcessors;
        if (list2 != null) {
            Iterator<ExtraProcessor> it2 = list2.iterator();
            while (it2.hasNext()) {
                it2.next().processExtra(obj, str, object);
            }
        }
    }

    public Object createInstance(Map<String, Object> map, ParserConfig parserConfig) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        if (this.beanInfo.creatorConstructor == null) {
            Object objCreateInstance = createInstance((DefaultJSONParser) null, this.clazz);
            for (Map.Entry<String, Object> entry : map.entrySet()) {
                FieldDeserializer fieldDeserializer = getFieldDeserializer(entry.getKey());
                if (fieldDeserializer != null) {
                    Object value = entry.getValue();
                    Method method = fieldDeserializer.fieldInfo.method;
                    if (method != null) {
                        method.invoke(objCreateInstance, TypeUtils.cast(value, method.getGenericParameterTypes()[0], parserConfig));
                    } else {
                        fieldDeserializer.fieldInfo.field.set(objCreateInstance, TypeUtils.cast(value, fieldDeserializer.fieldInfo.fieldType, parserConfig));
                    }
                }
            }
            return objCreateInstance;
        }
        FieldInfo[] fieldInfoArr = this.beanInfo.fields;
        int length = fieldInfoArr.length;
        Object[] objArr = new Object[length];
        for (int i = 0; i < length; i++) {
            objArr[i] = map.get(fieldInfoArr[i].name);
        }
        if (this.beanInfo.creatorConstructor == null) {
            return null;
        }
        try {
            return this.beanInfo.creatorConstructor.newInstance(objArr);
        } catch (Exception e) {
            throw new JSONException("create instance error, " + this.beanInfo.creatorConstructor.toGenericString(), e);
        }
    }

    protected JavaBeanDeserializer getSeeAlso(ParserConfig parserConfig, JavaBeanInfo javaBeanInfo, String str) {
        if (javaBeanInfo.jsonType == null) {
            return null;
        }
        for (Class<?> cls : javaBeanInfo.jsonType.seeAlso()) {
            ObjectDeserializer deserializer = parserConfig.getDeserializer(cls);
            if (deserializer instanceof JavaBeanDeserializer) {
                JavaBeanDeserializer javaBeanDeserializer = (JavaBeanDeserializer) deserializer;
                JavaBeanInfo javaBeanInfo2 = javaBeanDeserializer.beanInfo;
                if (javaBeanInfo2.typeName.equals(str)) {
                    return javaBeanDeserializer;
                }
                JavaBeanDeserializer seeAlso = getSeeAlso(parserConfig, javaBeanInfo2, str);
                if (seeAlso != null) {
                    return seeAlso;
                }
            }
        }
        return null;
    }
}
