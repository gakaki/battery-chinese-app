package com.alibaba.fastjson.serializer;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.PropertyNamingStrategy;
import com.alibaba.fastjson.annotation.JSONType;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.TypeUtils;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Arrays;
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
        if (serializeBeanInfo.fields == serializeBeanInfo.sortedFields) {
            this.getters = this.sortedGetters;
        } else {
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
        }
        if (serializeBeanInfo.jsonType != null) {
            for (Class<? extends SerializeFilter> cls : serializeBeanInfo.jsonType.serialzeFilters()) {
                try {
                    addFilter(cls.getConstructor(null).newInstance(null));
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

    /* JADX WARN: Code restructure failed: missing block: B:182:0x0292, code lost:
    
        if ((com.alibaba.fastjson.serializer.SerializerFeature.WriteMapNullValue.mask & r8) == 0) goto L88;
     */
    /* JADX WARN: Removed duplicated region for block: B:245:0x034b  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x034f A[Catch: Exception -> 0x04b3, all -> 0x04c3, TryCatch #2 {all -> 0x04c3, blocks: (B:196:0x02be, B:198:0x02c2, B:200:0x02c6, B:203:0x02d1, B:205:0x02d5, B:207:0x02d9, B:210:0x02e4, B:212:0x02e8, B:214:0x02ec, B:217:0x02f7, B:219:0x02fb, B:221:0x02ff, B:224:0x030d, B:226:0x0311, B:228:0x0315, B:231:0x0323, B:233:0x0327, B:235:0x032b, B:238:0x0339, B:240:0x033d, B:242:0x0341, B:247:0x034f, B:249:0x0353, B:251:0x0357, B:254:0x0362, B:256:0x036f, B:260:0x0379, B:262:0x037f, B:319:0x0444, B:321:0x0448, B:323:0x044c, B:326:0x0455, B:328:0x045d, B:329:0x0465, B:331:0x046b, B:267:0x038a, B:268:0x038d, B:270:0x0393, B:272:0x039f, B:279:0x03b4, B:284:0x03be, B:288:0x03d0, B:291:0x03da, B:294:0x03e4, B:296:0x03ec, B:297:0x03f9, B:299:0x0402, B:301:0x0409, B:302:0x040d, B:304:0x0414, B:305:0x0418, B:306:0x041c, B:308:0x0421, B:309:0x0425, B:310:0x0429, B:312:0x042d, B:314:0x0431, B:317:0x043d, B:318:0x0441, B:285:0x03c8, B:335:0x0476, B:349:0x049e, B:351:0x04a4, B:353:0x04ac, B:358:0x04bb), top: B:401:0x02be }] */
    /* JADX WARN: Removed duplicated region for block: B:257:0x0373  */
    /* JADX WARN: Removed duplicated region for block: B:259:0x0377  */
    /* JADX WARN: Removed duplicated region for block: B:264:0x0385  */
    /* JADX WARN: Removed duplicated region for block: B:286:0x03cd  */
    /* JADX WARN: Removed duplicated region for block: B:321:0x0448 A[Catch: Exception -> 0x04b3, all -> 0x04c3, TryCatch #2 {all -> 0x04c3, blocks: (B:196:0x02be, B:198:0x02c2, B:200:0x02c6, B:203:0x02d1, B:205:0x02d5, B:207:0x02d9, B:210:0x02e4, B:212:0x02e8, B:214:0x02ec, B:217:0x02f7, B:219:0x02fb, B:221:0x02ff, B:224:0x030d, B:226:0x0311, B:228:0x0315, B:231:0x0323, B:233:0x0327, B:235:0x032b, B:238:0x0339, B:240:0x033d, B:242:0x0341, B:247:0x034f, B:249:0x0353, B:251:0x0357, B:254:0x0362, B:256:0x036f, B:260:0x0379, B:262:0x037f, B:319:0x0444, B:321:0x0448, B:323:0x044c, B:326:0x0455, B:328:0x045d, B:329:0x0465, B:331:0x046b, B:267:0x038a, B:268:0x038d, B:270:0x0393, B:272:0x039f, B:279:0x03b4, B:284:0x03be, B:288:0x03d0, B:291:0x03da, B:294:0x03e4, B:296:0x03ec, B:297:0x03f9, B:299:0x0402, B:301:0x0409, B:302:0x040d, B:304:0x0414, B:305:0x0418, B:306:0x041c, B:308:0x0421, B:309:0x0425, B:310:0x0429, B:312:0x042d, B:314:0x0431, B:317:0x043d, B:318:0x0441, B:285:0x03c8, B:335:0x0476, B:349:0x049e, B:351:0x04a4, B:353:0x04ac, B:358:0x04bb), top: B:401:0x02be }] */
    /* JADX WARN: Removed duplicated region for block: B:333:0x0471  */
    /* JADX WARN: Removed duplicated region for block: B:347:0x049a  */
    /* JADX WARN: Removed duplicated region for block: B:348:0x049d  */
    /* JADX WARN: Removed duplicated region for block: B:358:0x04bb A[Catch: Exception -> 0x04b3, all -> 0x04c3, TRY_LEAVE, TryCatch #2 {all -> 0x04c3, blocks: (B:196:0x02be, B:198:0x02c2, B:200:0x02c6, B:203:0x02d1, B:205:0x02d5, B:207:0x02d9, B:210:0x02e4, B:212:0x02e8, B:214:0x02ec, B:217:0x02f7, B:219:0x02fb, B:221:0x02ff, B:224:0x030d, B:226:0x0311, B:228:0x0315, B:231:0x0323, B:233:0x0327, B:235:0x032b, B:238:0x0339, B:240:0x033d, B:242:0x0341, B:247:0x034f, B:249:0x0353, B:251:0x0357, B:254:0x0362, B:256:0x036f, B:260:0x0379, B:262:0x037f, B:319:0x0444, B:321:0x0448, B:323:0x044c, B:326:0x0455, B:328:0x045d, B:329:0x0465, B:331:0x046b, B:267:0x038a, B:268:0x038d, B:270:0x0393, B:272:0x039f, B:279:0x03b4, B:284:0x03be, B:288:0x03d0, B:291:0x03da, B:294:0x03e4, B:296:0x03ec, B:297:0x03f9, B:299:0x0402, B:301:0x0409, B:302:0x040d, B:304:0x0414, B:305:0x0418, B:306:0x041c, B:308:0x0421, B:309:0x0425, B:310:0x0429, B:312:0x042d, B:314:0x0431, B:317:0x043d, B:318:0x0441, B:285:0x03c8, B:335:0x0476, B:349:0x049e, B:351:0x04a4, B:353:0x04ac, B:358:0x04bb), top: B:401:0x02be }] */
    /* JADX WARN: Removed duplicated region for block: B:373:0x04d9 A[Catch: all -> 0x04d0, TRY_LEAVE, TryCatch #0 {all -> 0x04d0, blocks: (B:24:0x0051, B:25:0x0054, B:27:0x0057, B:29:0x005f, B:30:0x0065, B:32:0x0073, B:34:0x007a, B:45:0x009d, B:49:0x00ac, B:51:0x00bd, B:59:0x00e9, B:67:0x00f9, B:75:0x0111, B:92:0x013f, B:95:0x014b, B:100:0x0164, B:102:0x0172, B:104:0x0181, B:106:0x018b, B:189:0x02a0, B:191:0x02ac, B:373:0x04d9, B:376:0x04f9, B:384:0x054b, B:386:0x0551, B:387:0x0569, B:389:0x056d, B:394:0x0577, B:395:0x057c, B:378:0x0510, B:380:0x0514, B:382:0x051a, B:383:0x0535, B:109:0x0195, B:111:0x01a3, B:113:0x01a7, B:116:0x01b0, B:118:0x01b4, B:119:0x01ba, B:121:0x01c0, B:123:0x01c7, B:126:0x01d1, B:128:0x01df, B:130:0x01e3, B:133:0x01ed, B:136:0x01f4, B:138:0x01fa, B:141:0x0202, B:143:0x020a, B:145:0x0218, B:147:0x021c, B:150:0x0226, B:152:0x022a, B:153:0x0230, B:155:0x0236, B:157:0x023d, B:158:0x0242, B:160:0x024a, B:162:0x0258, B:164:0x025c, B:167:0x0266, B:169:0x026a, B:170:0x026d, B:172:0x0273, B:174:0x027a, B:176:0x027f, B:178:0x0283, B:180:0x028d, B:80:0x011c, B:36:0x0080, B:38:0x0086, B:40:0x008a, B:43:0x0092), top: B:398:0x004f }] */
    /* JADX WARN: Removed duplicated region for block: B:376:0x04f9 A[Catch: all -> 0x04d0, TRY_ENTER, TryCatch #0 {all -> 0x04d0, blocks: (B:24:0x0051, B:25:0x0054, B:27:0x0057, B:29:0x005f, B:30:0x0065, B:32:0x0073, B:34:0x007a, B:45:0x009d, B:49:0x00ac, B:51:0x00bd, B:59:0x00e9, B:67:0x00f9, B:75:0x0111, B:92:0x013f, B:95:0x014b, B:100:0x0164, B:102:0x0172, B:104:0x0181, B:106:0x018b, B:189:0x02a0, B:191:0x02ac, B:373:0x04d9, B:376:0x04f9, B:384:0x054b, B:386:0x0551, B:387:0x0569, B:389:0x056d, B:394:0x0577, B:395:0x057c, B:378:0x0510, B:380:0x0514, B:382:0x051a, B:383:0x0535, B:109:0x0195, B:111:0x01a3, B:113:0x01a7, B:116:0x01b0, B:118:0x01b4, B:119:0x01ba, B:121:0x01c0, B:123:0x01c7, B:126:0x01d1, B:128:0x01df, B:130:0x01e3, B:133:0x01ed, B:136:0x01f4, B:138:0x01fa, B:141:0x0202, B:143:0x020a, B:145:0x0218, B:147:0x021c, B:150:0x0226, B:152:0x022a, B:153:0x0230, B:155:0x0236, B:157:0x023d, B:158:0x0242, B:160:0x024a, B:162:0x0258, B:164:0x025c, B:167:0x0266, B:169:0x026a, B:170:0x026d, B:172:0x0273, B:174:0x027a, B:176:0x027f, B:178:0x0283, B:180:0x028d, B:80:0x011c, B:36:0x0080, B:38:0x0086, B:40:0x008a, B:43:0x0092), top: B:398:0x004f }] */
    /* JADX WARN: Removed duplicated region for block: B:377:0x050e  */
    /* JADX WARN: Removed duplicated region for block: B:386:0x0551 A[Catch: all -> 0x04d0, TryCatch #0 {all -> 0x04d0, blocks: (B:24:0x0051, B:25:0x0054, B:27:0x0057, B:29:0x005f, B:30:0x0065, B:32:0x0073, B:34:0x007a, B:45:0x009d, B:49:0x00ac, B:51:0x00bd, B:59:0x00e9, B:67:0x00f9, B:75:0x0111, B:92:0x013f, B:95:0x014b, B:100:0x0164, B:102:0x0172, B:104:0x0181, B:106:0x018b, B:189:0x02a0, B:191:0x02ac, B:373:0x04d9, B:376:0x04f9, B:384:0x054b, B:386:0x0551, B:387:0x0569, B:389:0x056d, B:394:0x0577, B:395:0x057c, B:378:0x0510, B:380:0x0514, B:382:0x051a, B:383:0x0535, B:109:0x0195, B:111:0x01a3, B:113:0x01a7, B:116:0x01b0, B:118:0x01b4, B:119:0x01ba, B:121:0x01c0, B:123:0x01c7, B:126:0x01d1, B:128:0x01df, B:130:0x01e3, B:133:0x01ed, B:136:0x01f4, B:138:0x01fa, B:141:0x0202, B:143:0x020a, B:145:0x0218, B:147:0x021c, B:150:0x0226, B:152:0x022a, B:153:0x0230, B:155:0x0236, B:157:0x023d, B:158:0x0242, B:160:0x024a, B:162:0x0258, B:164:0x025c, B:167:0x0266, B:169:0x026a, B:170:0x026d, B:172:0x0273, B:174:0x027a, B:176:0x027f, B:178:0x0283, B:180:0x028d, B:80:0x011c, B:36:0x0080, B:38:0x0086, B:40:0x008a, B:43:0x0092), top: B:398:0x004f }] */
    /* JADX WARN: Removed duplicated region for block: B:389:0x056d A[Catch: all -> 0x04d0, TryCatch #0 {all -> 0x04d0, blocks: (B:24:0x0051, B:25:0x0054, B:27:0x0057, B:29:0x005f, B:30:0x0065, B:32:0x0073, B:34:0x007a, B:45:0x009d, B:49:0x00ac, B:51:0x00bd, B:59:0x00e9, B:67:0x00f9, B:75:0x0111, B:92:0x013f, B:95:0x014b, B:100:0x0164, B:102:0x0172, B:104:0x0181, B:106:0x018b, B:189:0x02a0, B:191:0x02ac, B:373:0x04d9, B:376:0x04f9, B:384:0x054b, B:386:0x0551, B:387:0x0569, B:389:0x056d, B:394:0x0577, B:395:0x057c, B:378:0x0510, B:380:0x0514, B:382:0x051a, B:383:0x0535, B:109:0x0195, B:111:0x01a3, B:113:0x01a7, B:116:0x01b0, B:118:0x01b4, B:119:0x01ba, B:121:0x01c0, B:123:0x01c7, B:126:0x01d1, B:128:0x01df, B:130:0x01e3, B:133:0x01ed, B:136:0x01f4, B:138:0x01fa, B:141:0x0202, B:143:0x020a, B:145:0x0218, B:147:0x021c, B:150:0x0226, B:152:0x022a, B:153:0x0230, B:155:0x0236, B:157:0x023d, B:158:0x0242, B:160:0x024a, B:162:0x0258, B:164:0x025c, B:167:0x0266, B:169:0x026a, B:170:0x026d, B:172:0x0273, B:174:0x027a, B:176:0x027f, B:178:0x0283, B:180:0x028d, B:80:0x011c, B:36:0x0080, B:38:0x0086, B:40:0x008a, B:43:0x0092), top: B:398:0x004f }] */
    /* JADX WARN: Removed duplicated region for block: B:390:0x0572  */
    /* JADX WARN: Removed duplicated region for block: B:392:0x0575  */
    /* JADX WARN: Removed duplicated region for block: B:393:0x0576  */
    /* JADX WARN: Removed duplicated region for block: B:399:0x00c0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00ab  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x0133 A[PHI: r20
      0x0133: PHI (r20v8 com.alibaba.fastjson.serializer.FieldSerializer) = 
      (r20v1 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v4 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v1 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v1 com.alibaba.fastjson.serializer.FieldSerializer)
      (r20v1 com.alibaba.fastjson.serializer.FieldSerializer)
     binds: [B:71:0x0104, B:87:0x0131, B:182:0x0292, B:166:0x0264, B:149:0x0224, B:132:0x01eb, B:115:0x01af, B:76:0x0115, B:63:0x00f0, B:60:0x00eb] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x013b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected void write(com.alibaba.fastjson.serializer.JSONSerializer r32, java.lang.Object r33, java.lang.Object r34, java.lang.reflect.Type r35, int r36, boolean r37) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1408
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.serializer.JavaBeanSerializer.write(com.alibaba.fastjson.serializer.JSONSerializer, java.lang.Object, java.lang.Object, java.lang.reflect.Type, int, boolean):void");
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

    protected char writeBefore(JSONSerializer jSONSerializer, Object obj, char c2) {
        if (jSONSerializer.beforeFilters != null) {
            Iterator<BeforeFilter> it = jSONSerializer.beforeFilters.iterator();
            while (it.hasNext()) {
                c2 = it.next().writeBefore(jSONSerializer, obj, c2);
            }
        }
        if (this.beforeFilters != null) {
            Iterator<BeforeFilter> it2 = this.beforeFilters.iterator();
            while (it2.hasNext()) {
                c2 = it2.next().writeBefore(jSONSerializer, obj, c2);
            }
        }
        return c2;
    }

    protected char writeAfter(JSONSerializer jSONSerializer, Object obj, char c2) {
        if (jSONSerializer.afterFilters != null) {
            Iterator<AfterFilter> it = jSONSerializer.afterFilters.iterator();
            while (it.hasNext()) {
                c2 = it.next().writeAfter(jSONSerializer, obj, c2);
            }
        }
        if (this.afterFilters != null) {
            Iterator<AfterFilter> it2 = this.afterFilters.iterator();
            while (it2.hasNext()) {
                c2 = it2.next().writeAfter(jSONSerializer, obj, c2);
            }
        }
        return c2;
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
