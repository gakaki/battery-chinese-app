package com.alibaba.fastjson.parser.deserializer;

import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.parser.DefaultJSONParser;
import com.alibaba.fastjson.serializer.JSONSerializer;
import com.alibaba.fastjson.serializer.ObjectSerializer;
import com.alibaba.fastjson.util.TypeUtils;
import io.dcloud.p058h.p059a.p061d.p062b.d$$ExternalSyntheticApiModelOutline0;
import java.io.IOException;
import java.lang.reflect.Type;
import java.util.Optional;
import java.util.OptionalDouble;
import java.util.OptionalInt;
import java.util.OptionalLong;

/* JADX INFO: loaded from: classes.dex */
public class OptionalCodec implements ObjectSerializer, ObjectDeserializer {
    public static OptionalCodec instance = new OptionalCodec();

    @Override // com.alibaba.fastjson.parser.deserializer.ObjectDeserializer
    public int getFastMatchToken() {
        return 12;
    }

    @Override // com.alibaba.fastjson.parser.deserializer.ObjectDeserializer
    public <T> T deserialze(DefaultJSONParser defaultJSONParser, Type type, Object obj) {
        if (type == d$$ExternalSyntheticApiModelOutline0.m6475m()) {
            Integer numCastToInt = TypeUtils.castToInt(defaultJSONParser.parseObject((Class) Integer.class));
            if (numCastToInt == null) {
                return (T) OptionalInt.empty();
            }
            return (T) OptionalInt.of(numCastToInt.intValue());
        }
        if (type == d$$ExternalSyntheticApiModelOutline0.m7841m$1()) {
            Long lCastToLong = TypeUtils.castToLong(defaultJSONParser.parseObject((Class) Long.class));
            if (lCastToLong == null) {
                return (T) OptionalLong.empty();
            }
            return (T) OptionalLong.of(lCastToLong.longValue());
        }
        if (type == d$$ExternalSyntheticApiModelOutline0.m$2()) {
            Double dCastToDouble = TypeUtils.castToDouble(defaultJSONParser.parseObject((Class) Double.class));
            if (dCastToDouble == null) {
                return (T) OptionalDouble.empty();
            }
            return (T) OptionalDouble.of(dCastToDouble.doubleValue());
        }
        Object object = defaultJSONParser.parseObject(TypeUtils.unwrapOptional(type));
        if (object == null) {
            return (T) Optional.empty();
        }
        return (T) Optional.of(object);
    }

    @Override // com.alibaba.fastjson.serializer.ObjectSerializer
    public void write(JSONSerializer jSONSerializer, Object obj, Object obj2, Type type, int i) throws IOException {
        if (obj == null) {
            jSONSerializer.writeNull();
            return;
        }
        if (d$$ExternalSyntheticApiModelOutline0.m$2(obj)) {
            Optional optionalM$1 = d$$ExternalSyntheticApiModelOutline0.m$1(obj);
            jSONSerializer.write(optionalM$1.isPresent() ? optionalM$1.get() : null);
            return;
        }
        if (d$$ExternalSyntheticApiModelOutline0.m6499m(obj)) {
            OptionalDouble optionalDoubleM6483m = d$$ExternalSyntheticApiModelOutline0.m6483m(obj);
            if (optionalDoubleM6483m.isPresent()) {
                jSONSerializer.write(Double.valueOf(optionalDoubleM6483m.getAsDouble()));
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        if (d$$ExternalSyntheticApiModelOutline0.m7842m$1(obj)) {
            OptionalInt optionalIntM6486m = d$$ExternalSyntheticApiModelOutline0.m6486m(obj);
            if (optionalIntM6486m.isPresent()) {
                jSONSerializer.out.writeInt(optionalIntM6486m.getAsInt());
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        if (d$$ExternalSyntheticApiModelOutline0.m$3(obj)) {
            OptionalLong optionalLongM6489m = d$$ExternalSyntheticApiModelOutline0.m6489m(obj);
            if (optionalLongM6489m.isPresent()) {
                jSONSerializer.out.writeLong(optionalLongM6489m.getAsLong());
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        throw new JSONException("not support optional : " + obj.getClass());
    }
}
