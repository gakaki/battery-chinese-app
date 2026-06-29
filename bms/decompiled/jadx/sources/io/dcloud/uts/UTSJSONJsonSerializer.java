package io.dcloud.uts;

import io.dcloud.uts.gson.Gson;
import io.dcloud.uts.gson.JsonArray;
import io.dcloud.uts.gson.JsonElement;
import io.dcloud.uts.gson.JsonObject;
import io.dcloud.uts.gson.JsonPrimitive;
import io.dcloud.uts.gson.JsonSerializationContext;
import io.dcloud.uts.gson.JsonSerializer;
import java.lang.reflect.Type;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UTSJSONObject.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J&\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u00022\b\u0010\u0007\u001a\u0004\u0018\u00010\b2\b\u0010\t\u001a\u0004\u0018\u00010\nH\u0016¨\u0006\u000b"}, m7526d2 = {"Lio/dcloud/uts/UTSJSONJsonSerializer;", "Lio/dcloud/uts/gson/JsonSerializer;", "Lio/dcloud/uts/UTSJSONObject;", "()V", "serialize", "Lio/dcloud/uts/gson/JsonElement;", "src", "typeOfSrc", "Ljava/lang/reflect/Type;", "context", "Lio/dcloud/uts/gson/JsonSerializationContext;", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class UTSJSONJsonSerializer implements JsonSerializer<UTSJSONObject> {
    @Override // io.dcloud.uts.gson.JsonSerializer
    public JsonElement serialize(UTSJSONObject src, Type typeOfSrc, JsonSerializationContext context) {
        if (src == null) {
            return new JsonPrimitive("");
        }
        if (src.isJSONArray()) {
            java.lang.Object objFromJson = new Gson().fromJson(src.toJSONObject().toJSONString(), (Class<java.lang.Object>) JsonArray.class);
            Intrinsics.checkNotNullExpressionValue(objFromJson, "{\n            val gsonSt…ay::class.java)\n        }");
            return (JsonElement) objFromJson;
        }
        java.lang.Object objFromJson2 = new Gson().fromJson(src.toJSONObject().toJSONString(), (Class<java.lang.Object>) JsonObject.class);
        Intrinsics.checkNotNullExpressionValue(objFromJson2, "{\n            val gsonSt…ct::class.java)\n        }");
        return (JsonElement) objFromJson2;
    }
}
