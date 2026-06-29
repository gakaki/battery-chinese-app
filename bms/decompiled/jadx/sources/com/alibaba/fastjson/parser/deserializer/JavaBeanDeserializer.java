package com.alibaba.fastjson.parser.deserializer;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.JSONValidator;
import com.alibaba.fastjson.annotation.JSONField;
import com.alibaba.fastjson.parser.DefaultJSONParser;
import com.alibaba.fastjson.parser.Feature;
import com.alibaba.fastjson.parser.JSONLexer;
import com.alibaba.fastjson.parser.JSONLexerBase;
import com.alibaba.fastjson.parser.JSONToken;
import com.alibaba.fastjson.parser.ParseContext;
import com.alibaba.fastjson.parser.ParserConfig;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.JavaBeanInfo;
import com.alibaba.fastjson.util.TypeUtils;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.PdrUtil;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Proxy;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* JADX INFO: loaded from: classes.dex */
public class JavaBeanDeserializer implements ObjectDeserializer {
    private final Map<String, FieldDeserializer> alterNameFieldDeserializers;
    private final ParserConfig.AutoTypeCheckHandler autoTypeCheckHandler;
    public final JavaBeanInfo beanInfo;
    protected final Class<?> clazz;
    private ConcurrentMap<String, Object> extraFieldDeserializers;
    private Map<String, FieldDeserializer> fieldDeserializerMap;
    private final FieldDeserializer[] fieldDeserializers;
    private transient long[] hashArray;
    private transient short[] hashArrayMapping;
    private transient long[] smartMatchHashArray;
    private transient short[] smartMatchHashArrayMapping;
    protected final FieldDeserializer[] sortedFieldDeserializers;

    @Override // com.alibaba.fastjson.parser.deserializer.ObjectDeserializer
    public int getFastMatchToken() {
        return 12;
    }

    public JavaBeanDeserializer(ParserConfig parserConfig, Class<?> cls) {
        this(parserConfig, cls, cls);
    }

    public JavaBeanDeserializer(ParserConfig parserConfig, Class<?> cls, Type type) {
        this(parserConfig, JavaBeanInfo.build(cls, type, parserConfig.propertyNamingStrategy, parserConfig.fieldBased, parserConfig.compatibleWithJavaBean, parserConfig.isJacksonCompatible()));
    }

    public JavaBeanDeserializer(ParserConfig parserConfig, JavaBeanInfo javaBeanInfo) {
        ParserConfig.AutoTypeCheckHandler autoTypeCheckHandlerNewInstance;
        this.clazz = javaBeanInfo.clazz;
        this.beanInfo = javaBeanInfo;
        HashMap map = null;
        if (javaBeanInfo.jsonType == null || javaBeanInfo.jsonType.autoTypeCheckHandler() == ParserConfig.AutoTypeCheckHandler.class) {
            autoTypeCheckHandlerNewInstance = null;
        } else {
            try {
                autoTypeCheckHandlerNewInstance = javaBeanInfo.jsonType.autoTypeCheckHandler().newInstance();
            } catch (Exception unused) {
                autoTypeCheckHandlerNewInstance = null;
            }
        }
        this.autoTypeCheckHandler = autoTypeCheckHandlerNewInstance;
        this.sortedFieldDeserializers = new FieldDeserializer[javaBeanInfo.sortedFields.length];
        int length = javaBeanInfo.sortedFields.length;
        for (int i = 0; i < length; i++) {
            FieldInfo fieldInfo = javaBeanInfo.sortedFields[i];
            FieldDeserializer fieldDeserializerCreateFieldDeserializer = parserConfig.createFieldDeserializer(parserConfig, javaBeanInfo, fieldInfo);
            this.sortedFieldDeserializers[i] = fieldDeserializerCreateFieldDeserializer;
            if (length > 128) {
                if (this.fieldDeserializerMap == null) {
                    this.fieldDeserializerMap = new HashMap();
                }
                this.fieldDeserializerMap.put(fieldInfo.name, fieldDeserializerCreateFieldDeserializer);
            }
            for (String str : fieldInfo.alternateNames) {
                if (map == null) {
                    map = new HashMap();
                }
                map.put(str, fieldDeserializerCreateFieldDeserializer);
            }
        }
        this.alterNameFieldDeserializers = map;
        this.fieldDeserializers = new FieldDeserializer[javaBeanInfo.fields.length];
        int length2 = javaBeanInfo.fields.length;
        for (int i2 = 0; i2 < length2; i2++) {
            this.fieldDeserializers[i2] = getFieldDeserializer(javaBeanInfo.fields[i2].name);
        }
    }

    public FieldDeserializer getFieldDeserializer(String str) {
        return getFieldDeserializer(str, null);
    }

    public FieldDeserializer getFieldDeserializer(String str, int[] iArr) {
        FieldDeserializer fieldDeserializer;
        if (str == null) {
            return null;
        }
        Map<String, FieldDeserializer> map = this.fieldDeserializerMap;
        if (map != null && (fieldDeserializer = map.get(str)) != null) {
            return fieldDeserializer;
        }
        int length = this.sortedFieldDeserializers.length - 1;
        int i = 0;
        while (i <= length) {
            int i2 = (i + length) >>> 1;
            int iCompareTo = this.sortedFieldDeserializers[i2].fieldInfo.name.compareTo(str);
            if (iCompareTo < 0) {
                i = i2 + 1;
            } else {
                if (iCompareTo <= 0) {
                    if (isSetFlag(i2, iArr)) {
                        return null;
                    }
                    return this.sortedFieldDeserializers[i2];
                }
                length = i2 - 1;
            }
        }
        Map<String, FieldDeserializer> map2 = this.alterNameFieldDeserializers;
        if (map2 != null) {
            return map2.get(str);
        }
        return null;
    }

    public FieldDeserializer getFieldDeserializer(long j) {
        int i = 0;
        if (this.hashArray == null) {
            long[] jArr = new long[this.sortedFieldDeserializers.length];
            int i2 = 0;
            while (true) {
                FieldDeserializer[] fieldDeserializerArr = this.sortedFieldDeserializers;
                if (i2 >= fieldDeserializerArr.length) {
                    break;
                }
                jArr[i2] = TypeUtils.fnv1a_64(fieldDeserializerArr[i2].fieldInfo.name);
                i2++;
            }
            Arrays.sort(jArr);
            this.hashArray = jArr;
        }
        int iBinarySearch = Arrays.binarySearch(this.hashArray, j);
        if (iBinarySearch < 0) {
            return null;
        }
        if (this.hashArrayMapping == null) {
            short[] sArr = new short[this.hashArray.length];
            Arrays.fill(sArr, (short) -1);
            while (true) {
                FieldDeserializer[] fieldDeserializerArr2 = this.sortedFieldDeserializers;
                if (i >= fieldDeserializerArr2.length) {
                    break;
                }
                int iBinarySearch2 = Arrays.binarySearch(this.hashArray, TypeUtils.fnv1a_64(fieldDeserializerArr2[i].fieldInfo.name));
                if (iBinarySearch2 >= 0) {
                    sArr[iBinarySearch2] = (short) i;
                }
                i++;
            }
            this.hashArrayMapping = sArr;
        }
        short s = this.hashArrayMapping[iBinarySearch];
        if (s != -1) {
            return this.sortedFieldDeserializers[s];
        }
        return null;
    }

    static boolean isSetFlag(int i, int[] iArr) {
        int i2;
        if (iArr != null && (i2 = i / 32) < iArr.length) {
            return ((1 << (i % 32)) & iArr[i2]) != 0;
        }
        return false;
    }

    public Object createInstance(DefaultJSONParser defaultJSONParser, Type type) {
        Object objNewInstance;
        if ((type instanceof Class) && this.clazz.isInterface()) {
            return Proxy.newProxyInstance(Thread.currentThread().getContextClassLoader(), new Class[]{(Class) type}, new JSONObject());
        }
        Object obj = null;
        if (this.beanInfo.defaultConstructor == null && this.beanInfo.factoryMethod == null) {
            return null;
        }
        if (this.beanInfo.factoryMethod != null && this.beanInfo.defaultConstructorParameterSize > 0) {
            return null;
        }
        try {
            Constructor<?> constructor = this.beanInfo.defaultConstructor;
            if (this.beanInfo.defaultConstructorParameterSize != 0) {
                ParseContext context = defaultJSONParser.getContext();
                if (context == null || context.object == null) {
                    throw new JSONException("can't create non-static inner class instance.");
                }
                if (type instanceof Class) {
                    String name = ((Class) type).getName();
                    String strSubstring = name.substring(0, name.lastIndexOf(36));
                    Object obj2 = context.object;
                    String name2 = obj2.getClass().getName();
                    if (!name2.equals(strSubstring)) {
                        ParseContext parseContext = context.parent;
                        if (parseContext == null || parseContext.object == null || !("java.util.ArrayList".equals(name2) || "java.util.List".equals(name2) || "java.util.Collection".equals(name2) || "java.util.Map".equals(name2) || "java.util.HashMap".equals(name2))) {
                            obj = obj2;
                        } else if (parseContext.object.getClass().getName().equals(strSubstring)) {
                            obj = parseContext.object;
                        }
                        obj2 = obj;
                    }
                    if (obj2 == null || ((obj2 instanceof Collection) && ((Collection) obj2).isEmpty())) {
                        throw new JSONException("can't create non-static inner class instance.");
                    }
                    objNewInstance = constructor.newInstance(obj2);
                } else {
                    throw new JSONException("can't create non-static inner class instance.");
                }
            } else if (constructor != null) {
                objNewInstance = constructor.newInstance(new Object[0]);
            } else {
                objNewInstance = this.beanInfo.factoryMethod.invoke(null, new Object[0]);
            }
            if (defaultJSONParser != null && defaultJSONParser.lexer.isEnabled(Feature.InitStringFieldAsEmpty)) {
                for (FieldInfo fieldInfo : this.beanInfo.fields) {
                    if (fieldInfo.fieldClass == String.class) {
                        try {
                            fieldInfo.set(objNewInstance, "");
                        } catch (Exception e) {
                            throw new JSONException("create instance error, class " + this.clazz.getName(), e);
                        }
                    }
                }
            }
            return objNewInstance;
        } catch (JSONException e2) {
            throw e2;
        } catch (Exception e3) {
            throw new JSONException("create instance error, class " + this.clazz.getName(), e3);
        }
    }

    @Override // com.alibaba.fastjson.parser.deserializer.ObjectDeserializer
    public <T> T deserialze(DefaultJSONParser defaultJSONParser, Type type, Object obj) {
        return (T) deserialze(defaultJSONParser, type, obj, 0);
    }

    public <T> T deserialze(DefaultJSONParser defaultJSONParser, Type type, Object obj, int i) {
        return (T) deserialze(defaultJSONParser, type, obj, null, i, null);
    }

    public <T> T deserialzeArrayMapping(DefaultJSONParser defaultJSONParser, Type type, Object obj, Object obj2) {
        Enum<?> enumScanEnum;
        JSONLexer jSONLexer = defaultJSONParser.lexer;
        if (jSONLexer.token() != 14) {
            throw new JSONException("error");
        }
        String strScanTypeName = jSONLexer.scanTypeName(defaultJSONParser.symbolTable);
        if (strScanTypeName != null) {
            ObjectDeserializer seeAlso = getSeeAlso(defaultJSONParser.getConfig(), this.beanInfo, strScanTypeName);
            if (seeAlso == null) {
                seeAlso = defaultJSONParser.getConfig().getDeserializer(defaultJSONParser.getConfig().checkAutoType(strScanTypeName, TypeUtils.getClass(type), jSONLexer.getFeatures()));
            }
            if (seeAlso instanceof JavaBeanDeserializer) {
                return (T) ((JavaBeanDeserializer) seeAlso).deserialzeArrayMapping(defaultJSONParser, type, obj, obj2);
            }
        }
        T t = (T) createInstance(defaultJSONParser, type);
        int length = this.sortedFieldDeserializers.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            char c = i == length + (-1) ? Operators.ARRAY_END : Operators.ARRAY_SEPRATOR;
            FieldDeserializer fieldDeserializer = this.sortedFieldDeserializers[i];
            Class<?> cls = fieldDeserializer.fieldInfo.fieldClass;
            if (cls == Integer.TYPE) {
                fieldDeserializer.setValue((Object) t, jSONLexer.scanInt(c));
            } else if (cls == String.class) {
                fieldDeserializer.setValue((Object) t, jSONLexer.scanString(c));
            } else if (cls == Long.TYPE) {
                fieldDeserializer.setValue(t, jSONLexer.scanLong(c));
            } else if (cls.isEnum()) {
                char current = jSONLexer.getCurrent();
                if (current == '\"' || current == 'n') {
                    enumScanEnum = jSONLexer.scanEnum(cls, defaultJSONParser.getSymbolTable(), c);
                } else if (current >= '0' && current <= '9') {
                    enumScanEnum = ((EnumDeserializer) ((DefaultFieldDeserializer) fieldDeserializer).getFieldValueDeserilizer(defaultJSONParser.getConfig())).valueOf(jSONLexer.scanInt(c));
                } else {
                    enumScanEnum = scanEnum(jSONLexer, c);
                }
                fieldDeserializer.setValue(t, enumScanEnum);
            } else if (cls == Boolean.TYPE) {
                fieldDeserializer.setValue(t, jSONLexer.scanBoolean(c));
            } else if (cls == Float.TYPE) {
                fieldDeserializer.setValue(t, Float.valueOf(jSONLexer.scanFloat(c)));
            } else if (cls == Double.TYPE) {
                fieldDeserializer.setValue(t, Double.valueOf(jSONLexer.scanDouble(c)));
            } else if (cls == Date.class && jSONLexer.getCurrent() == '1') {
                fieldDeserializer.setValue(t, new Date(jSONLexer.scanLong(c)));
            } else if (cls == BigDecimal.class) {
                fieldDeserializer.setValue(t, jSONLexer.scanDecimal(c));
            } else {
                jSONLexer.nextToken(14);
                fieldDeserializer.setValue(t, defaultJSONParser.parseObject(fieldDeserializer.fieldInfo.fieldType, fieldDeserializer.fieldInfo.name));
                if (jSONLexer.token() == 15) {
                    break;
                }
                check(jSONLexer, c == ']' ? 15 : 16);
            }
            i++;
        }
        jSONLexer.nextToken(16);
        return t;
    }

    protected void check(JSONLexer jSONLexer, int i) {
        if (jSONLexer.token() != i) {
            throw new JSONException("syntax error");
        }
    }

    protected Enum<?> scanEnum(JSONLexer jSONLexer, char c) {
        throw new JSONException("illegal enum. " + jSONLexer.info());
    }

    /* JADX WARN: Code restructure failed: missing block: B:295:0x0389, code lost:
    
        if (r12.matchStat == (-2)) goto L296;
     */
    /* JADX WARN: Code restructure failed: missing block: B:311:0x03d5, code lost:
    
        r14 = r27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:398:0x053c, code lost:
    
        if (r3 != null) goto L400;
     */
    /* JADX WARN: Code restructure failed: missing block: B:399:0x053e, code lost:
    
        r15 = r13.checkAutoType(r1, r2, r12.getFeatures());
     */
    /* JADX WARN: Code restructure failed: missing block: B:400:0x0548, code lost:
    
        r15 = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:401:0x0549, code lost:
    
        r2 = r33.getConfig().getDeserializer(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:404:0x0553, code lost:
    
        r3 = (T) r2.deserialze(r33, r15, r35);
     */
    /* JADX WARN: Code restructure failed: missing block: B:405:0x0559, code lost:
    
        if ((r2 instanceof com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer) == false) goto L411;
     */
    /* JADX WARN: Code restructure failed: missing block: B:406:0x055b, code lost:
    
        r2 = (com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer) r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:407:0x055d, code lost:
    
        if (r5 == null) goto L411;
     */
    /* JADX WARN: Code restructure failed: missing block: B:408:0x055f, code lost:
    
        r2 = r2.getFieldDeserializer(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:409:0x0563, code lost:
    
        if (r2 == null) goto L411;
     */
    /* JADX WARN: Code restructure failed: missing block: B:410:0x0565, code lost:
    
        r2.setValue((java.lang.Object) r3, r1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:411:0x0568, code lost:
    
        if (r6 == null) goto L413;
     */
    /* JADX WARN: Code restructure failed: missing block: B:412:0x056a, code lost:
    
        r6.object = r27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:413:0x056e, code lost:
    
        r33.setContext(r7);
     */
    /* JADX WARN: Code restructure failed: missing block: B:414:0x0571, code lost:
    
        return r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:419:0x057f, code lost:
    
        r31 = r7;
        r1 = r17;
        r36 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:491:0x06c6, code lost:
    
        r12.nextToken();
     */
    /* JADX WARN: Code restructure failed: missing block: B:504:0x06f5, code lost:
    
        r12.nextToken(16);
     */
    /* JADX WARN: Code restructure failed: missing block: B:621:0x0876, code lost:
    
        if (r32.beanInfo.fields[r4].fieldClass != java.lang.String.class) goto L639;
     */
    /* JADX WARN: Code restructure failed: missing block: B:623:0x087c, code lost:
    
        if (r32.beanInfo.kotlinDefaultConstructor == null) goto L639;
     */
    /* JADX WARN: Code restructure failed: missing block: B:624:0x087e, code lost:
    
        r4 = r32.beanInfo.kotlinDefaultConstructor.newInstance(new java.lang.Object[0]);
     */
    /* JADX WARN: Code restructure failed: missing block: B:625:0x0889, code lost:
    
        r7 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:627:0x088b, code lost:
    
        if (r7 >= r5.length) goto L773;
     */
    /* JADX WARN: Code restructure failed: missing block: B:628:0x088d, code lost:
    
        r10 = r5[r7];
     */
    /* JADX WARN: Code restructure failed: missing block: B:629:0x088f, code lost:
    
        if (r10 == null) goto L775;
     */
    /* JADX WARN: Code restructure failed: missing block: B:631:0x0895, code lost:
    
        if (r32.beanInfo.fields == null) goto L776;
     */
    /* JADX WARN: Code restructure failed: missing block: B:633:0x089c, code lost:
    
        if (r7 >= r32.beanInfo.fields.length) goto L777;
     */
    /* JADX WARN: Code restructure failed: missing block: B:634:0x089e, code lost:
    
        r32.beanInfo.fields[r7].set(r4, r10);
     */
    /* JADX WARN: Code restructure failed: missing block: B:635:0x08a7, code lost:
    
        r7 = r7 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:636:0x08aa, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:637:0x08ab, code lost:
    
        r1 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:648:0x08e4, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:649:0x08e5, code lost:
    
        r1 = r0;
        r14 = r14;
     */
    /* JADX WARN: Code restructure failed: missing block: B:651:0x090d, code lost:
    
        throw new com.alibaba.fastjson.JSONException("create instance error, " + r2 + ", " + r32.beanInfo.creatorConstructor.toGenericString(), r1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:652:0x090e, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:653:0x090f, code lost:
    
        r1 = r0;
        r14 = r4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:690:0x09bb, code lost:
    
        throw new com.alibaba.fastjson.JSONException("syntax error, unexpect token " + com.alibaba.fastjson.parser.JSONToken.name(r12.token()));
     */
    /* JADX WARN: Removed duplicated region for block: B:247:0x0305 A[Catch: all -> 0x03eb, TryCatch #8 {all -> 0x03eb, blocks: (B:308:0x03c6, B:310:0x03d0, B:314:0x03dd, B:324:0x03f8, B:326:0x0401, B:328:0x040d, B:330:0x0413, B:332:0x041b, B:334:0x0421, B:335:0x0424, B:336:0x0430, B:339:0x0439, B:341:0x043d, B:342:0x0440, B:344:0x0444, B:345:0x0447, B:346:0x0453, B:348:0x045b, B:349:0x0461, B:351:0x0467, B:353:0x046d, B:354:0x0473, B:355:0x0479, B:356:0x047d, B:359:0x0485, B:370:0x04b5, B:371:0x04cf, B:373:0x04d2, B:386:0x050b, B:388:0x0513, B:391:0x051f, B:393:0x0527, B:395:0x052f, B:397:0x0537, B:399:0x053e, B:401:0x0549, B:406:0x055b, B:408:0x055f, B:410:0x0565, B:135:0x01dd, B:142:0x01eb, B:146:0x01f9, B:153:0x0208, B:155:0x020c, B:158:0x0215, B:163:0x021f, B:166:0x0228, B:171:0x0232, B:174:0x023b, B:177:0x0241, B:182:0x024b, B:187:0x0255, B:192:0x025f, B:194:0x0265, B:197:0x0273, B:199:0x027b, B:201:0x027f, B:204:0x028f, B:211:0x02a0, B:214:0x02aa, B:219:0x02b5, B:222:0x02bf, B:227:0x02ca, B:230:0x02d4, B:233:0x02db, B:237:0x02e7, B:239:0x02ef, B:244:0x02ff, B:247:0x0305, B:243:0x02fa, B:250:0x030c, B:252:0x0316, B:256:0x0322, B:259:0x0327, B:255:0x031d, B:262:0x032e, B:266:0x0340, B:269:0x0345, B:265:0x033b, B:272:0x034b, B:274:0x0355, B:278:0x0361, B:281:0x0366, B:277:0x035c, B:284:0x036c, B:286:0x0374, B:290:0x0380, B:293:0x0386, B:289:0x037b), top: B:725:0x03c6 }] */
    /* JADX WARN: Removed duplicated region for block: B:427:0x05b5  */
    /* JADX WARN: Removed duplicated region for block: B:429:0x05c0 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:440:0x05ef  */
    /* JADX WARN: Removed duplicated region for block: B:443:0x05f9  */
    /* JADX WARN: Removed duplicated region for block: B:478:0x0682  */
    /* JADX WARN: Removed duplicated region for block: B:501:0x06eb  */
    /* JADX WARN: Removed duplicated region for block: B:502:0x06ef A[Catch: all -> 0x09c8, TryCatch #5 {all -> 0x09c8, blocks: (B:499:0x06e3, B:502:0x06ef, B:504:0x06f5, B:487:0x06ba, B:497:0x06db), top: B:720:0x06e3 }] */
    /* JADX WARN: Removed duplicated region for block: B:641:0x08ba A[Catch: all -> 0x090e, TRY_ENTER, TryCatch #11 {all -> 0x090e, blocks: (B:626:0x088a, B:628:0x088d, B:630:0x0891, B:632:0x0897, B:634:0x089e, B:641:0x08ba, B:642:0x08c2, B:644:0x08c8, B:646:0x08da, B:650:0x08e7, B:651:0x090d), top: B:713:0x088a }] */
    /* JADX WARN: Removed duplicated region for block: B:706:0x09dc  */
    /* JADX WARN: Removed duplicated region for block: B:729:0x03bc A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected <T> T deserialze(DefaultJSONParser defaultJSONParser, Type type, Object obj, Object obj2, int i, int[] iArr) throws Throwable {
        Object obj3;
        Throwable th;
        ParseContext parseContext;
        String str;
        Object obj4;
        int[] iArr2;
        ParseContext context;
        HashMap map;
        int i2;
        int i3;
        int i4;
        boolean z;
        FieldInfo fieldInfo;
        Class<?> cls;
        FieldDeserializer fieldDeserializer;
        JSONField annotation;
        Object obj5;
        int[] iArr3;
        FieldInfo fieldInfo2;
        boolean z2;
        Throwable th2;
        int i5;
        int i6;
        ParseContext parseContext2;
        HashMap map2;
        int i7;
        int[] iArr4;
        String str2;
        Throwable th3;
        boolean z3;
        Object objTrim;
        String strScanSymbol;
        Class<?> cls2;
        ParseContext parseContext3;
        byte b;
        Object obj6;
        Object[] objArr;
        String str3;
        String str4;
        HashMap map3;
        int i8;
        char[] cArr;
        Class<?> cls3;
        if (type == JSON.class || type == JSONObject.class) {
            return (T) defaultJSONParser.parse();
        }
        JSONLexerBase jSONLexerBase = (JSONLexerBase) defaultJSONParser.lexer;
        ParserConfig config = defaultJSONParser.getConfig();
        int i9 = jSONLexerBase.token();
        ParseContext parseContext4 = null;
        if (i9 == 8) {
            jSONLexerBase.nextToken(16);
            return null;
        }
        ParseContext context2 = defaultJSONParser.getContext();
        if (obj2 != null && context2 != null) {
            context2 = context2.parent;
        }
        ParseContext parseContext5 = context2;
        try {
        } catch (Throwable th4) {
            obj3 = obj2;
            th = th4;
        }
        if (i9 == 13) {
            jSONLexerBase.nextToken(16);
            T t = obj2 == null ? (T) createInstance(defaultJSONParser, type) : (T) obj2;
            defaultJSONParser.setContext(parseContext5);
            return t;
        }
        if (i9 == 14) {
            int i10 = Feature.SupportArrayToBean.mask;
            if ((this.beanInfo.parserFeatures & i10) != 0 || jSONLexerBase.isEnabled(Feature.SupportArrayToBean) || (i & i10) != 0) {
                T t2 = (T) deserialzeArrayMapping(defaultJSONParser, type, obj, obj2);
                defaultJSONParser.setContext(parseContext5);
                return t2;
            }
        }
        if (i9 != 12 && i9 != 16) {
            if (jSONLexerBase.isBlankInput()) {
                defaultJSONParser.setContext(parseContext5);
                return null;
            }
            if (i9 == 4) {
                String strStringVal = jSONLexerBase.stringVal();
                if (strStringVal.length() == 0) {
                    jSONLexerBase.nextToken();
                    defaultJSONParser.setContext(parseContext5);
                    return null;
                }
                if (this.beanInfo.jsonType != null) {
                    for (Class<?> cls4 : this.beanInfo.jsonType.seeAlso()) {
                        if (Enum.class.isAssignableFrom(cls4)) {
                            try {
                                T t3 = (T) Enum.valueOf(cls4, strStringVal);
                                defaultJSONParser.setContext(parseContext5);
                                return t3;
                            } catch (IllegalArgumentException unused) {
                                continue;
                            }
                        }
                    }
                }
            }
            if (i9 == 14 && jSONLexerBase.getCurrent() == ']') {
                jSONLexerBase.next();
                jSONLexerBase.nextToken();
                defaultJSONParser.setContext(parseContext5);
                return null;
            }
            if (this.beanInfo.factoryMethod != null && this.beanInfo.fields.length == 1) {
                try {
                    FieldInfo fieldInfo3 = this.beanInfo.fields[0];
                    if (fieldInfo3.fieldClass == Integer.class) {
                        if (i9 == 2) {
                            int iIntValue = jSONLexerBase.intValue();
                            jSONLexerBase.nextToken();
                            T t4 = (T) createFactoryInstance(config, Integer.valueOf(iIntValue));
                            defaultJSONParser.setContext(parseContext5);
                            return t4;
                        }
                    } else if (fieldInfo3.fieldClass == String.class && i9 == 4) {
                        String strStringVal2 = jSONLexerBase.stringVal();
                        jSONLexerBase.nextToken();
                        T t5 = (T) createFactoryInstance(config, strStringVal2);
                        defaultJSONParser.setContext(parseContext5);
                        return t5;
                    }
                } catch (Exception e) {
                    throw new JSONException(e.getMessage(), e);
                }
            }
            StringBuilder sb = new StringBuilder();
            sb.append("syntax error, expect {, actual ");
            sb.append(jSONLexerBase.tokenName());
            sb.append(", pos ");
            sb.append(jSONLexerBase.pos());
            if (obj instanceof String) {
                sb.append(", fieldName ");
                sb.append(obj);
            }
            sb.append(", fastjson-version ");
            sb.append(JSON.VERSION);
            throw new JSONException(sb.toString());
        }
        try {
            if (defaultJSONParser.resolveStatus == 2) {
                defaultJSONParser.resolveStatus = 0;
            }
            str = this.beanInfo.typeKey;
            obj4 = obj2;
            iArr2 = iArr;
            context = null;
            map = null;
            i2 = 0;
            i3 = 0;
        } catch (Throwable th5) {
            th = th5;
            parseContext = parseContext5;
            obj3 = obj2;
        }
        while (true) {
            try {
                FieldDeserializer[] fieldDeserializerArr = this.sortedFieldDeserializers;
                if (i3 >= fieldDeserializerArr.length || i2 >= 16) {
                    i4 = i3;
                    z = false;
                    fieldInfo = null;
                    cls = null;
                    fieldDeserializer = null;
                    annotation = null;
                } else {
                    try {
                        FieldDeserializer fieldDeserializer2 = fieldDeserializerArr[i3];
                        FieldInfo fieldInfo4 = fieldDeserializer2.fieldInfo;
                        i4 = i3;
                        Class<?> cls5 = fieldInfo4.fieldClass;
                        annotation = fieldInfo4.getAnnotation();
                        if (annotation != null) {
                            cls3 = cls5;
                            if (fieldDeserializer2 instanceof DefaultFieldDeserializer) {
                                z = ((DefaultFieldDeserializer) fieldDeserializer2).customDeserilizer;
                                fieldInfo = fieldInfo4;
                            }
                            fieldDeserializer = fieldDeserializer2;
                            cls = cls3;
                        } else {
                            cls3 = cls5;
                        }
                        fieldInfo = fieldInfo4;
                        z = false;
                        fieldDeserializer = fieldDeserializer2;
                        cls = cls3;
                    } catch (Throwable th6) {
                        th = th6;
                        obj3 = obj4;
                        parseContext4 = context;
                        parseContext = parseContext5;
                        th = th;
                        if (parseContext4 != null) {
                        }
                        defaultJSONParser.setContext(parseContext);
                        throw th;
                    }
                }
            } catch (Throwable th7) {
                th = th7;
                obj3 = obj4;
                parseContext = parseContext5;
            }
            if (fieldDeserializer != null) {
                iArr3 = iArr2;
                try {
                    cArr = fieldInfo.name_chars;
                } catch (Throwable th8) {
                    th2 = th8;
                    obj5 = obj4;
                    th = th2;
                    parseContext4 = context;
                    parseContext = parseContext5;
                    obj3 = obj5;
                    if (parseContext4 != null) {
                    }
                    defaultJSONParser.setContext(parseContext);
                    throw th;
                }
                if (!z || !jSONLexerBase.matchField(cArr)) {
                    obj5 = obj4;
                    if (cls == Integer.TYPE || cls == Integer.class) {
                        fieldInfo2 = fieldInfo;
                        int iScanFieldInt = jSONLexerBase.scanFieldInt(cArr);
                        objTrim = (iScanFieldInt == 0 && jSONLexerBase.matchStat == 5) ? null : Integer.valueOf(iScanFieldInt);
                        if (jSONLexerBase.matchStat > 0) {
                            z2 = true;
                            z3 = true;
                            if (z2) {
                                i5 = i2;
                                cls2 = cls;
                                obj3 = obj5;
                                strScanSymbol = null;
                            } else {
                                try {
                                    strScanSymbol = jSONLexerBase.scanSymbol(defaultJSONParser.symbolTable);
                                    if (strScanSymbol == null) {
                                        i5 = i2;
                                        try {
                                            int i11 = jSONLexerBase.token();
                                            cls2 = cls;
                                            if (i11 == 13) {
                                                jSONLexerBase.nextToken(16);
                                                break;
                                            }
                                            if (i11 == 16 && jSONLexerBase.isEnabled(Feature.AllowArbitraryCommas)) {
                                                obj3 = obj5;
                                                i6 = i4;
                                                parseContext2 = context;
                                                parseContext = parseContext5;
                                                map2 = map;
                                                i7 = i5;
                                                iArr4 = iArr3;
                                                str2 = str;
                                                try {
                                                    parseContext5 = parseContext;
                                                    i3 = i6 + 1;
                                                    obj4 = obj3;
                                                    i2 = i7;
                                                    iArr2 = iArr4;
                                                    map = map2;
                                                    str = str2;
                                                    context = parseContext2;
                                                } catch (Throwable th9) {
                                                    th3 = th9;
                                                }
                                            }
                                        } catch (Throwable th10) {
                                            th2 = th10;
                                            th = th2;
                                            parseContext4 = context;
                                            parseContext = parseContext5;
                                            obj3 = obj5;
                                        }
                                    } else {
                                        i5 = i2;
                                        cls2 = cls;
                                    }
                                    if ("$ref" == strScanSymbol && parseContext5 != null) {
                                        jSONLexerBase.nextTokenWithColon(4);
                                        int i12 = jSONLexerBase.token();
                                        if (i12 != 4) {
                                            throw new JSONException("illegal ref, " + JSONToken.name(i12));
                                        }
                                        String strStringVal3 = jSONLexerBase.stringVal();
                                        if ("@".equals(strStringVal3)) {
                                            obj6 = (T) parseContext5.object;
                                        } else if (PdrUtil.FILE_PATH_ENTRY_BACK.equals(strStringVal3)) {
                                            ParseContext parseContext6 = parseContext5.parent;
                                            if (parseContext6.object != null) {
                                                obj6 = (T) parseContext6.object;
                                            } else {
                                                defaultJSONParser.addResolveTask(new DefaultJSONParser.ResolveTask(parseContext6, strStringVal3));
                                                defaultJSONParser.resolveStatus = 1;
                                                obj6 = (T) obj5;
                                            }
                                        } else if (Operators.DOLLAR_STR.equals(strStringVal3)) {
                                            ParseContext parseContext7 = parseContext5;
                                            while (parseContext7.parent != null) {
                                                parseContext7 = parseContext7.parent;
                                            }
                                            if (parseContext7.object != null) {
                                                obj6 = (T) parseContext7.object;
                                            } else {
                                                defaultJSONParser.addResolveTask(new DefaultJSONParser.ResolveTask(parseContext7, strStringVal3));
                                                defaultJSONParser.resolveStatus = 1;
                                                obj6 = (T) obj5;
                                            }
                                        } else {
                                            if (strStringVal3.indexOf(92) > 0) {
                                                StringBuilder sb2 = new StringBuilder();
                                                int i13 = 0;
                                                while (i13 < strStringVal3.length()) {
                                                    char cCharAt = strStringVal3.charAt(i13);
                                                    if (cCharAt == '\\') {
                                                        i13++;
                                                        cCharAt = strStringVal3.charAt(i13);
                                                    }
                                                    sb2.append(cCharAt);
                                                    i13++;
                                                }
                                                strStringVal3 = sb2.toString();
                                            }
                                            Object objResolveReference = defaultJSONParser.resolveReference(strStringVal3);
                                            if (objResolveReference != null) {
                                                obj6 = (T) objResolveReference;
                                            } else {
                                                defaultJSONParser.addResolveTask(new DefaultJSONParser.ResolveTask(parseContext5, strStringVal3));
                                                defaultJSONParser.resolveStatus = 1;
                                                obj6 = (T) obj5;
                                            }
                                        }
                                        jSONLexerBase.nextToken(13);
                                        if (jSONLexerBase.token() != 13) {
                                            throw new JSONException("illegal ref");
                                        }
                                        jSONLexerBase.nextToken(16);
                                        defaultJSONParser.setContext(parseContext5, obj6, obj);
                                        if (context != null) {
                                            context.object = obj6;
                                        }
                                        defaultJSONParser.setContext(parseContext5);
                                        return (T) obj6;
                                    }
                                    if ((str == null || !str.equals(strScanSymbol)) && JSON.DEFAULT_TYPE_KEY != strScanSymbol) {
                                        obj3 = obj5;
                                    } else {
                                        jSONLexerBase.nextTokenWithColon(4);
                                        if (jSONLexerBase.token() != 4) {
                                            throw new JSONException("syntax error");
                                        }
                                        String strStringVal4 = jSONLexerBase.stringVal();
                                        jSONLexerBase.nextToken(16);
                                        try {
                                            if (!strStringVal4.equals(this.beanInfo.typeName) && !defaultJSONParser.isEnabled(Feature.IgnoreAutoType)) {
                                                ObjectDeserializer seeAlso = getSeeAlso(config, this.beanInfo, strStringVal4);
                                                if (seeAlso != null) {
                                                    Class<?> clsCheckAutoType = null;
                                                    break;
                                                }
                                                Class<?> cls6 = TypeUtils.getClass(type);
                                                ParserConfig.AutoTypeCheckHandler autoTypeCheckHandler = this.autoTypeCheckHandler;
                                                Class<?> clsHandler = autoTypeCheckHandler != null ? autoTypeCheckHandler.handler(strStringVal4, cls6, jSONLexerBase.getFeatures()) : null;
                                                if (clsHandler != null || (!strStringVal4.equals("java.util.HashMap") && !strStringVal4.equals("java.util.LinkedHashMap"))) {
                                                    break;
                                                }
                                                if (jSONLexerBase.token() == 13) {
                                                    jSONLexerBase.nextToken();
                                                    break;
                                                }
                                                obj3 = obj5;
                                                i6 = i4;
                                                parseContext2 = context;
                                                parseContext = parseContext5;
                                                map2 = map;
                                                i7 = i5;
                                                iArr4 = iArr3;
                                                str2 = str;
                                                parseContext5 = parseContext;
                                                i3 = i6 + 1;
                                                obj4 = obj3;
                                                i2 = i7;
                                                iArr2 = iArr4;
                                                map = map2;
                                                str = str2;
                                                context = parseContext2;
                                            }
                                            if (jSONLexerBase.token() == 13) {
                                                jSONLexerBase.nextToken();
                                                break;
                                            }
                                            i6 = i4;
                                            parseContext2 = context;
                                            parseContext = parseContext5;
                                            map2 = map;
                                            i7 = i5;
                                            iArr4 = iArr3;
                                            str2 = str;
                                            parseContext5 = parseContext;
                                            i3 = i6 + 1;
                                            obj4 = obj3;
                                            i2 = i7;
                                            iArr2 = iArr4;
                                            map = map2;
                                            str = str2;
                                            context = parseContext2;
                                        } catch (Throwable th11) {
                                            th = th11;
                                        }
                                        obj3 = obj5;
                                    }
                                } catch (Throwable th12) {
                                    th = th12;
                                    obj3 = obj5;
                                }
                                th = th;
                                parseContext4 = context;
                            }
                            if (obj3 == null && map == null) {
                                obj3 = (T) createInstance(defaultJSONParser, type);
                                if (obj3 == null) {
                                    str4 = str;
                                    map = new HashMap(this.fieldDeserializers.length);
                                } else {
                                    str4 = str;
                                }
                                context = defaultJSONParser.setContext(parseContext5, obj3, obj);
                                if (iArr3 == null) {
                                    parseContext2 = context;
                                    map3 = map;
                                    iArr4 = new int[(this.fieldDeserializers.length / 32) + 1];
                                }
                                if (z2) {
                                    if (z3) {
                                        FieldInfo fieldInfo5 = fieldInfo2;
                                        if (obj3 == null) {
                                            map3.put(fieldInfo5.name, objTrim);
                                        } else if (objTrim == null) {
                                            Class<?> cls7 = cls2;
                                            if (cls7 != Integer.TYPE && cls7 != Long.TYPE && cls7 != Float.TYPE && cls7 != Double.TYPE && cls7 != Boolean.TYPE) {
                                                fieldDeserializer.setValue(obj3, objTrim);
                                            }
                                        } else {
                                            if (cls2 == String.class && ((i & Feature.TrimStringFieldValue.mask) != 0 || (this.beanInfo.parserFeatures & Feature.TrimStringFieldValue.mask) != 0 || (fieldInfo5.parserFeatures & Feature.TrimStringFieldValue.mask) != 0)) {
                                                objTrim = ((String) objTrim).trim();
                                            }
                                            fieldDeserializer.setValue(obj3, objTrim);
                                        }
                                        if (iArr4 != null) {
                                            int i14 = i4 / 32;
                                            iArr4[i14] = (1 << (i4 % 32)) | iArr4[i14];
                                        }
                                        if (jSONLexerBase.matchStat == 4) {
                                            map2 = map3;
                                            parseContext3 = parseContext5;
                                            b = 0;
                                            break;
                                        }
                                    } else {
                                        try {
                                            fieldDeserializer.parseField(defaultJSONParser, obj3, type, map3);
                                        } catch (Throwable th13) {
                                            th = th13;
                                            parseContext = parseContext5;
                                        }
                                    }
                                    i6 = i4;
                                    map2 = map3;
                                    parseContext3 = parseContext5;
                                    i7 = i5;
                                    str2 = str4;
                                    b = 0;
                                    i8 = 13;
                                    try {
                                        if (jSONLexerBase.token() != 16) {
                                            parseContext = parseContext3;
                                            parseContext5 = parseContext;
                                            i3 = i6 + 1;
                                            obj4 = obj3;
                                            i2 = i7;
                                            iArr2 = iArr4;
                                            map = map2;
                                            str = str2;
                                            context = parseContext2;
                                        } else {
                                            if (jSONLexerBase.token() == i8) {
                                                break;
                                            }
                                            parseContext = parseContext3;
                                            if (jSONLexerBase.token() == 18 || jSONLexerBase.token() == 1) {
                                                break;
                                            }
                                            parseContext5 = parseContext;
                                            i3 = i6 + 1;
                                            obj4 = obj3;
                                            i2 = i7;
                                            iArr2 = iArr4;
                                            map = map2;
                                            str = str2;
                                            context = parseContext2;
                                        }
                                    } catch (Throwable th14) {
                                        th3 = th14;
                                        parseContext = parseContext3;
                                    }
                                    th = th3;
                                    parseContext4 = parseContext2;
                                } else {
                                    i7 = i5;
                                    String str5 = strScanSymbol;
                                    i6 = i4;
                                    str2 = str4;
                                    map2 = map3;
                                    b = 0;
                                    i8 = 13;
                                    parseContext3 = parseContext5;
                                    if (parseField(defaultJSONParser, str5, obj3, type, map3 == null ? new HashMap(this.fieldDeserializers.length) : map3, iArr4)) {
                                        if (jSONLexerBase.token() == 17) {
                                            throw new JSONException("syntax error, unexpect token ':'");
                                        }
                                        if (jSONLexerBase.token() != 16) {
                                        }
                                        th = th3;
                                        parseContext4 = parseContext2;
                                    } else {
                                        try {
                                            if (jSONLexerBase.token() == 13) {
                                                break;
                                            }
                                            parseContext = parseContext3;
                                            parseContext5 = parseContext;
                                            i3 = i6 + 1;
                                            obj4 = obj3;
                                            i2 = i7;
                                            iArr2 = iArr4;
                                            map = map2;
                                            str = str2;
                                            context = parseContext2;
                                        } catch (Throwable th15) {
                                            th = th15;
                                            parseContext4 = parseContext2;
                                            parseContext = parseContext3;
                                        }
                                    }
                                }
                            } else {
                                str4 = str;
                            }
                            parseContext2 = context;
                            map3 = map;
                            iArr4 = iArr3;
                            if (z2) {
                            }
                        }
                    } else if (cls == Long.TYPE || cls == Long.class) {
                        fieldInfo2 = fieldInfo;
                        long jScanFieldLong = jSONLexerBase.scanFieldLong(cArr);
                        objTrim = (jScanFieldLong == 0 && jSONLexerBase.matchStat == 5) ? null : Long.valueOf(jScanFieldLong);
                        if (jSONLexerBase.matchStat > 0) {
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                                str4 = str;
                                parseContext2 = context;
                                map3 = map;
                                iArr4 = iArr3;
                                if (z2) {
                                }
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else if (cls == String.class) {
                        objTrim = jSONLexerBase.scanFieldString(cArr);
                        if (jSONLexerBase.matchStat <= 0) {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            fieldInfo2 = fieldInfo;
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                        fieldInfo2 = fieldInfo;
                        z2 = true;
                        z3 = true;
                        if (z2) {
                        }
                        if (obj3 == null) {
                        }
                    } else if (cls == Date.class && fieldInfo.format == null) {
                        objTrim = jSONLexerBase.scanFieldDate(cArr);
                        if (jSONLexerBase.matchStat > 0) {
                            fieldInfo2 = fieldInfo;
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            fieldInfo2 = fieldInfo;
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else if (cls == BigDecimal.class) {
                        objTrim = jSONLexerBase.scanFieldDecimal(cArr);
                        if (jSONLexerBase.matchStat > 0) {
                            fieldInfo2 = fieldInfo;
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            fieldInfo2 = fieldInfo;
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else if (cls == BigInteger.class) {
                        objTrim = jSONLexerBase.scanFieldBigInteger(cArr);
                        if (jSONLexerBase.matchStat > 0) {
                            fieldInfo2 = fieldInfo;
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            fieldInfo2 = fieldInfo;
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else if (cls == Boolean.TYPE || cls == Boolean.class) {
                        fieldInfo2 = fieldInfo;
                        objTrim = jSONLexerBase.matchStat == 5 ? null : Boolean.valueOf(jSONLexerBase.scanFieldBoolean(cArr));
                        if (jSONLexerBase.matchStat > 0) {
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else if (cls == Float.TYPE || cls == Float.class) {
                        fieldInfo2 = fieldInfo;
                        float fScanFieldFloat = jSONLexerBase.scanFieldFloat(cArr);
                        objTrim = (fScanFieldFloat == 0.0f && jSONLexerBase.matchStat == 5) ? null : Float.valueOf(fScanFieldFloat);
                        if (jSONLexerBase.matchStat > 0) {
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else {
                            if (jSONLexerBase.matchStat == -2) {
                                i6 = i4;
                                i7 = i2 + 1;
                                str2 = str;
                                parseContext2 = context;
                                parseContext = parseContext5;
                                map2 = map;
                                obj3 = (T) obj5;
                                iArr4 = iArr3;
                                parseContext5 = parseContext;
                                i3 = i6 + 1;
                                obj4 = obj3;
                                i2 = i7;
                                iArr2 = iArr4;
                                map = map2;
                                str = str2;
                                context = parseContext2;
                            }
                            z2 = false;
                            z3 = false;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        }
                    } else {
                        if (cls == Double.TYPE || cls == Double.class) {
                            double dScanFieldDouble = jSONLexerBase.scanFieldDouble(cArr);
                            if (dScanFieldDouble == 0.0d) {
                                fieldInfo2 = fieldInfo;
                                if (jSONLexerBase.matchStat == 5) {
                                    objTrim = null;
                                }
                                if (jSONLexerBase.matchStat <= 0) {
                                    if (jSONLexerBase.matchStat == -2) {
                                    }
                                    z2 = false;
                                    z3 = false;
                                    if (z2) {
                                    }
                                    if (obj3 == null) {
                                    }
                                }
                                z2 = true;
                                z3 = true;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            } else {
                                fieldInfo2 = fieldInfo;
                            }
                            objTrim = Double.valueOf(dScanFieldDouble);
                            if (jSONLexerBase.matchStat <= 0) {
                            }
                            z2 = true;
                            z3 = true;
                            if (z2) {
                            }
                            if (obj3 == null) {
                            }
                        } else if (cls.isEnum() && (defaultJSONParser.getConfig().getDeserializer(cls) instanceof EnumDeserializer) && (annotation == null || annotation.deserializeUsing() == Void.class)) {
                            if (fieldDeserializer instanceof DefaultFieldDeserializer) {
                                objTrim = scanEnum(jSONLexerBase, cArr, ((DefaultFieldDeserializer) fieldDeserializer).fieldValueDeserilizer);
                                if (jSONLexerBase.matchStat > 0) {
                                    z2 = true;
                                    z3 = true;
                                } else if (jSONLexerBase.matchStat != -2) {
                                    z2 = false;
                                    z3 = false;
                                }
                                fieldInfo2 = fieldInfo;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            }
                        } else if (cls == int[].class) {
                            objTrim = jSONLexerBase.scanFieldIntArray(cArr);
                            if (jSONLexerBase.matchStat > 0) {
                                fieldInfo2 = fieldInfo;
                                z2 = true;
                                z3 = true;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            } else {
                                if (jSONLexerBase.matchStat == -2) {
                                }
                                fieldInfo2 = fieldInfo;
                                z2 = false;
                                z3 = false;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            }
                        } else if (cls == float[].class) {
                            objTrim = jSONLexerBase.scanFieldFloatArray(cArr);
                            if (jSONLexerBase.matchStat > 0) {
                                fieldInfo2 = fieldInfo;
                                z2 = true;
                                z3 = true;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            } else {
                                if (jSONLexerBase.matchStat == -2) {
                                }
                                fieldInfo2 = fieldInfo;
                                z2 = false;
                                z3 = false;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            }
                        } else if (cls == float[][].class) {
                            objTrim = jSONLexerBase.scanFieldFloatArray2(cArr);
                            if (jSONLexerBase.matchStat > 0) {
                                fieldInfo2 = fieldInfo;
                                z2 = true;
                                z3 = true;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            } else {
                                if (jSONLexerBase.matchStat == -2) {
                                }
                                fieldInfo2 = fieldInfo;
                                z2 = false;
                                z3 = false;
                                if (z2) {
                                }
                                if (obj3 == null) {
                                }
                            }
                        } else if (!jSONLexerBase.matchField(cArr)) {
                            i5 = i2;
                            obj3 = obj5;
                            i6 = i4;
                            parseContext2 = context;
                            parseContext = parseContext5;
                            map2 = map;
                            i7 = i5;
                            iArr4 = iArr3;
                            str2 = str;
                            parseContext5 = parseContext;
                            i3 = i6 + 1;
                            obj4 = obj3;
                            i2 = i7;
                            iArr2 = iArr4;
                            map = map2;
                            str = str2;
                            context = parseContext2;
                        }
                        i6 = i4;
                        i7 = i2 + 1;
                        str2 = str;
                        parseContext2 = context;
                        parseContext = parseContext5;
                        map2 = map;
                        obj3 = (T) obj5;
                        iArr4 = iArr3;
                        parseContext5 = parseContext;
                        i3 = i6 + 1;
                        obj4 = obj3;
                        i2 = i7;
                        iArr2 = iArr4;
                        map = map2;
                        str = str2;
                        context = parseContext2;
                    }
                    if (parseContext4 != null) {
                        parseContext4.object = obj3;
                    }
                    defaultJSONParser.setContext(parseContext);
                    throw th;
                }
                obj5 = obj4;
                fieldInfo2 = fieldInfo;
                z2 = true;
                objTrim = null;
                z3 = false;
                if (z2) {
                }
                if (obj3 == null) {
                }
                if (parseContext4 != null) {
                }
                defaultJSONParser.setContext(parseContext);
                throw th;
            }
            obj5 = obj4;
            iArr3 = iArr2;
            fieldInfo2 = fieldInfo;
            z2 = false;
            objTrim = null;
            z3 = false;
            if (z2) {
            }
            if (obj3 == null) {
            }
            if (parseContext4 != null) {
            }
            defaultJSONParser.setContext(parseContext);
            throw th;
        }
        HashMap map4 = map2;
        context = parseContext2;
        if (obj3 != null) {
            parseContext = parseContext3;
        } else {
            if (map4 == null) {
                try {
                    T t6 = (T) createInstance(defaultJSONParser, type);
                    if (context == null) {
                        parseContext = parseContext3;
                        try {
                            context = defaultJSONParser.setContext(parseContext, t6, obj);
                        } catch (Throwable th16) {
                            th = th16;
                            obj3 = t6;
                            parseContext4 = context;
                            th = th;
                            if (parseContext4 != null) {
                            }
                            defaultJSONParser.setContext(parseContext);
                            throw th;
                        }
                    } else {
                        parseContext = parseContext3;
                    }
                    if (context != null) {
                        context.object = t6;
                    }
                    defaultJSONParser.setContext(parseContext);
                    return t6;
                } catch (Throwable th17) {
                    th = th17;
                    parseContext = parseContext3;
                    th = th;
                    parseContext4 = context;
                    if (parseContext4 != null) {
                    }
                    defaultJSONParser.setContext(parseContext);
                    throw th;
                }
            }
            parseContext = parseContext3;
            try {
                String[] strArr = this.beanInfo.creatorConstructorParameters;
                String str6 = "";
                if (strArr != null) {
                    objArr = new Object[strArr.length];
                    int i15 = 0;
                    while (i15 < strArr.length) {
                        Object objRemove = map4.remove(strArr[i15]);
                        if (objRemove == null) {
                            Type type2 = this.beanInfo.creatorConstructorParameterTypes[i15];
                            FieldInfo fieldInfo6 = this.beanInfo.fields[i15];
                            if (type2 == Byte.TYPE) {
                                objRemove = Byte.valueOf(b);
                            } else if (type2 == Short.TYPE) {
                                objRemove = Short.valueOf(b);
                            } else if (type2 == Integer.TYPE) {
                                objRemove = Integer.valueOf(b);
                            } else if (type2 == Long.TYPE) {
                                objRemove = 0L;
                            } else if (type2 == Float.TYPE) {
                                objRemove = Float.valueOf(0.0f);
                            } else if (type2 == Double.TYPE) {
                                objRemove = Double.valueOf(0.0d);
                            } else if (type2 == Boolean.TYPE) {
                                objRemove = Boolean.FALSE;
                            } else if (type2 == String.class && (fieldInfo6.parserFeatures & Feature.InitStringFieldAsEmpty.mask) != 0) {
                                objRemove = "";
                            }
                        } else {
                            if (this.beanInfo.creatorConstructorParameterTypes != null && i15 < this.beanInfo.creatorConstructorParameterTypes.length) {
                                Type type3 = this.beanInfo.creatorConstructorParameterTypes[i15];
                                if (type3 instanceof Class) {
                                    Class cls8 = (Class) type3;
                                    if (!cls8.isInstance(objRemove) && (objRemove instanceof List)) {
                                        List list = (List) objRemove;
                                        if (list.size() == 1) {
                                            if (cls8.isInstance(list.get(0))) {
                                                objRemove = list.get(0);
                                            }
                                        }
                                    }
                                }
                            }
                            objArr[i15] = objRemove;
                            i15++;
                            b = 0;
                        }
                        objArr[i15] = objRemove;
                        i15++;
                        b = 0;
                    }
                } else {
                    FieldInfo[] fieldInfoArr = this.beanInfo.fields;
                    int length = fieldInfoArr.length;
                    Object[] objArr2 = new Object[length];
                    int i16 = 0;
                    while (i16 < length) {
                        FieldInfo fieldInfo7 = fieldInfoArr[i16];
                        Object objValueOf = map4.get(fieldInfo7.name);
                        if (objValueOf == null) {
                            Type type4 = fieldInfo7.fieldType;
                            str3 = str6;
                            if (type4 == Byte.TYPE) {
                                objValueOf = (byte) 0;
                            } else if (type4 == Short.TYPE) {
                                objValueOf = (short) 0;
                            } else if (type4 == Integer.TYPE) {
                                objValueOf = 0;
                            } else if (type4 == Long.TYPE) {
                                objValueOf = 0L;
                            } else if (type4 == Float.TYPE) {
                                objValueOf = Float.valueOf(0.0f);
                            } else if (type4 == Double.TYPE) {
                                objValueOf = Double.valueOf(0.0d);
                            } else if (type4 == Boolean.TYPE) {
                                objValueOf = Boolean.FALSE;
                            } else if (type4 == String.class && (fieldInfo7.parserFeatures & Feature.InitStringFieldAsEmpty.mask) != 0) {
                                objValueOf = str3;
                            }
                        } else {
                            str3 = str6;
                        }
                        objArr2[i16] = objValueOf;
                        i16++;
                        str6 = str3;
                    }
                    objArr = objArr2;
                }
                if (this.beanInfo.creatorConstructor != null) {
                    if (this.beanInfo.f7326kotlin) {
                        int i17 = 0;
                        while (true) {
                            if (i17 >= objArr.length) {
                                break;
                            }
                            if (objArr[i17] == null && this.beanInfo.fields != null && i17 < this.beanInfo.fields.length) {
                                break;
                            }
                            i17++;
                        }
                        Object objNewInstance = this.beanInfo.creatorConstructor.newInstance(objArr);
                        if (strArr != null) {
                            for (Map.Entry<String, Object> entry : map4.entrySet()) {
                                FieldDeserializer fieldDeserializer3 = getFieldDeserializer(entry.getKey());
                                if (fieldDeserializer3 != null) {
                                    fieldDeserializer3.setValue(objNewInstance, entry.getValue());
                                }
                            }
                        }
                        obj3 = (T) objNewInstance;
                    } else {
                        Object objNewInstance2 = this.beanInfo.creatorConstructor.newInstance(objArr);
                        if (strArr != null) {
                        }
                        obj3 = (T) objNewInstance2;
                    }
                } else if (this.beanInfo.factoryMethod != null) {
                    try {
                        obj3 = (T) this.beanInfo.factoryMethod.invoke(null, objArr);
                    } catch (Exception e2) {
                        throw new JSONException("create factory method error, " + this.beanInfo.factoryMethod.toString(), e2);
                    }
                }
                if (context != null) {
                    context.object = obj3;
                }
            } catch (Throwable th18) {
                th = th18;
                th = th;
                parseContext4 = context;
                if (parseContext4 != null) {
                }
                defaultJSONParser.setContext(parseContext);
                throw th;
            }
        }
        Method method = this.beanInfo.buildMethod;
        if (method == null) {
            if (context != null) {
                context.object = obj3;
            }
            defaultJSONParser.setContext(parseContext);
            return (T) obj3;
        }
        try {
            T t7 = (T) method.invoke(obj3, new Object[0]);
            if (context != null) {
                context.object = obj3;
            }
            defaultJSONParser.setContext(parseContext);
            return t7;
        } catch (Exception e3) {
            throw new JSONException("build object error", e3);
        }
        parseContext = parseContext5;
        if (parseContext4 != null) {
        }
        defaultJSONParser.setContext(parseContext);
        throw th;
    }

    protected Enum scanEnum(JSONLexerBase jSONLexerBase, char[] cArr, ObjectDeserializer objectDeserializer) {
        EnumDeserializer enumDeserializer = objectDeserializer instanceof EnumDeserializer ? (EnumDeserializer) objectDeserializer : null;
        if (enumDeserializer == null) {
            jSONLexerBase.matchStat = -1;
            return null;
        }
        long jScanEnumSymbol = jSONLexerBase.scanEnumSymbol(cArr);
        if (jSONLexerBase.matchStat <= 0) {
            return null;
        }
        Enum enumByHashCode = enumDeserializer.getEnumByHashCode(jScanEnumSymbol);
        if (enumByHashCode == null) {
            if (jScanEnumSymbol == TypeUtils.fnv1a_64_magic_hashcode) {
                return null;
            }
            if (jSONLexerBase.isEnabled(Feature.ErrorOnEnumNotMatch)) {
                throw new JSONException("not match enum value, " + enumDeserializer.enumClass);
            }
        }
        return enumByHashCode;
    }

    public boolean parseField(DefaultJSONParser defaultJSONParser, String str, Object obj, Type type, Map<String, Object> map) {
        return parseField(defaultJSONParser, str, obj, type, map, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:111:0x020f  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0125  */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r17v3 */
    /* JADX WARN: Type inference failed for: r17v4 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean parseField(DefaultJSONParser defaultJSONParser, String str, Object obj, Type type, Map<String, Object> map, int[] iArr) {
        FieldDeserializer fieldDeserializer;
        FieldDeserializer fieldDeserializer2;
        JSONLexer jSONLexer;
        ?? r17;
        FieldDeserializer defaultFieldDeserializer;
        FieldDeserializer fieldDeserializer3;
        Field[] fieldArr;
        JSONLexer jSONLexer2 = defaultJSONParser.lexer;
        int i = Feature.DisableFieldSmartMatch.mask;
        int i2 = Feature.InitStringFieldAsEmpty.mask;
        if (jSONLexer2.isEnabled(i) || (i & this.beanInfo.parserFeatures) != 0) {
            fieldDeserializer = getFieldDeserializer(str);
        } else if (jSONLexer2.isEnabled(i2) || (this.beanInfo.parserFeatures & i2) != 0) {
            fieldDeserializer = smartMatch(str);
        } else {
            fieldDeserializer = smartMatch(str, iArr);
        }
        int i3 = Feature.SupportNonPublicField.mask;
        if (fieldDeserializer == null && (jSONLexer2.isEnabled(i3) || (i3 & this.beanInfo.parserFeatures) != 0)) {
            if (this.extraFieldDeserializers == null) {
                ConcurrentHashMap concurrentHashMap = new ConcurrentHashMap(1, 0.75f, 1);
                for (Class<?> superclass = this.clazz; superclass != null && superclass != Object.class; superclass = superclass.getSuperclass()) {
                    Field[] declaredFields = superclass.getDeclaredFields();
                    int length = declaredFields.length;
                    int i4 = 0;
                    while (i4 < length) {
                        Field field = declaredFields[i4];
                        String name = field.getName();
                        if (getFieldDeserializer(name) != null) {
                            fieldDeserializer3 = fieldDeserializer;
                            fieldArr = declaredFields;
                        } else {
                            int modifiers = field.getModifiers();
                            if ((modifiers & 16) == 0 && (modifiers & 8) == 0) {
                                fieldDeserializer3 = fieldDeserializer;
                                JSONField jSONField = (JSONField) TypeUtils.getAnnotation(field, JSONField.class);
                                if (jSONField != null) {
                                    String strName = jSONField.name();
                                    fieldArr = declaredFields;
                                    if (!"".equals(strName)) {
                                        name = strName;
                                    }
                                } else {
                                    fieldArr = declaredFields;
                                }
                                concurrentHashMap.put(name, field);
                            }
                        }
                        i4++;
                        fieldDeserializer = fieldDeserializer3;
                        declaredFields = fieldArr;
                    }
                }
                fieldDeserializer2 = fieldDeserializer;
                this.extraFieldDeserializers = concurrentHashMap;
            } else {
                fieldDeserializer2 = fieldDeserializer;
            }
            Object obj2 = this.extraFieldDeserializers.get(str);
            if (obj2 != null) {
                if (obj2 instanceof FieldDeserializer) {
                    defaultFieldDeserializer = (FieldDeserializer) obj2;
                    jSONLexer = jSONLexer2;
                    r17 = 1;
                } else {
                    Field field2 = (Field) obj2;
                    field2.setAccessible(true);
                    r17 = 1;
                    jSONLexer = jSONLexer2;
                    defaultFieldDeserializer = new DefaultFieldDeserializer(defaultJSONParser.getConfig(), this.clazz, new FieldInfo(str, field2.getDeclaringClass(), field2.getType(), field2.getGenericType(), field2, 0, 0, 0));
                    this.extraFieldDeserializers.put(str, defaultFieldDeserializer);
                }
            }
            if (defaultFieldDeserializer != null) {
                if (!jSONLexer.isEnabled(Feature.IgnoreNotMatch)) {
                    throw new JSONException("setter not found, class " + this.clazz.getName() + ", property " + str);
                }
                int i5 = 0;
                int i6 = -1;
                while (true) {
                    FieldDeserializer[] fieldDeserializerArr = this.sortedFieldDeserializers;
                    if (i5 >= fieldDeserializerArr.length) {
                        break;
                    }
                    FieldDeserializer fieldDeserializer4 = fieldDeserializerArr[i5];
                    FieldInfo fieldInfo = fieldDeserializer4.fieldInfo;
                    if (fieldInfo.unwrapped && (fieldDeserializer4 instanceof DefaultFieldDeserializer)) {
                        if (fieldInfo.field != null) {
                            DefaultFieldDeserializer defaultFieldDeserializer2 = (DefaultFieldDeserializer) fieldDeserializer4;
                            ObjectDeserializer fieldValueDeserilizer = defaultFieldDeserializer2.getFieldValueDeserilizer(defaultJSONParser.getConfig());
                            if (fieldValueDeserilizer instanceof JavaBeanDeserializer) {
                                FieldDeserializer fieldDeserializer5 = ((JavaBeanDeserializer) fieldValueDeserilizer).getFieldDeserializer(str);
                                if (fieldDeserializer5 != null) {
                                    try {
                                        Object objCreateInstance = fieldInfo.field.get(obj);
                                        if (objCreateInstance == null) {
                                            objCreateInstance = ((JavaBeanDeserializer) fieldValueDeserilizer).createInstance(defaultJSONParser, fieldInfo.fieldType);
                                            fieldDeserializer4.setValue(obj, objCreateInstance);
                                        }
                                        jSONLexer.nextTokenWithColon(defaultFieldDeserializer2.getFastMatchToken());
                                        fieldDeserializer5.parseField(defaultJSONParser, objCreateInstance, type, map);
                                        i6 = i5;
                                    } catch (Exception e) {
                                        throw new JSONException("parse unwrapped field error.", e);
                                    }
                                } else {
                                    continue;
                                }
                            } else if (fieldValueDeserilizer instanceof MapDeserializer) {
                                MapDeserializer mapDeserializer = (MapDeserializer) fieldValueDeserilizer;
                                try {
                                    Map<Object, Object> mapCreateMap = (Map) fieldInfo.field.get(obj);
                                    if (mapCreateMap == null) {
                                        mapCreateMap = mapDeserializer.createMap(fieldInfo.fieldType);
                                        fieldDeserializer4.setValue(obj, mapCreateMap);
                                    }
                                    jSONLexer.nextTokenWithColon();
                                    mapCreateMap.put(str, defaultJSONParser.parse(str));
                                    i6 = i5;
                                } catch (Exception e2) {
                                    throw new JSONException("parse unwrapped field error.", e2);
                                }
                            } else {
                                continue;
                            }
                        } else if (fieldInfo.method.getParameterTypes().length == 2) {
                            jSONLexer.nextTokenWithColon();
                            Object obj3 = defaultJSONParser.parse(str);
                            try {
                                Method method = fieldInfo.method;
                                Object[] objArr = new Object[2];
                                objArr[0] = str;
                                objArr[r17] = obj3;
                                method.invoke(obj, objArr);
                                i6 = i5;
                            } catch (Exception e3) {
                                throw new JSONException("parse unwrapped field error.", e3);
                            }
                        } else {
                            continue;
                        }
                    }
                    i5++;
                }
                if (i6 == -1) {
                    defaultJSONParser.parseExtra(obj, str);
                    return false;
                }
                if (iArr != null) {
                    int i7 = i6 / 32;
                    iArr[i7] = iArr[i7] | (r17 << (i6 % 32));
                }
                return r17;
            }
            JSONLexer jSONLexer3 = jSONLexer;
            int i8 = 0;
            while (true) {
                FieldDeserializer[] fieldDeserializerArr2 = this.sortedFieldDeserializers;
                if (i8 >= fieldDeserializerArr2.length) {
                    i8 = -1;
                    break;
                }
                if (fieldDeserializerArr2[i8] == defaultFieldDeserializer) {
                    break;
                }
                i8++;
            }
            if (i8 != -1 && iArr != null && str.startsWith("_") && isSetFlag(i8, iArr)) {
                defaultJSONParser.parseExtra(obj, str);
                return false;
            }
            jSONLexer3.nextTokenWithColon(defaultFieldDeserializer.getFastMatchToken());
            defaultFieldDeserializer.parseField(defaultJSONParser, obj, type, map);
            if (iArr != null) {
                int i9 = i8 / 32;
                iArr[i9] = iArr[i9] | (r17 << (i8 % 32));
            }
            return r17;
        }
        fieldDeserializer2 = fieldDeserializer;
        jSONLexer = jSONLexer2;
        r17 = 1;
        defaultFieldDeserializer = fieldDeserializer2;
        if (defaultFieldDeserializer != null) {
        }
    }

    public FieldDeserializer smartMatch(String str) {
        return smartMatch(str, null);
    }

    public FieldDeserializer smartMatch(String str, int[] iArr) {
        boolean zStartsWith;
        if (str == null) {
            return null;
        }
        FieldDeserializer fieldDeserializer = getFieldDeserializer(str, iArr);
        if (fieldDeserializer == null) {
            int i = 0;
            if (this.smartMatchHashArray == null) {
                long[] jArr = new long[this.sortedFieldDeserializers.length];
                int i2 = 0;
                while (true) {
                    FieldDeserializer[] fieldDeserializerArr = this.sortedFieldDeserializers;
                    if (i2 >= fieldDeserializerArr.length) {
                        break;
                    }
                    jArr[i2] = fieldDeserializerArr[i2].fieldInfo.nameHashCode;
                    i2++;
                }
                Arrays.sort(jArr);
                this.smartMatchHashArray = jArr;
            }
            int iBinarySearch = Arrays.binarySearch(this.smartMatchHashArray, TypeUtils.fnv1a_64_lower(str));
            if (iBinarySearch < 0) {
                iBinarySearch = Arrays.binarySearch(this.smartMatchHashArray, TypeUtils.fnv1a_64_extract(str));
            }
            if (iBinarySearch < 0) {
                zStartsWith = str.startsWith("is");
                if (zStartsWith) {
                    iBinarySearch = Arrays.binarySearch(this.smartMatchHashArray, TypeUtils.fnv1a_64_extract(str.substring(2)));
                }
            } else {
                zStartsWith = false;
            }
            if (iBinarySearch >= 0) {
                if (this.smartMatchHashArrayMapping == null) {
                    short[] sArr = new short[this.smartMatchHashArray.length];
                    Arrays.fill(sArr, (short) -1);
                    while (true) {
                        FieldDeserializer[] fieldDeserializerArr2 = this.sortedFieldDeserializers;
                        if (i >= fieldDeserializerArr2.length) {
                            break;
                        }
                        int iBinarySearch2 = Arrays.binarySearch(this.smartMatchHashArray, fieldDeserializerArr2[i].fieldInfo.nameHashCode);
                        if (iBinarySearch2 >= 0) {
                            sArr[iBinarySearch2] = (short) i;
                        }
                        i++;
                    }
                    this.smartMatchHashArrayMapping = sArr;
                }
                short s = this.smartMatchHashArrayMapping[iBinarySearch];
                if (s != -1 && !isSetFlag(s, iArr)) {
                    fieldDeserializer = this.sortedFieldDeserializers[s];
                }
            }
            if (fieldDeserializer != null) {
                FieldInfo fieldInfo = fieldDeserializer.fieldInfo;
                if ((fieldInfo.parserFeatures & Feature.DisableFieldSmartMatch.mask) != 0) {
                    return null;
                }
                Class<?> cls = fieldInfo.fieldClass;
                if (zStartsWith && cls != Boolean.TYPE && cls != Boolean.class) {
                    return null;
                }
            }
        }
        return fieldDeserializer;
    }

    private Object createFactoryInstance(ParserConfig parserConfig, Object obj) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        return this.beanInfo.factoryMethod.invoke(null, obj);
    }

    /* JADX WARN: Removed duplicated region for block: B:188:0x02cd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x006e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object createInstance(Map<String, Object> map, ParserConfig parserConfig) throws IllegalAccessException, IllegalArgumentException, InvocationTargetException {
        Object objNewInstance;
        Integer num;
        Object objCast;
        float f;
        double d;
        if (this.beanInfo.creatorConstructor == null && this.beanInfo.factoryMethod == null) {
            Object objCreateInstance = createInstance((DefaultJSONParser) null, this.clazz);
            for (Map.Entry<String, Object> entry : map.entrySet()) {
                String key = entry.getKey();
                Object value = entry.getValue();
                FieldDeserializer fieldDeserializerSmartMatch = smartMatch(key);
                if (fieldDeserializerSmartMatch != null) {
                    FieldInfo fieldInfo = fieldDeserializerSmartMatch.fieldInfo;
                    Field field = fieldDeserializerSmartMatch.fieldInfo.field;
                    Type type = fieldInfo.fieldType;
                    Class<?> cls = fieldInfo.fieldClass;
                    JSONField annotation = fieldInfo.getAnnotation();
                    if (fieldInfo.declaringClass != null && (!cls.isInstance(value) || (annotation != null && annotation.deserializeUsing() != Void.class))) {
                        if (value instanceof String) {
                            String jSONString = (String) value;
                            if (!JSONValidator.from(jSONString).validate()) {
                                jSONString = JSON.toJSONString(value);
                            }
                            fieldDeserializerSmartMatch.parseField(new DefaultJSONParser(jSONString), objCreateInstance, type, null);
                        }
                    } else {
                        if (field != null && fieldInfo.method == null) {
                            Class<?> type2 = field.getType();
                            if (type2 == Boolean.TYPE) {
                                if (value == Boolean.FALSE) {
                                    field.setBoolean(objCreateInstance, false);
                                } else if (value == Boolean.TRUE) {
                                    field.setBoolean(objCreateInstance, true);
                                }
                            } else if (type2 == Integer.TYPE) {
                                if (value instanceof Number) {
                                    field.setInt(objCreateInstance, ((Number) value).intValue());
                                }
                            } else if (type2 == Long.TYPE) {
                                if (value instanceof Number) {
                                    field.setLong(objCreateInstance, ((Number) value).longValue());
                                }
                            } else if (type2 == Float.TYPE) {
                                if (value instanceof Number) {
                                    field.setFloat(objCreateInstance, ((Number) value).floatValue());
                                } else if (value instanceof String) {
                                    String str = (String) value;
                                    if (str.length() <= 10) {
                                        f = TypeUtils.parseFloat(str);
                                    } else {
                                        f = Float.parseFloat(str);
                                    }
                                    field.setFloat(objCreateInstance, f);
                                }
                            } else if (type2 == Double.TYPE) {
                                if (value instanceof Number) {
                                    field.setDouble(objCreateInstance, ((Number) value).doubleValue());
                                } else if (value instanceof String) {
                                    String str2 = (String) value;
                                    if (str2.length() <= 10) {
                                        d = TypeUtils.parseDouble(str2);
                                    } else {
                                        d = Double.parseDouble(str2);
                                    }
                                    field.setDouble(objCreateInstance, d);
                                }
                            } else if (value != null && type == value.getClass()) {
                                field.set(objCreateInstance, value);
                            }
                        }
                        String str3 = fieldInfo.format;
                        if (str3 != null && type == Date.class) {
                            objCast = TypeUtils.castToDate(value, str3);
                        } else if (str3 != null && (type instanceof Class) && ((Class) type).getName().equals("java.time.LocalDateTime")) {
                            objCast = Jdk8DateCodec.castToLocalDateTime(value, str3);
                        } else if (type instanceof ParameterizedType) {
                            objCast = TypeUtils.cast(value, (ParameterizedType) type, parserConfig);
                        } else {
                            objCast = TypeUtils.cast(value, type, parserConfig);
                        }
                        fieldDeserializerSmartMatch.setValue(objCreateInstance, objCast);
                    }
                }
            }
            if (this.beanInfo.buildMethod == null) {
                return objCreateInstance;
            }
            try {
                return this.beanInfo.buildMethod.invoke(objCreateInstance, new Object[0]);
            } catch (Exception e) {
                throw new JSONException("build object error", e);
            }
        }
        FieldInfo[] fieldInfoArr = this.beanInfo.fields;
        int length = fieldInfoArr.length;
        Object[] objArr = new Object[length];
        HashMap map2 = null;
        for (int i = 0; i < length; i++) {
            FieldInfo fieldInfo2 = fieldInfoArr[i];
            Object objValueOf = map.get(fieldInfo2.name);
            if (objValueOf == null) {
                Class<?> cls2 = fieldInfo2.fieldClass;
                if (cls2 == Integer.TYPE) {
                    objValueOf = 0;
                } else if (cls2 == Long.TYPE) {
                    objValueOf = 0L;
                } else if (cls2 == Short.TYPE) {
                    objValueOf = (short) 0;
                } else if (cls2 == Byte.TYPE) {
                    objValueOf = (byte) 0;
                } else if (cls2 == Float.TYPE) {
                    objValueOf = Float.valueOf(0.0f);
                } else if (cls2 == Double.TYPE) {
                    objValueOf = Double.valueOf(0.0d);
                } else if (cls2 == Character.TYPE) {
                    objValueOf = '0';
                } else if (cls2 == Boolean.TYPE) {
                    objValueOf = false;
                }
                if (map2 == null) {
                    map2 = new HashMap();
                }
                map2.put(fieldInfo2.name, Integer.valueOf(i));
            }
            objArr[i] = objValueOf;
        }
        if (map2 != null) {
            for (Map.Entry<String, Object> entry2 : map.entrySet()) {
                String key2 = entry2.getKey();
                Object value2 = entry2.getValue();
                FieldDeserializer fieldDeserializerSmartMatch2 = smartMatch(key2);
                if (fieldDeserializerSmartMatch2 != null && (num = (Integer) map2.get(fieldDeserializerSmartMatch2.fieldInfo.name)) != null) {
                    objArr[num.intValue()] = value2;
                }
            }
        }
        if (this.beanInfo.creatorConstructor != null) {
            if (this.beanInfo.f7326kotlin) {
                boolean z = false;
                for (int i2 = 0; i2 < length; i2++) {
                    Object obj = objArr[i2];
                    if (obj == null) {
                        if (this.beanInfo.fields != null && i2 < this.beanInfo.fields.length && this.beanInfo.fields[i2].fieldClass == String.class) {
                            z = true;
                        }
                    } else if (obj.getClass() != this.beanInfo.fields[i2].fieldClass) {
                        objArr[i2] = TypeUtils.cast(obj, (Class) this.beanInfo.fields[i2].fieldClass, parserConfig);
                    }
                }
                if (z && this.beanInfo.kotlinDefaultConstructor != null) {
                    try {
                        objNewInstance = this.beanInfo.kotlinDefaultConstructor.newInstance(new Object[0]);
                        for (int i3 = 0; i3 < length; i3++) {
                            Object obj2 = objArr[i3];
                            if (obj2 != null && this.beanInfo.fields != null && i3 < this.beanInfo.fields.length) {
                                this.beanInfo.fields[i3].set(objNewInstance, obj2);
                            }
                        }
                    } catch (Exception e2) {
                        throw new JSONException("create instance error, " + this.beanInfo.creatorConstructor.toGenericString(), e2);
                    }
                } else {
                    try {
                        objNewInstance = this.beanInfo.creatorConstructor.newInstance(objArr);
                    } catch (Exception e3) {
                        throw new JSONException("create instance error, " + this.beanInfo.creatorConstructor.toGenericString(), e3);
                    }
                }
            }
            return objNewInstance;
        }
        if (this.beanInfo.factoryMethod == null) {
            return null;
        }
        try {
            return this.beanInfo.factoryMethod.invoke(null, objArr);
        } catch (Exception e4) {
            throw new JSONException("create factory method error, " + this.beanInfo.factoryMethod.toString(), e4);
        }
    }

    public Type getFieldType(int i) {
        return this.sortedFieldDeserializers[i].fieldInfo.fieldType;
    }

    protected Object parseRest(DefaultJSONParser defaultJSONParser, Type type, Object obj, Object obj2, int i) {
        return parseRest(defaultJSONParser, type, obj, obj2, i, new int[0]);
    }

    protected Object parseRest(DefaultJSONParser defaultJSONParser, Type type, Object obj, Object obj2, int i, int[] iArr) {
        return deserialze(defaultJSONParser, type, obj, obj2, i, iArr);
    }

    protected static JavaBeanDeserializer getSeeAlso(ParserConfig parserConfig, JavaBeanInfo javaBeanInfo, String str) {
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

    protected static void parseArray(Collection collection, ObjectDeserializer objectDeserializer, DefaultJSONParser defaultJSONParser, Type type, Object obj) {
        JSONLexerBase jSONLexerBase = (JSONLexerBase) defaultJSONParser.lexer;
        int i = jSONLexerBase.token();
        if (i == 8) {
            jSONLexerBase.nextToken(16);
            jSONLexerBase.token();
            return;
        }
        if (i != 14) {
            defaultJSONParser.throwException(i);
        }
        if (jSONLexerBase.getCurrent() == '[') {
            jSONLexerBase.next();
            jSONLexerBase.setToken(14);
        } else {
            jSONLexerBase.nextToken(14);
        }
        if (jSONLexerBase.token() == 15) {
            jSONLexerBase.nextToken();
            return;
        }
        int i2 = 0;
        while (true) {
            collection.add(objectDeserializer.deserialze(defaultJSONParser, type, Integer.valueOf(i2)));
            i2++;
            if (jSONLexerBase.token() != 16) {
                break;
            }
            if (jSONLexerBase.getCurrent() == '[') {
                jSONLexerBase.next();
                jSONLexerBase.setToken(14);
            } else {
                jSONLexerBase.nextToken(14);
            }
        }
        int i3 = jSONLexerBase.token();
        if (i3 != 15) {
            defaultJSONParser.throwException(i3);
        }
        if (jSONLexerBase.getCurrent() == ',') {
            jSONLexerBase.next();
            jSONLexerBase.setToken(16);
        } else {
            jSONLexerBase.nextToken(16);
        }
    }
}
