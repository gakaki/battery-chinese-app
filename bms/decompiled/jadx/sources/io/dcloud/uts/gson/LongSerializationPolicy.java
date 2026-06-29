package io.dcloud.uts.gson;

/* JADX INFO: loaded from: classes2.dex */
public enum LongSerializationPolicy {
    DEFAULT { // from class: io.dcloud.uts.gson.LongSerializationPolicy.1
        @Override // io.dcloud.uts.gson.LongSerializationPolicy
        public JsonElement serialize(Long value) {
            if (value == null) {
                return JsonNull.INSTANCE;
            }
            return new JsonPrimitive(value);
        }
    },
    STRING { // from class: io.dcloud.uts.gson.LongSerializationPolicy.2
        @Override // io.dcloud.uts.gson.LongSerializationPolicy
        public JsonElement serialize(Long value) {
            if (value == null) {
                return JsonNull.INSTANCE;
            }
            return new JsonPrimitive(value.toString());
        }
    };

    public abstract JsonElement serialize(Long value);
}
