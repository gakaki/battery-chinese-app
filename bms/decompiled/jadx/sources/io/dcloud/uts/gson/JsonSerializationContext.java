package io.dcloud.uts.gson;

import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes2.dex */
public interface JsonSerializationContext {
    JsonElement serialize(Object src);

    JsonElement serialize(Object src, Type typeOfSrc);
}
