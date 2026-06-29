package com.alibaba.fastjson.serializer;

import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p058h.p059a.p061d.p062b.d$$ExternalSyntheticApiModelOutline0;
import java.io.IOException;
import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes.dex */
public class AdderSerializer implements ObjectSerializer {
    public static final AdderSerializer instance = new AdderSerializer();

    @Override // com.alibaba.fastjson.serializer.ObjectSerializer
    public void write(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws IOException {
        SerializeWriter serializeWriter = jSONSerializer.out;
        if (d$$ExternalSyntheticApiModelOutline0.m$4(obj)) {
            serializeWriter.writeFieldValue(Operators.BLOCK_START, "value", d$$ExternalSyntheticApiModelOutline0.m6491m(obj).longValue());
            serializeWriter.write(125);
        } else if (d$$ExternalSyntheticApiModelOutline0.m$5(obj)) {
            serializeWriter.writeFieldValue(Operators.BLOCK_START, "value", d$$ExternalSyntheticApiModelOutline0.m6490m(obj).doubleValue());
            serializeWriter.write(125);
        }
    }
}
