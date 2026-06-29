package com.alibaba.fastjson.parser.deserializer;

import c.t.m.g.e8$$ExternalSyntheticApiModelOutline3;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.parser.DefaultJSONParser;
import com.alibaba.fastjson.serializer.JSONSerializer;
import com.alibaba.fastjson.serializer.ObjectSerializer;
import com.alibaba.fastjson.util.TypeUtils;
import com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0;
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
        if (type == e8$$ExternalSyntheticApiModelOutline3.m$10()) {
            Integer numCastToInt = TypeUtils.castToInt(defaultJSONParser.parseObject((Class) Integer.class));
            if (numCastToInt == null) {
                return (T) OptionalInt.empty();
            }
            return (T) OptionalInt.of(numCastToInt.intValue());
        }
        if (type == z$$ExternalSyntheticApiModelOutline0.m575m()) {
            Long lCastToLong = TypeUtils.castToLong(defaultJSONParser.parseObject((Class) Long.class));
            if (lCastToLong == null) {
                return (T) OptionalLong.empty();
            }
            return (T) OptionalLong.of(lCastToLong.longValue());
        }
        if (type == z$$ExternalSyntheticApiModelOutline0.m597m$1()) {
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
        if (z$$ExternalSyntheticApiModelOutline0.m592m(obj)) {
            Optional optionalM581m = z$$ExternalSyntheticApiModelOutline0.m581m(obj);
            jSONSerializer.write(optionalM581m.isPresent() ? optionalM581m.get() : null);
            return;
        }
        if (e8$$ExternalSyntheticApiModelOutline3.m$2(obj)) {
            OptionalDouble optionalDoubleM364m = e8$$ExternalSyntheticApiModelOutline3.m364m(obj);
            if (optionalDoubleM364m.isPresent()) {
                jSONSerializer.write(Double.valueOf(optionalDoubleM364m.getAsDouble()));
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        if (e8$$ExternalSyntheticApiModelOutline3.m$3(obj)) {
            OptionalInt optionalIntM365m = e8$$ExternalSyntheticApiModelOutline3.m365m(obj);
            if (optionalIntM365m.isPresent()) {
                jSONSerializer.out.writeInt(optionalIntM365m.getAsInt());
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        if (z$$ExternalSyntheticApiModelOutline0.m$1(obj)) {
            OptionalLong optionalLongM585m = z$$ExternalSyntheticApiModelOutline0.m585m(obj);
            if (optionalLongM585m.isPresent()) {
                jSONSerializer.out.writeLong(optionalLongM585m.getAsLong());
                return;
            } else {
                jSONSerializer.writeNull();
                return;
            }
        }
        throw new JSONException("not support optional : " + obj.getClass());
    }
}
