package io.dcloud.uts.gson.internal.bind;

import io.dcloud.uts.UTSArray;
import io.dcloud.uts.UTSJSONObject;
import io.dcloud.uts.UTSNumber;
import io.dcloud.uts.gson.Gson;
import io.dcloud.uts.gson.ToNumberPolicy;
import io.dcloud.uts.gson.ToNumberStrategy;
import io.dcloud.uts.gson.TypeAdapter;
import io.dcloud.uts.gson.TypeAdapterFactory;
import io.dcloud.uts.gson.reflect.TypeToken;
import io.dcloud.uts.gson.stream.JsonReader;
import io.dcloud.uts.gson.stream.JsonToken;
import io.dcloud.uts.gson.stream.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class ObjectTypeAdapter extends TypeAdapter<Object> {
    private static final TypeAdapterFactory DOUBLE_FACTORY = newFactory(ToNumberPolicy.DOUBLE);
    private final Gson gson;
    private final ToNumberStrategy toNumberStrategy;

    private ObjectTypeAdapter(Gson gson, ToNumberStrategy toNumberStrategy) {
        this.gson = gson;
        this.toNumberStrategy = toNumberStrategy;
    }

    private static TypeAdapterFactory newFactory(final ToNumberStrategy toNumberStrategy) {
        return new TypeAdapterFactory() { // from class: io.dcloud.uts.gson.internal.bind.ObjectTypeAdapter.1
            @Override // io.dcloud.uts.gson.TypeAdapterFactory
            public <T> TypeAdapter<T> create(Gson gson, TypeToken<T> type) {
                if (type.getRawType() == Object.class) {
                    return new ObjectTypeAdapter(gson, toNumberStrategy);
                }
                return null;
            }
        };
    }

    public static TypeAdapterFactory getFactory(ToNumberStrategy toNumberStrategy) {
        return toNumberStrategy == ToNumberPolicy.DOUBLE ? DOUBLE_FACTORY : newFactory(toNumberStrategy);
    }

    /* JADX INFO: renamed from: io.dcloud.uts.gson.internal.bind.ObjectTypeAdapter$2 */
    static /* synthetic */ class C27722 {
        static final /* synthetic */ int[] $SwitchMap$io$dcloud$uts$gson$stream$JsonToken;

        static {
            int[] iArr = new int[JsonToken.values().length];
            $SwitchMap$io$dcloud$uts$gson$stream$JsonToken = iArr;
            try {
                iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$io$dcloud$uts$gson$stream$JsonToken[JsonToken.BEGIN_OBJECT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$io$dcloud$uts$gson$stream$JsonToken[JsonToken.STRING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$io$dcloud$uts$gson$stream$JsonToken[JsonToken.NUMBER.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$io$dcloud$uts$gson$stream$JsonToken[JsonToken.BOOLEAN.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$io$dcloud$uts$gson$stream$JsonToken[JsonToken.NULL.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    @Override // io.dcloud.uts.gson.TypeAdapter
    public Object read(JsonReader in) throws IOException {
        switch (C27722.$SwitchMap$io$dcloud$uts$gson$stream$JsonToken[in.peek().ordinal()]) {
            case 1:
                UTSArray uTSArray = new UTSArray();
                in.beginArray();
                while (in.hasNext()) {
                    uTSArray.add(read(in));
                }
                in.endArray();
                return uTSArray;
            case 2:
                UTSJSONObject uTSJSONObject = new UTSJSONObject();
                in.beginObject();
                while (in.hasNext()) {
                    String strNextName = in.nextName();
                    Object obj = read(in);
                    if (obj instanceof Number) {
                        uTSJSONObject.set(strNextName, new UTSNumber((Number) obj));
                    } else {
                        uTSJSONObject.set(strNextName, obj);
                    }
                }
                in.endObject();
                return uTSJSONObject;
            case 3:
                return in.nextString();
            case 4:
                return this.toNumberStrategy.readNumber(in);
            case 5:
                return Boolean.valueOf(in.nextBoolean());
            case 6:
                in.nextNull();
                return null;
            default:
                throw new IllegalStateException();
        }
    }

    @Override // io.dcloud.uts.gson.TypeAdapter
    public void write(JsonWriter out, Object value) throws IOException {
        if (value == null) {
            out.nullValue();
            return;
        }
        TypeAdapter adapter = this.gson.getAdapter(value.getClass());
        if (adapter instanceof ObjectTypeAdapter) {
            out.beginObject();
            out.endObject();
        } else {
            adapter.write(out, value);
        }
    }
}
