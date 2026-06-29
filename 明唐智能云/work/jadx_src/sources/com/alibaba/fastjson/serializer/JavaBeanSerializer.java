package com.alibaba.fastjson.serializer;

import com.alibaba.fastjson.PropertyNamingStrategy;
import com.alibaba.fastjson.annotation.JSONType;
import com.alibaba.fastjson.util.FieldInfo;
import com.alibaba.fastjson.util.TypeUtils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class JavaBeanSerializer implements ObjectSerializer {
    protected int features;
    private final FieldSerializer[] getters;
    private final FieldSerializer[] sortedGetters;
    protected String typeName;
    private static final char[] true_chars = {'t', 'r', 'u', 'e'};
    private static final char[] false_chars = {'f', 'a', 'l', 's', 'e'};

    public JavaBeanSerializer(Class<?> cls) {
        this(cls, (PropertyNamingStrategy) null);
    }

    public JavaBeanSerializer(Class<?> cls, PropertyNamingStrategy propertyNamingStrategy) {
        this(cls, cls.getModifiers(), (Map) null, false, true, true, true, propertyNamingStrategy);
    }

    public JavaBeanSerializer(Class<?> cls, String... strArr) {
        this(cls, cls.getModifiers(), map(strArr), false, true, true, true, null);
    }

    private static Map<String, String> map(String... strArr) {
        HashMap map = new HashMap();
        for (String str : strArr) {
            map.put(str, str);
        }
        return map;
    }

    public JavaBeanSerializer(Class<?> cls, int i, Map<String, String> map, boolean z, boolean z2, boolean z3, boolean z4, PropertyNamingStrategy propertyNamingStrategy) {
        this.features = 0;
        JSONType jSONType = z2 ? (JSONType) cls.getAnnotation(JSONType.class) : null;
        if (jSONType != null) {
            this.features = SerializerFeature.of(jSONType.serialzeFeatures());
            String strTypeName = jSONType.typeName();
            this.typeName = strTypeName;
            if (strTypeName.length() == 0) {
                this.typeName = null;
            }
        }
        List<FieldInfo> listComputeGetters = TypeUtils.computeGetters(cls, i, z, jSONType, map, false, z3, z4, propertyNamingStrategy);
        ArrayList arrayList = new ArrayList();
        Iterator<FieldInfo> it = listComputeGetters.iterator();
        while (it.hasNext()) {
            arrayList.add(new FieldSerializer(it.next()));
        }
        this.getters = (FieldSerializer[]) arrayList.toArray(new FieldSerializer[arrayList.size()]);
        String[] strArrOrders = jSONType != null ? jSONType.orders() : null;
        if (strArrOrders != null && strArrOrders.length != 0) {
            List<FieldInfo> listComputeGetters2 = TypeUtils.computeGetters(cls, i, z, jSONType, map, true, z3, z4, propertyNamingStrategy);
            ArrayList arrayList2 = new ArrayList();
            Iterator<FieldInfo> it2 = listComputeGetters2.iterator();
            while (it2.hasNext()) {
                arrayList2.add(new FieldSerializer(it2.next()));
            }
            this.sortedGetters = (FieldSerializer[]) arrayList2.toArray(new FieldSerializer[arrayList2.size()]);
            return;
        }
        FieldSerializer[] fieldSerializerArr = this.getters;
        FieldSerializer[] fieldSerializerArr2 = new FieldSerializer[fieldSerializerArr.length];
        System.arraycopy(fieldSerializerArr, 0, fieldSerializerArr2, 0, fieldSerializerArr.length);
        Arrays.sort(fieldSerializerArr2);
        if (Arrays.equals(fieldSerializerArr2, this.getters)) {
            this.sortedGetters = this.getters;
        } else {
            this.sortedGetters = fieldSerializerArr2;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(3:(8:401|111|(2:(8:119|(3:122|(2:407|124)(1:408)|120)|406|125|(0)(7:129|(5:131|(1:133)(2:134|(2:136|143)(2:137|(1:139)(1:140)))|(4:(3:146|(1:148)(2:150|(1:152)(2:153|(1:155)))|149)(1:156)|157|(3:160|(2:409|162)(1:163)|158)|410)(1:164)|165|(1:167)(4:(4:(3:171|(1:173)(2:175|(1:177)(2:178|(1:180)))|174)|181|(2:184|182)|411)(1:185)|(5:(3:189|(1:191)(2:193|(1:195)(2:196|(1:198)))|192)|199|(2:202|200)|412|203)(1:204)|(1:213)(4:210|(1:212)|240|405)|(5:(4:242|(2:244|(1:246)(1:247))|248|(1:250))(1:251)|(2:(1:254)|255)(1:(2:(1:259)|260)(2:(1:(2:263|(2:272|273)(2:265|(3:267|272|273)(4:268|(1:269)|271|273)))(1:274))|(3:(2:310|(1:(2:313|(1:319)(1:318))(2:320|(1:322)(1:323)))(2:324|(1:(2:327|(3:329|(1:331)(1:332)|(1:334)(1:335))(1:336))(1:337))(1:338)))(1:339)|340|404)(2:277|(2:279|(1:281)(8:(1:283)(1:284)|285|(2:300|286)|415|288|(1:290)|291|(2:297|(1:299))(2:293|(3:295|297|(0))(2:296|(0)))))(2:301|(1:303)(2:304|(1:(1:307)(1:308)))))))|256|340|404)(2:240|405)))(1:141)|142|143|(0)(0)|165|(0)(0))|128|240|405)(5:125|(0)|128|240|405)|341)(1:117)|127|128|240|405|341)|397|109) */
    /* JADX WARN: Code restructure failed: missing block: B:374:0x055a, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:375:0x055b, code lost:
    
        r1 = r8;
     */
    /* JADX WARN: Code restructure failed: missing block: B:376:0x055e, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:377:0x055f, code lost:
    
        r1 = r8;
     */
    /* JADX WARN: Code restructure failed: missing block: B:383:0x0568, code lost:
    
        r3 = r0;
     */
    /* JADX WARN: Removed duplicated region for block: B:129:0x01bc A[Catch: all -> 0x04ee, Exception -> 0x04f4, TryCatch #6 {Exception -> 0x04f4, all -> 0x04ee, blocks: (B:111:0x0171, B:113:0x018c, B:115:0x0190, B:119:0x0197, B:120:0x019b, B:122:0x01a1, B:129:0x01bc, B:131:0x01c3, B:133:0x01c7, B:146:0x0213, B:148:0x0219, B:157:0x0234, B:158:0x0238, B:160:0x023e, B:171:0x0262, B:173:0x0266, B:175:0x026e, B:177:0x0272, B:178:0x0277, B:180:0x027b, B:181:0x0280, B:182:0x0287, B:184:0x028d, B:189:0x02a7, B:191:0x02ab, B:193:0x02b2, B:195:0x02b6, B:196:0x02bb, B:198:0x02bf, B:199:0x02c4, B:200:0x02cb, B:202:0x02d1, B:208:0x02f1, B:210:0x02f5, B:217:0x0309, B:219:0x030d, B:221:0x0311, B:223:0x0315, B:225:0x0319, B:227:0x031d, B:234:0x032f, B:236:0x0333, B:238:0x0337, B:229:0x0321, B:231:0x0325, B:242:0x0349, B:244:0x0352, B:246:0x0356, B:247:0x035a, B:248:0x035e, B:250:0x0373, B:254:0x037f, B:255:0x0383, B:259:0x038d, B:260:0x0390, B:263:0x0398, B:265:0x03a3, B:267:0x03a7, B:269:0x03ac, B:273:0x03cc, B:274:0x03d6, B:277:0x03dd, B:281:0x03e7, B:286:0x03f3, B:288:0x03f9, B:290:0x03fd, B:291:0x03ff, B:293:0x0407, B:295:0x040b, B:296:0x040f, B:299:0x041e, B:300:0x0428, B:301:0x042b, B:303:0x042f, B:304:0x0438, B:307:0x043e, B:308:0x044b, B:313:0x0460, B:315:0x0469, B:318:0x0473, B:319:0x0478, B:320:0x047f, B:322:0x0483, B:323:0x0488, B:324:0x048f, B:327:0x0495, B:329:0x049e, B:334:0x04b2, B:335:0x04b7, B:336:0x04bc, B:337:0x04c7, B:338:0x04cc, B:339:0x04d1, B:150:0x0220, B:152:0x0224, B:153:0x0229, B:155:0x022d, B:134:0x01d7, B:136:0x01db, B:137:0x01e7, B:139:0x01eb, B:140:0x01fb, B:141:0x0202, B:352:0x050b, B:353:0x0511, B:355:0x0517, B:360:0x0527, B:362:0x0530, B:365:0x053f, B:367:0x0543, B:368:0x0547), top: B:401:0x0171 }] */
    /* JADX WARN: Removed duplicated region for block: B:145:0x0211  */
    /* JADX WARN: Removed duplicated region for block: B:164:0x0253  */
    /* JADX WARN: Removed duplicated region for block: B:167:0x0258  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x025c  */
    /* JADX WARN: Removed duplicated region for block: B:299:0x041e A[Catch: all -> 0x04ee, Exception -> 0x04f4, TryCatch #6 {Exception -> 0x04f4, all -> 0x04ee, blocks: (B:111:0x0171, B:113:0x018c, B:115:0x0190, B:119:0x0197, B:120:0x019b, B:122:0x01a1, B:129:0x01bc, B:131:0x01c3, B:133:0x01c7, B:146:0x0213, B:148:0x0219, B:157:0x0234, B:158:0x0238, B:160:0x023e, B:171:0x0262, B:173:0x0266, B:175:0x026e, B:177:0x0272, B:178:0x0277, B:180:0x027b, B:181:0x0280, B:182:0x0287, B:184:0x028d, B:189:0x02a7, B:191:0x02ab, B:193:0x02b2, B:195:0x02b6, B:196:0x02bb, B:198:0x02bf, B:199:0x02c4, B:200:0x02cb, B:202:0x02d1, B:208:0x02f1, B:210:0x02f5, B:217:0x0309, B:219:0x030d, B:221:0x0311, B:223:0x0315, B:225:0x0319, B:227:0x031d, B:234:0x032f, B:236:0x0333, B:238:0x0337, B:229:0x0321, B:231:0x0325, B:242:0x0349, B:244:0x0352, B:246:0x0356, B:247:0x035a, B:248:0x035e, B:250:0x0373, B:254:0x037f, B:255:0x0383, B:259:0x038d, B:260:0x0390, B:263:0x0398, B:265:0x03a3, B:267:0x03a7, B:269:0x03ac, B:273:0x03cc, B:274:0x03d6, B:277:0x03dd, B:281:0x03e7, B:286:0x03f3, B:288:0x03f9, B:290:0x03fd, B:291:0x03ff, B:293:0x0407, B:295:0x040b, B:296:0x040f, B:299:0x041e, B:300:0x0428, B:301:0x042b, B:303:0x042f, B:304:0x0438, B:307:0x043e, B:308:0x044b, B:313:0x0460, B:315:0x0469, B:318:0x0473, B:319:0x0478, B:320:0x047f, B:322:0x0483, B:323:0x0488, B:324:0x048f, B:327:0x0495, B:329:0x049e, B:334:0x04b2, B:335:0x04b7, B:336:0x04bc, B:337:0x04c7, B:338:0x04cc, B:339:0x04d1, B:150:0x0220, B:152:0x0224, B:153:0x0229, B:155:0x022d, B:134:0x01d7, B:136:0x01db, B:137:0x01e7, B:139:0x01eb, B:140:0x01fb, B:141:0x0202, B:352:0x050b, B:353:0x0511, B:355:0x0517, B:360:0x0527, B:362:0x0530, B:365:0x053f, B:367:0x0543, B:368:0x0547), top: B:401:0x0171 }] */
    /* JADX WARN: Removed duplicated region for block: B:393:0x056f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x0148  */
    @Override // com.alibaba.fastjson.serializer.ObjectSerializer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void write(com.alibaba.fastjson.serializer.JSONSerializer r36, java.lang.Object r37, java.lang.Object r38, java.lang.reflect.Type r39) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1422
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.serializer.JavaBeanSerializer.write(com.alibaba.fastjson.serializer.JSONSerializer, java.lang.Object, java.lang.Object, java.lang.reflect.Type):void");
    }

    public Map<String, Object> getFieldValuesMap(Object obj) throws Exception {
        LinkedHashMap linkedHashMap = new LinkedHashMap(this.sortedGetters.length);
        for (FieldSerializer fieldSerializer : this.sortedGetters) {
            linkedHashMap.put(fieldSerializer.fieldInfo.name, fieldSerializer.getPropertyValue(obj));
        }
        return linkedHashMap;
    }
}
