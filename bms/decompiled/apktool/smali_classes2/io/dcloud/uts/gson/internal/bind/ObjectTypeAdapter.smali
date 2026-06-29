.class public final Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;
.super Lio/dcloud/uts/gson/TypeAdapter;
.source "ObjectTypeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/dcloud/uts/gson/TypeAdapter<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final DOUBLE_FACTORY:Lio/dcloud/uts/gson/TypeAdapterFactory;


# instance fields
.field private final gson:Lio/dcloud/uts/gson/Gson;

.field private final toNumberStrategy:Lio/dcloud/uts/gson/ToNumberStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    sget-object v0, Lio/dcloud/uts/gson/ToNumberPolicy;->DOUBLE:Lio/dcloud/uts/gson/ToNumberPolicy;

    invoke-static {v0}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->newFactory(Lio/dcloud/uts/gson/ToNumberStrategy;)Lio/dcloud/uts/gson/TypeAdapterFactory;

    move-result-object v0

    sput-object v0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->DOUBLE_FACTORY:Lio/dcloud/uts/gson/TypeAdapterFactory;

    return-void
.end method

.method private constructor <init>(Lio/dcloud/uts/gson/Gson;Lio/dcloud/uts/gson/ToNumberStrategy;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "gson",
            "toNumberStrategy"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Lio/dcloud/uts/gson/TypeAdapter;-><init>()V

    iput-object p1, p0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->gson:Lio/dcloud/uts/gson/Gson;

    iput-object p2, p0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->toNumberStrategy:Lio/dcloud/uts/gson/ToNumberStrategy;

    return-void
.end method

.method synthetic constructor <init>(Lio/dcloud/uts/gson/Gson;Lio/dcloud/uts/gson/ToNumberStrategy;Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter$1;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;-><init>(Lio/dcloud/uts/gson/Gson;Lio/dcloud/uts/gson/ToNumberStrategy;)V

    return-void
.end method

.method public static getFactory(Lio/dcloud/uts/gson/ToNumberStrategy;)Lio/dcloud/uts/gson/TypeAdapterFactory;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "toNumberStrategy"
        }
    .end annotation

    .line 71
    sget-object v0, Lio/dcloud/uts/gson/ToNumberPolicy;->DOUBLE:Lio/dcloud/uts/gson/ToNumberPolicy;

    if-ne p0, v0, :cond_0

    sget-object p0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->DOUBLE_FACTORY:Lio/dcloud/uts/gson/TypeAdapterFactory;

    return-object p0

    .line 74
    :cond_0
    invoke-static {p0}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->newFactory(Lio/dcloud/uts/gson/ToNumberStrategy;)Lio/dcloud/uts/gson/TypeAdapterFactory;

    move-result-object p0

    return-object p0
.end method

.method private static newFactory(Lio/dcloud/uts/gson/ToNumberStrategy;)Lio/dcloud/uts/gson/TypeAdapterFactory;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "toNumberStrategy"
        }
    .end annotation

    .line 59
    new-instance v0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter$1;

    invoke-direct {v0, p0}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter$1;-><init>(Lio/dcloud/uts/gson/ToNumberStrategy;)V

    return-object v0
.end method


# virtual methods
.method public read(Lio/dcloud/uts/gson/stream/JsonReader;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "in"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->peek()Lio/dcloud/uts/gson/stream/JsonToken;

    move-result-object v0

    .line 80
    sget-object v1, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter$2;->$SwitchMap$io$dcloud$uts$gson$stream$JsonToken:[I

    invoke-virtual {v0}, Lio/dcloud/uts/gson/stream/JsonToken;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    .line 131
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 127
    :pswitch_0
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->nextNull()V

    const/4 p1, 0x0

    return-object p1

    .line 124
    :pswitch_1
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->nextBoolean()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2
    iget-object v0, p0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->toNumberStrategy:Lio/dcloud/uts/gson/ToNumberStrategy;

    .line 121
    invoke-interface {v0, p1}, Lio/dcloud/uts/gson/ToNumberStrategy;->readNumber(Lio/dcloud/uts/gson/stream/JsonReader;)Ljava/lang/Number;

    move-result-object p1

    return-object p1

    .line 118
    :pswitch_3
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 93
    :pswitch_4
    new-instance v0, Lio/dcloud/uts/UTSJSONObject;

    invoke-direct {v0}, Lio/dcloud/uts/UTSJSONObject;-><init>()V

    .line 94
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->beginObject()V

    .line 95
    :goto_0
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 100
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-virtual {p0, p1}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->read(Lio/dcloud/uts/gson/stream/JsonReader;)Ljava/lang/Object;

    move-result-object v2

    .line 102
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_0

    .line 104
    new-instance v3, Lio/dcloud/uts/UTSNumber;

    check-cast v2, Ljava/lang/Number;

    invoke-direct {v3, v2}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    .line 105
    invoke-virtual {v0, v1, v3}, Lio/dcloud/uts/UTSJSONObject;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 107
    :cond_0
    invoke-virtual {v0, v1, v2}, Lio/dcloud/uts/UTSJSONObject;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 111
    :cond_1
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->endObject()V

    return-object v0

    .line 82
    :pswitch_5
    new-instance v0, Lio/dcloud/uts/UTSArray;

    invoke-direct {v0}, Lio/dcloud/uts/UTSArray;-><init>()V

    .line 83
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->beginArray()V

    .line 84
    :goto_1
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 85
    invoke-virtual {p0, p1}, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->read(Lio/dcloud/uts/gson/stream/JsonReader;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/uts/UTSArray;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 87
    :cond_2
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonReader;->endArray()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public write(Lio/dcloud/uts/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "out",
            "value"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_0

    .line 138
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonWriter;->nullValue()Lio/dcloud/uts/gson/stream/JsonWriter;

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;->gson:Lio/dcloud/uts/gson/Gson;

    .line 142
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/uts/gson/Gson;->getAdapter(Ljava/lang/Class;)Lio/dcloud/uts/gson/TypeAdapter;

    move-result-object v0

    .line 143
    instance-of v1, v0, Lio/dcloud/uts/gson/internal/bind/ObjectTypeAdapter;

    if-eqz v1, :cond_1

    .line 144
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonWriter;->beginObject()Lio/dcloud/uts/gson/stream/JsonWriter;

    .line 145
    invoke-virtual {p1}, Lio/dcloud/uts/gson/stream/JsonWriter;->endObject()Lio/dcloud/uts/gson/stream/JsonWriter;

    return-void

    .line 149
    :cond_1
    invoke-virtual {v0, p1, p2}, Lio/dcloud/uts/gson/TypeAdapter;->write(Lio/dcloud/uts/gson/stream/JsonWriter;Ljava/lang/Object;)V

    return-void
.end method
