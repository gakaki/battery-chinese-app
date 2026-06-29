package io.dcloud.uts.gson.internal;

import io.dcloud.uts.gson.ExclusionStrategy;
import io.dcloud.uts.gson.FieldAttributes;
import io.dcloud.uts.gson.Gson;
import io.dcloud.uts.gson.TypeAdapter;
import io.dcloud.uts.gson.TypeAdapterFactory;
import io.dcloud.uts.gson.annotations.Expose;
import io.dcloud.uts.gson.annotations.Since;
import io.dcloud.uts.gson.annotations.Until;
import io.dcloud.uts.gson.reflect.TypeToken;
import io.dcloud.uts.gson.stream.JsonReader;
import io.dcloud.uts.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class Excluder implements TypeAdapterFactory, Cloneable {
    public static final Excluder DEFAULT = new Excluder();
    private static final double IGNORE_VERSIONS = -1.0d;
    private boolean requireExpose;
    private double version = IGNORE_VERSIONS;
    private int modifiers = 136;
    private boolean serializeInnerClasses = true;
    private List<ExclusionStrategy> serializationStrategies = Collections.emptyList();
    private List<ExclusionStrategy> deserializationStrategies = Collections.emptyList();

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public Excluder m7869clone() {
        try {
            return (Excluder) super.clone();
        } catch (CloneNotSupportedException e) {
            throw new AssertionError(e);
        }
    }

    public Excluder withVersion(double ignoreVersionsAfter) {
        Excluder excluderM7869clone = m7869clone();
        excluderM7869clone.version = ignoreVersionsAfter;
        return excluderM7869clone;
    }

    public Excluder withModifiers(int... modifiers) {
        Excluder excluderM7869clone = m7869clone();
        excluderM7869clone.modifiers = 0;
        for (int i : modifiers) {
            excluderM7869clone.modifiers = i | excluderM7869clone.modifiers;
        }
        return excluderM7869clone;
    }

    public Excluder disableInnerClassSerialization() {
        Excluder excluderM7869clone = m7869clone();
        excluderM7869clone.serializeInnerClasses = false;
        return excluderM7869clone;
    }

    public Excluder excludeFieldsWithoutExposeAnnotation() {
        Excluder excluderM7869clone = m7869clone();
        excluderM7869clone.requireExpose = true;
        return excluderM7869clone;
    }

    public Excluder withExclusionStrategy(ExclusionStrategy exclusionStrategy, boolean serialization, boolean deserialization) {
        Excluder excluderM7869clone = m7869clone();
        if (serialization) {
            ArrayList arrayList = new ArrayList(this.serializationStrategies);
            excluderM7869clone.serializationStrategies = arrayList;
            arrayList.add(exclusionStrategy);
        }
        if (deserialization) {
            ArrayList arrayList2 = new ArrayList(this.deserializationStrategies);
            excluderM7869clone.deserializationStrategies = arrayList2;
            arrayList2.add(exclusionStrategy);
        }
        return excluderM7869clone;
    }

    @Override // io.dcloud.uts.gson.TypeAdapterFactory
    public <T> TypeAdapter<T> create(final Gson gson, final TypeToken<T> type) {
        Class<? super T> rawType = type.getRawType();
        boolean zExcludeClassChecks = excludeClassChecks(rawType);
        final boolean z = zExcludeClassChecks || excludeClassInStrategy(rawType, true);
        final boolean z2 = zExcludeClassChecks || excludeClassInStrategy(rawType, false);
        if (z || z2) {
            return new TypeAdapter<T>() { // from class: io.dcloud.uts.gson.internal.Excluder.1
                private TypeAdapter<T> delegate;

                @Override // io.dcloud.uts.gson.TypeAdapter
                public T read(JsonReader in) throws IOException {
                    if (z2) {
                        in.skipValue();
                        return null;
                    }
                    return delegate().read(in);
                }

                @Override // io.dcloud.uts.gson.TypeAdapter
                public void write(JsonWriter out, T value) throws IOException {
                    if (z) {
                        out.nullValue();
                    } else {
                        delegate().write(out, value);
                    }
                }

                private TypeAdapter<T> delegate() {
                    TypeAdapter<T> typeAdapter = this.delegate;
                    if (typeAdapter != null) {
                        return typeAdapter;
                    }
                    TypeAdapter<T> delegateAdapter = gson.getDelegateAdapter(Excluder.this, type);
                    this.delegate = delegateAdapter;
                    return delegateAdapter;
                }
            };
        }
        return null;
    }

    public boolean excludeField(Field field, boolean serialize) {
        Expose expose;
        if ((this.modifiers & field.getModifiers()) != 0) {
            return true;
        }
        if ((this.version != IGNORE_VERSIONS && !isValidVersion((Since) field.getAnnotation(Since.class), (Until) field.getAnnotation(Until.class))) || field.isSynthetic()) {
            return true;
        }
        if (this.requireExpose && ((expose = (Expose) field.getAnnotation(Expose.class)) == null || (!serialize ? expose.deserialize() : expose.serialize()))) {
            return true;
        }
        if ((!this.serializeInnerClasses && isInnerClass(field.getType())) || isAnonymousOrNonStaticLocal(field.getType())) {
            return true;
        }
        List<ExclusionStrategy> list = serialize ? this.serializationStrategies : this.deserializationStrategies;
        if (list.isEmpty()) {
            return false;
        }
        FieldAttributes fieldAttributes = new FieldAttributes(field);
        Iterator<ExclusionStrategy> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().shouldSkipField(fieldAttributes)) {
                return true;
            }
        }
        return false;
    }

    private boolean excludeClassChecks(Class<?> clazz) {
        if (this.version == IGNORE_VERSIONS || isValidVersion((Since) clazz.getAnnotation(Since.class), (Until) clazz.getAnnotation(Until.class))) {
            return (!this.serializeInnerClasses && isInnerClass(clazz)) || isAnonymousOrNonStaticLocal(clazz);
        }
        return true;
    }

    public boolean excludeClass(Class<?> clazz, boolean serialize) {
        return excludeClassChecks(clazz) || excludeClassInStrategy(clazz, serialize);
    }

    private boolean excludeClassInStrategy(Class<?> clazz, boolean serialize) {
        Iterator<ExclusionStrategy> it = (serialize ? this.serializationStrategies : this.deserializationStrategies).iterator();
        while (it.hasNext()) {
            if (it.next().shouldSkipClass(clazz)) {
                return true;
            }
        }
        return false;
    }

    private boolean isAnonymousOrNonStaticLocal(Class<?> clazz) {
        return (Enum.class.isAssignableFrom(clazz) || isStatic(clazz) || (!clazz.isAnonymousClass() && !clazz.isLocalClass())) ? false : true;
    }

    private boolean isInnerClass(Class<?> clazz) {
        return clazz.isMemberClass() && !isStatic(clazz);
    }

    private boolean isStatic(Class<?> clazz) {
        return (clazz.getModifiers() & 8) != 0;
    }

    private boolean isValidVersion(Since since, Until until) {
        return isValidSince(since) && isValidUntil(until);
    }

    private boolean isValidSince(Since annotation) {
        return annotation == null || annotation.value() <= this.version;
    }

    private boolean isValidUntil(Until annotation) {
        return annotation == null || annotation.value() > this.version;
    }
}
