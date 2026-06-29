package io.dcloud.uts.gson.internal.bind;

import io.dcloud.uts.JsonNotNull;
import io.dcloud.uts.gson.FieldNamingStrategy;
import io.dcloud.uts.gson.Gson;
import io.dcloud.uts.gson.JsonParseException;
import io.dcloud.uts.gson.JsonSyntaxException;
import io.dcloud.uts.gson.TypeAdapter;
import io.dcloud.uts.gson.TypeAdapterFactory;
import io.dcloud.uts.gson.annotations.JsonAdapter;
import io.dcloud.uts.gson.annotations.SerializedName;
import io.dcloud.uts.gson.internal.C$Gson$Types;
import io.dcloud.uts.gson.internal.ConstructorConstructor;
import io.dcloud.uts.gson.internal.Excluder;
import io.dcloud.uts.gson.internal.ObjectConstructor;
import io.dcloud.uts.gson.internal.Primitives;
import io.dcloud.uts.gson.internal.reflect.ReflectionAccessor;
import io.dcloud.uts.gson.reflect.TypeToken;
import io.dcloud.uts.gson.stream.JsonReader;
import io.dcloud.uts.gson.stream.JsonToken;
import io.dcloud.uts.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class ReflectiveTypeAdapterFactory implements TypeAdapterFactory {
    private final ReflectionAccessor accessor = ReflectionAccessor.getInstance();
    private final ConstructorConstructor constructorConstructor;
    private final Excluder excluder;
    private final FieldNamingStrategy fieldNamingPolicy;
    private final JsonAdapterAnnotationTypeAdapterFactory jsonAdapterFactory;

    public ReflectiveTypeAdapterFactory(ConstructorConstructor constructorConstructor, FieldNamingStrategy fieldNamingPolicy, Excluder excluder, JsonAdapterAnnotationTypeAdapterFactory jsonAdapterFactory) {
        this.constructorConstructor = constructorConstructor;
        this.fieldNamingPolicy = fieldNamingPolicy;
        this.excluder = excluder;
        this.jsonAdapterFactory = jsonAdapterFactory;
    }

    public boolean excludeField(Field f, boolean serialize) {
        return excludeField(f, serialize, this.excluder);
    }

    static boolean excludeField(Field f, boolean serialize, Excluder excluder) {
        return (excluder.excludeClass(f.getType(), serialize) || excluder.excludeField(f, serialize)) ? false : true;
    }

    private List<String> getFieldNames(Field f) {
        SerializedName serializedName = (SerializedName) f.getAnnotation(SerializedName.class);
        if (serializedName == null) {
            return Collections.singletonList(this.fieldNamingPolicy.translateName(f));
        }
        String strValue = serializedName.value();
        String[] strArrAlternate = serializedName.alternate();
        if (strArrAlternate.length == 0) {
            return Collections.singletonList(strValue);
        }
        ArrayList arrayList = new ArrayList(strArrAlternate.length + 1);
        arrayList.add(strValue);
        for (String str : strArrAlternate) {
            arrayList.add(str);
        }
        return arrayList;
    }

    @Override // io.dcloud.uts.gson.TypeAdapterFactory
    public <T> TypeAdapter<T> create(Gson gson, final TypeToken<T> type) {
        Class<? super T> rawType = type.getRawType();
        if (Object.class.isAssignableFrom(rawType)) {
            return new Adapter(this.constructorConstructor.get(type), getBoundFields(gson, type, rawType));
        }
        return null;
    }

    private BoundField createBoundField(final Gson context, final Field field, final String name, final TypeToken<?> fieldType, boolean serialize, boolean deserialize) {
        final boolean zIsPrimitive = Primitives.isPrimitive(fieldType.getRawType());
        JsonAdapter jsonAdapter = (JsonAdapter) field.getAnnotation(JsonAdapter.class);
        TypeAdapter<?> typeAdapter = jsonAdapter != null ? this.jsonAdapterFactory.getTypeAdapter(this.constructorConstructor, context, fieldType, jsonAdapter) : null;
        final boolean z = typeAdapter != null;
        if (typeAdapter == null) {
            typeAdapter = context.getAdapter(fieldType);
        }
        final TypeAdapter<?> typeAdapter2 = typeAdapter;
        final JsonNotNull jsonNotNull = (JsonNotNull) field.getAnnotation(JsonNotNull.class);
        return new BoundField(name, serialize, deserialize) { // from class: io.dcloud.uts.gson.internal.bind.ReflectiveTypeAdapterFactory.1
            @Override // io.dcloud.uts.gson.internal.bind.ReflectiveTypeAdapterFactory.BoundField
            boolean isShouldNotNull() {
                return jsonNotNull != null;
            }

            @Override // io.dcloud.uts.gson.internal.bind.ReflectiveTypeAdapterFactory.BoundField
            void write(JsonWriter writer, Object value) throws IllegalAccessException, IOException {
                (z ? typeAdapter2 : new TypeAdapterRuntimeTypeWrapper(context, typeAdapter2, fieldType.getType())).write(writer, field.get(value));
            }

            @Override // io.dcloud.uts.gson.internal.bind.ReflectiveTypeAdapterFactory.BoundField
            void read(JsonReader reader, Object value) throws IllegalAccessException, IOException {
                Object obj = typeAdapter2.read(reader);
                if (obj == null && zIsPrimitive) {
                    return;
                }
                field.set(value, obj);
            }

            @Override // io.dcloud.uts.gson.internal.bind.ReflectiveTypeAdapterFactory.BoundField
            public boolean writeField(Object value) throws IllegalAccessException, IOException {
                return this.serialized && field.get(value) != value;
            }
        };
    }

    private Map<String, BoundField> getBoundFields(Gson context, TypeToken<?> type, Class<?> raw) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (raw.isInterface()) {
            return linkedHashMap;
        }
        type.getType();
        TypeToken<?> typeToken = type;
        Class<?> rawType = raw;
        while (rawType != Object.class) {
            for (Field field : rawType.getDeclaredFields()) {
                boolean zExcludeField = excludeField(field, true);
                boolean zExcludeField2 = excludeField(field, false);
                if (zExcludeField || zExcludeField2) {
                    this.accessor.makeAccessible(field);
                    Type typeResolve = C$Gson$Types.resolve(typeToken.getType(), rawType, field.getGenericType());
                    List<String> fieldNames = getFieldNames(field);
                    int size = fieldNames.size();
                    BoundField boundField = null;
                    int i = 0;
                    while (i < size) {
                        String str = fieldNames.get(i);
                        boolean z = i != 0 ? false : zExcludeField;
                        int i2 = i;
                        int i3 = size;
                        List<String> list = fieldNames;
                        BoundField boundFieldCreateBoundField = createBoundField(context, field, str, TypeToken.get(typeResolve), z, zExcludeField2);
                        if (!linkedHashMap.containsKey(str)) {
                            BoundField boundField2 = (BoundField) linkedHashMap.put(str, boundFieldCreateBoundField);
                            if (boundField == null) {
                                boundField = boundField2;
                            }
                        }
                        i = i2 + 1;
                        zExcludeField = z;
                        size = i3;
                        fieldNames = list;
                    }
                }
            }
            typeToken = TypeToken.get(C$Gson$Types.resolve(typeToken.getType(), rawType, rawType.getGenericSuperclass()));
            rawType = typeToken.getRawType();
        }
        return linkedHashMap;
    }

    static abstract class BoundField {
        final boolean deserialized;
        final String name;
        final boolean serialized;

        abstract boolean isShouldNotNull();

        abstract void read(JsonReader reader, Object value) throws IllegalAccessException, IOException;

        abstract void write(JsonWriter writer, Object value) throws IllegalAccessException, IOException;

        abstract boolean writeField(Object value) throws IllegalAccessException, IOException;

        protected BoundField(String name, boolean serialized, boolean deserialized) {
            this.name = name;
            this.serialized = serialized;
            this.deserialized = deserialized;
        }
    }

    public static final class Adapter<T> extends TypeAdapter<T> {
        private final Map<String, BoundField> boundFields;
        private final ObjectConstructor<T> constructor;
        private Map<String, BoundField> notReadFields;

        @Override // io.dcloud.uts.gson.TypeAdapter
        public void reset() {
            this.notReadFields = new HashMap(this.boundFields);
        }

        Adapter(ObjectConstructor<T> constructor, Map<String, BoundField> boundFields) {
            this.constructor = constructor;
            this.boundFields = boundFields;
        }

        @Override // io.dcloud.uts.gson.TypeAdapter
        public T read(JsonReader in) throws IOException {
            if (in.peek() == JsonToken.NULL) {
                in.nextNull();
                return null;
            }
            T tConstruct = this.constructor.construct();
            reset();
            try {
                in.beginObject();
                while (in.hasNext()) {
                    String strNextName = in.nextName();
                    BoundField boundField = this.boundFields.get(strNextName);
                    if (boundField == null || !boundField.deserialized) {
                        in.skipValue();
                    } else {
                        boundField.read(in, tConstruct);
                        this.notReadFields.remove(strNextName);
                    }
                }
                in.endObject();
                if (!this.notReadFields.isEmpty()) {
                    Iterator<Map.Entry<String, BoundField>> it = this.notReadFields.entrySet().iterator();
                    while (it.hasNext()) {
                        BoundField value = it.next().getValue();
                        if (value != null && value.isShouldNotNull()) {
                            throw new JsonParseException("Value of non-nullable member " + value.name + "cannot be null");
                        }
                    }
                }
                return tConstruct;
            } catch (IllegalAccessException e) {
                throw new AssertionError(e);
            } catch (IllegalStateException e2) {
                throw new JsonSyntaxException(e2);
            }
        }

        @Override // io.dcloud.uts.gson.TypeAdapter
        public void write(JsonWriter out, T value) throws IOException {
            if (value == null) {
                out.nullValue();
                return;
            }
            out.beginObject();
            try {
                for (BoundField boundField : this.boundFields.values()) {
                    if (boundField.writeField(value)) {
                        out.name(boundField.name);
                        boundField.write(out, value);
                    }
                }
                out.endObject();
            } catch (IllegalAccessException e) {
                throw new AssertionError(e);
            }
        }
    }
}
