package com.alibaba.fastjson.serializer;

import com.alipay.sdk.m.y.o;
import com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0;
import com.taobao.weex.el.parse.Operators;
import java.io.IOException;
import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes.dex */
public class AdderSerializer implements ObjectSerializer {
    public static final AdderSerializer instance = new AdderSerializer();

    @Override // com.alibaba.fastjson.serializer.ObjectSerializer
    public void write(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws IOException {
        SerializeWriter serializeWriter = jSONSerializer.out;
        if (z$$ExternalSyntheticApiModelOutline0.m$2(obj)) {
            serializeWriter.writeFieldValue(Operators.BLOCK_START, "value", z$$ExternalSyntheticApiModelOutline0.m587m(obj).longValue());
            serializeWriter.write(o.h);
        } else if (z$$ExternalSyntheticApiModelOutline0.m$3(obj)) {
            serializeWriter.writeFieldValue(Operators.BLOCK_START, "value", z$$ExternalSyntheticApiModelOutline0.m586m(obj).doubleValue());
            serializeWriter.write(o.h);
        }
    }
}
