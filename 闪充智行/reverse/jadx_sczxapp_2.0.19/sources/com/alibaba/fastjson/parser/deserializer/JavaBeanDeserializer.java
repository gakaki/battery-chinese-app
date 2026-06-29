package com.alibaba.fastjson.parser.deserializer;

import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.parser.DefaultJSONParser;
import com.alibaba.fastjson.parser.Feature;
import com.alibaba.fastjson.parser.JSONLexer;
import com.alibaba.fastjson.parser.JSONLexerBase;
import com.alibaba.fastjson.parser.ParseContext;
import com.alibaba.fastjson.parser.ParserConfig;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.JavaBeanInfo;
import com.alibaba.fastjson.util.TypeUtils;
import com.taobao.weex.el.parse.Operators;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Proxy;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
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
            if (((1 << (i % 32)) & iArr[i2]) != 0) {
                return true;
            }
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
                objNewInstance = constructor.newInstance(null);
            } else {
                objNewInstance = this.beanInfo.factoryMethod.invoke(null, null);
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
            char c2 = i == length + (-1) ? Operators.ARRAY_END : Operators.ARRAY_SEPRATOR;
            FieldDeserializer fieldDeserializer = this.sortedFieldDeserializers[i];
            Class<?> cls = fieldDeserializer.fieldInfo.fieldClass;
            if (cls == Integer.TYPE) {
                fieldDeserializer.setValue((Object) t, jSONLexer.scanInt(c2));
            } else if (cls == String.class) {
                fieldDeserializer.setValue((Object) t, jSONLexer.scanString(c2));
            } else if (cls == Long.TYPE) {
                fieldDeserializer.setValue(t, jSONLexer.scanLong(c2));
            } else if (cls.isEnum()) {
                char current = jSONLexer.getCurrent();
                if (current == '\"' || current == 'n') {
                    enumScanEnum = jSONLexer.scanEnum(cls, defaultJSONParser.getSymbolTable(), c2);
                } else if (current >= '0' && current <= '9') {
                    enumScanEnum = ((EnumDeserializer) ((DefaultFieldDeserializer) fieldDeserializer).getFieldValueDeserilizer(defaultJSONParser.getConfig())).valueOf(jSONLexer.scanInt(c2));
                } else {
                    enumScanEnum = scanEnum(jSONLexer, c2);
                }
                fieldDeserializer.setValue(t, enumScanEnum);
            } else if (cls == Boolean.TYPE) {
                fieldDeserializer.setValue(t, jSONLexer.scanBoolean(c2));
            } else if (cls == Float.TYPE) {
                fieldDeserializer.setValue(t, Float.valueOf(jSONLexer.scanFloat(c2)));
            } else if (cls == Double.TYPE) {
                fieldDeserializer.setValue(t, Double.valueOf(jSONLexer.scanDouble(c2)));
            } else if (cls == Date.class && jSONLexer.getCurrent() == '1') {
                fieldDeserializer.setValue(t, new Date(jSONLexer.scanLong(c2)));
            } else if (cls == BigDecimal.class) {
                fieldDeserializer.setValue(t, jSONLexer.scanDecimal(c2));
            } else {
                jSONLexer.nextToken(14);
                fieldDeserializer.setValue(t, defaultJSONParser.parseObject(fieldDeserializer.fieldInfo.fieldType, fieldDeserializer.fieldInfo.name));
                if (jSONLexer.token() == 15) {
                    break;
                }
                check(jSONLexer, c2 == ']' ? 15 : 16);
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

    protected Enum<?> scanEnum(JSONLexer jSONLexer, char c2) {
        throw new JSONException("illegal enum. " + jSONLexer.info());
    }

    /* JADX WARN: Code restructure failed: missing block: B:277:0x036c, code lost:
    
        if (r8.matchStat == (-2)) goto L278;
     */
    /* JADX WARN: Code restructure failed: missing block: B:373:0x04fd, code lost:
    
        if (r10 != null) goto L375;
     */
    /* JADX WARN: Code restructure failed: missing block: B:374:0x04ff, code lost:
    
        r11 = r9.checkAutoType(r4, r6, r8.getFeatures());
     */
    /* JADX WARN: Code restructure failed: missing block: B:375:0x0509, code lost:
    
        r11 = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:376:0x050a, code lost:
    
        r6 = r2.getConfig().getDeserializer(r11);
        r11 = r11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:378:0x0515, code lost:
    
        r0 = (T) r6.deserialze(r2, r11, r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:379:0x051b, code lost:
    
        if ((r6 instanceof com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer) == false) goto L385;
     */
    /* JADX WARN: Code restructure failed: missing block: B:380:0x051d, code lost:
    
        r6 = (com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer) r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:381:0x051f, code lost:
    
        if (r14 == null) goto L385;
     */
    /* JADX WARN: Code restructure failed: missing block: B:382:0x0521, code lost:
    
        r5 = r6.getFieldDeserializer(r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:383:0x0525, code lost:
    
        if (r5 == null) goto L385;
     */
    /* JADX WARN: Code restructure failed: missing block: B:384:0x0527, code lost:
    
        r5.setValue((java.lang.Object) r0, r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:385:0x052a, code lost:
    
        if (r7 == null) goto L387;
     */
    /* JADX WARN: Code restructure failed: missing block: B:386:0x052c, code lost:
    
        r7.object = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:387:0x052e, code lost:
    
        r2.setContext(r12);
     */
    /* JADX WARN: Code restructure failed: missing block: B:388:0x0531, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:392:0x053d, code lost:
    
        r15 = r18;
        r7 = r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:638:0x08fc, code lost:
    
        throw new com.alibaba.fastjson.JSONException("syntax error, unexpect token " + com.alibaba.fastjson.parser.JSONToken.name(r8.token()));
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:114:0x01b8 A[Catch: all -> 0x0376, TryCatch #12 {all -> 0x0376, blocks: (B:104:0x018c, B:106:0x0198, B:108:0x019e, B:114:0x01b8, B:116:0x01be, B:286:0x0383, B:288:0x038d, B:290:0x0399, B:475:0x0667, B:477:0x066d, B:482:0x0679, B:485:0x0681, B:486:0x0685, B:488:0x0688, B:490:0x0690, B:492:0x06a0, B:531:0x072b, B:493:0x06a8, B:495:0x06ae, B:496:0x06b4, B:498:0x06b8, B:499:0x06be, B:501:0x06c2, B:502:0x06c7, B:504:0x06cb, B:505:0x06d0, B:507:0x06d4, B:508:0x06d9, B:510:0x06dd, B:513:0x06e4, B:516:0x06ef, B:518:0x06f5, B:520:0x06fc, B:522:0x0706, B:524:0x070e, B:526:0x0712, B:528:0x071c, B:530:0x0727, B:565:0x079f, B:567:0x07a7, B:570:0x07ae, B:572:0x07b1, B:574:0x07b5, B:576:0x07bb, B:578:0x07c2, B:580:0x07ce, B:582:0x07d4, B:583:0x07df, B:585:0x07e2, B:587:0x07e6, B:589:0x07ec, B:591:0x07f3, B:592:0x07fc, B:597:0x080f, B:598:0x0817, B:600:0x081d, B:602:0x082f, B:614:0x0892, B:604:0x0838, B:605:0x085e, B:593:0x07ff, B:594:0x0804, B:606:0x085f, B:608:0x0865, B:611:0x0871, B:612:0x088f, B:532:0x0731, B:534:0x073b, B:536:0x0745, B:538:0x074b, B:563:0x0799, B:539:0x0752, B:541:0x0758, B:542:0x075d, B:544:0x0761, B:545:0x0766, B:547:0x076a, B:548:0x076f, B:550:0x0773, B:551:0x0778, B:553:0x077c, B:554:0x0781, B:556:0x0785, B:559:0x078c, B:615:0x0894, B:622:0x08a3, B:628:0x08b0, B:629:0x08b7, B:293:0x03a4, B:300:0x03b8, B:302:0x03c2, B:304:0x03ce, B:336:0x0455, B:338:0x045e, B:343:0x046e, B:344:0x0475, B:306:0x03d4, B:308:0x03dc, B:310:0x03e2, B:311:0x03e5, B:312:0x03f1, B:315:0x03fa, B:317:0x03fe, B:318:0x0401, B:320:0x0405, B:321:0x0408, B:322:0x0414, B:324:0x041c, B:325:0x0422, B:327:0x0428, B:329:0x042e, B:330:0x0434, B:331:0x043c, B:332:0x0440, B:335:0x0448, B:345:0x0476, B:346:0x0490, B:348:0x0493, B:352:0x049d, B:354:0x04a7, B:356:0x04ba, B:359:0x04c4, B:361:0x04cc, B:363:0x04d4, B:366:0x04e1, B:368:0x04e9, B:370:0x04f1, B:372:0x04f9, B:374:0x04ff, B:376:0x050a, B:378:0x0515, B:380:0x051d, B:382:0x0521, B:384:0x0527, B:389:0x0532, B:391:0x053a, B:395:0x054d, B:396:0x0554, B:350:0x0499, B:120:0x01cd, B:125:0x01dc, B:132:0x01ea, B:135:0x01f6, B:278:0x036e, B:140:0x0200, B:142:0x0204, B:145:0x020d, B:150:0x0217, B:153:0x0220, B:158:0x022a, B:161:0x0233, B:164:0x0239, B:169:0x0243, B:174:0x024d, B:179:0x0257, B:181:0x025d, B:184:0x026b, B:186:0x0273, B:188:0x0277, B:191:0x0286, B:196:0x0291, B:199:0x029b, B:204:0x02a6, B:207:0x02b0, B:212:0x02bb, B:215:0x02c5, B:218:0x02cc, B:221:0x02d4, B:223:0x02dc, B:227:0x02e8, B:230:0x02ee, B:226:0x02e4, B:233:0x02f5, B:235:0x02fd, B:239:0x0309, B:242:0x030f, B:238:0x0305, B:245:0x0315, B:249:0x0325, B:252:0x032b, B:248:0x0321, B:255:0x0331, B:257:0x0339, B:261:0x0345, B:264:0x034b, B:260:0x0341, B:267:0x0351, B:269:0x0357, B:273:0x0363, B:276:0x0369, B:272:0x035f), top: B:674:0x018c, inners: #0, #1, #5 }] */
    /* JADX WARN: Removed duplicated region for block: B:281:0x0379  */
    /* JADX WARN: Removed duplicated region for block: B:286:0x0383 A[Catch: all -> 0x0376, TryCatch #12 {all -> 0x0376, blocks: (B:104:0x018c, B:106:0x0198, B:108:0x019e, B:114:0x01b8, B:116:0x01be, B:286:0x0383, B:288:0x038d, B:290:0x0399, B:475:0x0667, B:477:0x066d, B:482:0x0679, B:485:0x0681, B:486:0x0685, B:488:0x0688, B:490:0x0690, B:492:0x06a0, B:531:0x072b, B:493:0x06a8, B:495:0x06ae, B:496:0x06b4, B:498:0x06b8, B:499:0x06be, B:501:0x06c2, B:502:0x06c7, B:504:0x06cb, B:505:0x06d0, B:507:0x06d4, B:508:0x06d9, B:510:0x06dd, B:513:0x06e4, B:516:0x06ef, B:518:0x06f5, B:520:0x06fc, B:522:0x0706, B:524:0x070e, B:526:0x0712, B:528:0x071c, B:530:0x0727, B:565:0x079f, B:567:0x07a7, B:570:0x07ae, B:572:0x07b1, B:574:0x07b5, B:576:0x07bb, B:578:0x07c2, B:580:0x07ce, B:582:0x07d4, B:583:0x07df, B:585:0x07e2, B:587:0x07e6, B:589:0x07ec, B:591:0x07f3, B:592:0x07fc, B:597:0x080f, B:598:0x0817, B:600:0x081d, B:602:0x082f, B:614:0x0892, B:604:0x0838, B:605:0x085e, B:593:0x07ff, B:594:0x0804, B:606:0x085f, B:608:0x0865, B:611:0x0871, B:612:0x088f, B:532:0x0731, B:534:0x073b, B:536:0x0745, B:538:0x074b, B:563:0x0799, B:539:0x0752, B:541:0x0758, B:542:0x075d, B:544:0x0761, B:545:0x0766, B:547:0x076a, B:548:0x076f, B:550:0x0773, B:551:0x0778, B:553:0x077c, B:554:0x0781, B:556:0x0785, B:559:0x078c, B:615:0x0894, B:622:0x08a3, B:628:0x08b0, B:629:0x08b7, B:293:0x03a4, B:300:0x03b8, B:302:0x03c2, B:304:0x03ce, B:336:0x0455, B:338:0x045e, B:343:0x046e, B:344:0x0475, B:306:0x03d4, B:308:0x03dc, B:310:0x03e2, B:311:0x03e5, B:312:0x03f1, B:315:0x03fa, B:317:0x03fe, B:318:0x0401, B:320:0x0405, B:321:0x0408, B:322:0x0414, B:324:0x041c, B:325:0x0422, B:327:0x0428, B:329:0x042e, B:330:0x0434, B:331:0x043c, B:332:0x0440, B:335:0x0448, B:345:0x0476, B:346:0x0490, B:348:0x0493, B:352:0x049d, B:354:0x04a7, B:356:0x04ba, B:359:0x04c4, B:361:0x04cc, B:363:0x04d4, B:366:0x04e1, B:368:0x04e9, B:370:0x04f1, B:372:0x04f9, B:374:0x04ff, B:376:0x050a, B:378:0x0515, B:380:0x051d, B:382:0x0521, B:384:0x0527, B:389:0x0532, B:391:0x053a, B:395:0x054d, B:396:0x0554, B:350:0x0499, B:120:0x01cd, B:125:0x01dc, B:132:0x01ea, B:135:0x01f6, B:278:0x036e, B:140:0x0200, B:142:0x0204, B:145:0x020d, B:150:0x0217, B:153:0x0220, B:158:0x022a, B:161:0x0233, B:164:0x0239, B:169:0x0243, B:174:0x024d, B:179:0x0257, B:181:0x025d, B:184:0x026b, B:186:0x0273, B:188:0x0277, B:191:0x0286, B:196:0x0291, B:199:0x029b, B:204:0x02a6, B:207:0x02b0, B:212:0x02bb, B:215:0x02c5, B:218:0x02cc, B:221:0x02d4, B:223:0x02dc, B:227:0x02e8, B:230:0x02ee, B:226:0x02e4, B:233:0x02f5, B:235:0x02fd, B:239:0x0309, B:242:0x030f, B:238:0x0305, B:245:0x0315, B:249:0x0325, B:252:0x032b, B:248:0x0321, B:255:0x0331, B:257:0x0339, B:261:0x0345, B:264:0x034b, B:260:0x0341, B:267:0x0351, B:269:0x0357, B:273:0x0363, B:276:0x0369, B:272:0x035f), top: B:674:0x018c, inners: #0, #1, #5 }] */
    /* JADX WARN: Removed duplicated region for block: B:398:0x055b  */
    /* JADX WARN: Removed duplicated region for block: B:400:0x0566 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:410:0x0593 A[PHI: r6 r7 r18
      0x0593: PHI (r6v10 java.lang.Object) = (r6v9 java.lang.Object), (r6v9 java.lang.Object), (r6v18 java.lang.Object) binds: [B:399:0x0564, B:400:0x0566, B:405:0x057c] A[DONT_GENERATE, DONT_INLINE]
      0x0593: PHI (r7v6 com.alibaba.fastjson.parser.ParseContext) = 
      (r7v2 com.alibaba.fastjson.parser.ParseContext)
      (r7v2 com.alibaba.fastjson.parser.ParseContext)
      (r7v11 com.alibaba.fastjson.parser.ParseContext)
     binds: [B:399:0x0564, B:400:0x0566, B:405:0x057c] A[DONT_GENERATE, DONT_INLINE]
      0x0593: PHI (r18v3 java.util.HashMap) = (r18v1 java.util.HashMap), (r18v1 java.util.HashMap), (r18v5 java.util.HashMap) binds: [B:399:0x0564, B:400:0x0566, B:405:0x057c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:412:0x059a  */
    /* JADX WARN: Removed duplicated region for block: B:448:0x0611  */
    /* JADX WARN: Removed duplicated region for block: B:468:0x0655  */
    /* JADX WARN: Removed duplicated region for block: B:469:0x0656 A[Catch: all -> 0x0905, TryCatch #3 {all -> 0x0905, blocks: (B:636:0x08d0, B:466:0x064d, B:469:0x0656, B:471:0x065e, B:631:0x08bc, B:633:0x08c4, B:637:0x08de, B:638:0x08fc, B:458:0x062a, B:460:0x0630, B:462:0x0638, B:464:0x0645, B:639:0x08fd, B:640:0x0904), top: B:661:0x08d0 }] */
    /* JADX WARN: Removed duplicated region for block: B:597:0x080f A[Catch: all -> 0x0376, TRY_ENTER, TryCatch #12 {all -> 0x0376, blocks: (B:104:0x018c, B:106:0x0198, B:108:0x019e, B:114:0x01b8, B:116:0x01be, B:286:0x0383, B:288:0x038d, B:290:0x0399, B:475:0x0667, B:477:0x066d, B:482:0x0679, B:485:0x0681, B:486:0x0685, B:488:0x0688, B:490:0x0690, B:492:0x06a0, B:531:0x072b, B:493:0x06a8, B:495:0x06ae, B:496:0x06b4, B:498:0x06b8, B:499:0x06be, B:501:0x06c2, B:502:0x06c7, B:504:0x06cb, B:505:0x06d0, B:507:0x06d4, B:508:0x06d9, B:510:0x06dd, B:513:0x06e4, B:516:0x06ef, B:518:0x06f5, B:520:0x06fc, B:522:0x0706, B:524:0x070e, B:526:0x0712, B:528:0x071c, B:530:0x0727, B:565:0x079f, B:567:0x07a7, B:570:0x07ae, B:572:0x07b1, B:574:0x07b5, B:576:0x07bb, B:578:0x07c2, B:580:0x07ce, B:582:0x07d4, B:583:0x07df, B:585:0x07e2, B:587:0x07e6, B:589:0x07ec, B:591:0x07f3, B:592:0x07fc, B:597:0x080f, B:598:0x0817, B:600:0x081d, B:602:0x082f, B:614:0x0892, B:604:0x0838, B:605:0x085e, B:593:0x07ff, B:594:0x0804, B:606:0x085f, B:608:0x0865, B:611:0x0871, B:612:0x088f, B:532:0x0731, B:534:0x073b, B:536:0x0745, B:538:0x074b, B:563:0x0799, B:539:0x0752, B:541:0x0758, B:542:0x075d, B:544:0x0761, B:545:0x0766, B:547:0x076a, B:548:0x076f, B:550:0x0773, B:551:0x0778, B:553:0x077c, B:554:0x0781, B:556:0x0785, B:559:0x078c, B:615:0x0894, B:622:0x08a3, B:628:0x08b0, B:629:0x08b7, B:293:0x03a4, B:300:0x03b8, B:302:0x03c2, B:304:0x03ce, B:336:0x0455, B:338:0x045e, B:343:0x046e, B:344:0x0475, B:306:0x03d4, B:308:0x03dc, B:310:0x03e2, B:311:0x03e5, B:312:0x03f1, B:315:0x03fa, B:317:0x03fe, B:318:0x0401, B:320:0x0405, B:321:0x0408, B:322:0x0414, B:324:0x041c, B:325:0x0422, B:327:0x0428, B:329:0x042e, B:330:0x0434, B:331:0x043c, B:332:0x0440, B:335:0x0448, B:345:0x0476, B:346:0x0490, B:348:0x0493, B:352:0x049d, B:354:0x04a7, B:356:0x04ba, B:359:0x04c4, B:361:0x04cc, B:363:0x04d4, B:366:0x04e1, B:368:0x04e9, B:370:0x04f1, B:372:0x04f9, B:374:0x04ff, B:376:0x050a, B:378:0x0515, B:380:0x051d, B:382:0x0521, B:384:0x0527, B:389:0x0532, B:391:0x053a, B:395:0x054d, B:396:0x0554, B:350:0x0499, B:120:0x01cd, B:125:0x01dc, B:132:0x01ea, B:135:0x01f6, B:278:0x036e, B:140:0x0200, B:142:0x0204, B:145:0x020d, B:150:0x0217, B:153:0x0220, B:158:0x022a, B:161:0x0233, B:164:0x0239, B:169:0x0243, B:174:0x024d, B:179:0x0257, B:181:0x025d, B:184:0x026b, B:186:0x0273, B:188:0x0277, B:191:0x0286, B:196:0x0291, B:199:0x029b, B:204:0x02a6, B:207:0x02b0, B:212:0x02bb, B:215:0x02c5, B:218:0x02cc, B:221:0x02d4, B:223:0x02dc, B:227:0x02e8, B:230:0x02ee, B:226:0x02e4, B:233:0x02f5, B:235:0x02fd, B:239:0x0309, B:242:0x030f, B:238:0x0305, B:245:0x0315, B:249:0x0325, B:252:0x032b, B:248:0x0321, B:255:0x0331, B:257:0x0339, B:261:0x0345, B:264:0x034b, B:260:0x0341, B:267:0x0351, B:269:0x0357, B:273:0x0363, B:276:0x0369, B:272:0x035f), top: B:674:0x018c, inners: #0, #1, #5 }] */
    /* JADX WARN: Removed duplicated region for block: B:649:0x0915  */
    /* JADX WARN: Type inference failed for: r10v36 */
    /* JADX WARN: Type inference failed for: r10v4, types: [java.lang.Class, java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r10v40 */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r10v53 */
    /* JADX WARN: Type inference failed for: r10v54 */
    /* JADX WARN: Type inference failed for: r10v55 */
    /* JADX WARN: Type inference failed for: r10v56 */
    /* JADX WARN: Type inference failed for: r10v57 */
    /* JADX WARN: Type inference failed for: r10v58 */
    /* JADX WARN: Type inference failed for: r10v59 */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r10v60 */
    /* JADX WARN: Type inference failed for: r10v61 */
    /* JADX WARN: Type inference failed for: r10v62 */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r10v9 */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [com.alibaba.fastjson.parser.ParseContext] */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v36 */
    /* JADX WARN: Type inference failed for: r11v37, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v38 */
    /* JADX WARN: Type inference failed for: r11v39, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v40 */
    /* JADX WARN: Type inference failed for: r11v47 */
    /* JADX WARN: Type inference failed for: r11v48 */
    /* JADX WARN: Type inference failed for: r11v49 */
    /* JADX WARN: Type inference failed for: r11v5 */
    /* JADX WARN: Type inference failed for: r11v9, types: [com.alibaba.fastjson.parser.deserializer.FieldDeserializer] */
    /* JADX WARN: Type inference failed for: r13v12 */
    /* JADX WARN: Type inference failed for: r13v23 */
    /* JADX WARN: Type inference failed for: r13v24 */
    /* JADX WARN: Type inference failed for: r13v5, types: [com.alibaba.fastjson.util.FieldInfo] */
    /* JADX WARN: Type inference failed for: r20v2, types: [com.alibaba.fastjson.annotation.JSONField] */
    /* JADX WARN: Type inference failed for: r20v7 */
    /* JADX WARN: Type inference failed for: r20v8 */
    /* JADX WARN: Type inference failed for: r28v0 */
    /* JADX WARN: Type inference failed for: r28v1 */
    /* JADX WARN: Type inference failed for: r28v2 */
    /* JADX WARN: Type inference failed for: r28v3 */
    /* JADX WARN: Type inference failed for: r28v4 */
    /* JADX WARN: Type inference failed for: r28v7 */
    /* JADX WARN: Type inference failed for: r28v8 */
    /* JADX WARN: Type inference failed for: r28v9 */
    /* JADX WARN: Type inference failed for: r31v0, types: [com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer] */
    /* JADX WARN: Type inference failed for: r3v32 */
    /* JADX WARN: Type inference failed for: r5v28, types: [com.alibaba.fastjson.parser.ParserConfig] */
    /* JADX WARN: Type inference failed for: r6v106, types: [com.alibaba.fastjson.parser.ParserConfig] */
    /* JADX WARN: Type inference failed for: r6v110 */
    /* JADX WARN: Type inference failed for: r6v136 */
    /* JADX WARN: Type inference failed for: r6v137 */
    /* JADX WARN: Type inference failed for: r6v36, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r6v52, types: [com.alibaba.fastjson.parser.deserializer.ObjectDeserializer] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected <T> T deserialze(com.alibaba.fastjson.parser.DefaultJSONParser r32, java.lang.reflect.Type r33, java.lang.Object r34, java.lang.Object r35, int r36, int[] r37) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 2336
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer.deserialze(com.alibaba.fastjson.parser.DefaultJSONParser, java.lang.reflect.Type, java.lang.Object, java.lang.Object, int, int[]):java.lang.Object");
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

    /* JADX WARN: Removed duplicated region for block: B:111:0x01f9  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0110  */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r17v3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean parseField(com.alibaba.fastjson.parser.DefaultJSONParser r21, java.lang.String r22, java.lang.Object r23, java.lang.reflect.Type r24, java.util.Map<java.lang.String, java.lang.Object> r25, int[] r26) {
        /*
            Method dump skipped, instruction units count: 567
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer.parseField(com.alibaba.fastjson.parser.DefaultJSONParser, java.lang.String, java.lang.Object, java.lang.reflect.Type, java.util.Map, int[]):boolean");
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

    /* JADX WARN: Removed duplicated region for block: B:24:0x006e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object createInstance(java.util.Map<java.lang.String, java.lang.Object> r13, com.alibaba.fastjson.parser.ParserConfig r14) throws java.lang.IllegalAccessException, java.lang.IllegalArgumentException, java.lang.reflect.InvocationTargetException {
        /*
            Method dump skipped, instruction units count: 796
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.deserializer.JavaBeanDeserializer.createInstance(java.util.Map, com.alibaba.fastjson.parser.ParserConfig):java.lang.Object");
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
