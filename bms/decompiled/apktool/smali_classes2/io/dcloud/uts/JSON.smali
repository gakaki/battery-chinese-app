.class public final Lio/dcloud/uts/JSON;
.super Ljava/lang/Object;
.source "JSON.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/uts/JSON$JSON_SKIP_OBJECT;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nJSON.kt\nKotlin\n*S Kotlin\n*F\n+ 1 JSON.kt\nio/dcloud/uts/JSON\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,332:1\n66#1:333\n75#1,7:336\n66#1:343\n83#1,5:344\n75#1,7:349\n66#1:356\n83#1,5:357\n1855#2,2:334\n*S KotlinDebug\n*F\n+ 1 JSON.kt\nio/dcloud/uts/JSON\n*L\n81#1:333\n312#1:336,7\n312#1:343\n312#1:344,5\n325#1:349,7\n325#1:356\n325#1:357,5\n140#1:334,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001,B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\n\u001a\u0006\u0012\u0002\u0008\u00030\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0013\u001a\u00020\u0014J\"\u0010\u0012\u001a\u0004\u0018\u0001H\u0015\"\u0006\u0008\u0000\u0010\u0015\u0018\u00012\u0006\u0010\u0016\u001a\u00020\u0014H\u0087\u0008\u00a2\u0006\u0004\u0008\u0017\u0010\u0018J%\u0010\u0012\u001a\u0004\u0018\u0001H\u0015\"\u0004\u0008\u0000\u0010\u00152\u0006\u0010\u0016\u001a\u00020\u00142\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\u001aJ\u0014\u0010\u001b\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u000b2\u0006\u0010\u0013\u001a\u00020\u0014J&\u0010\u001b\u001a\n\u0012\u0004\u0012\u0002H\u0015\u0018\u00010\u000b\"\u0006\u0008\u0000\u0010\u0015\u0018\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0087\u0008\u00a2\u0006\u0002\u0008\u001cJ\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0013\u001a\u00020\u0014J\"\u0010\u001d\u001a\u0004\u0018\u0001H\u0015\"\u0006\u0008\u0000\u0010\u0015\u0018\u00012\u0006\u0010\u0013\u001a\u00020\u0014H\u0087\u0008\u00a2\u0006\u0004\u0008\u001e\u0010\u0018J3\u0010\u001f\u001a\u00020\u00142\u0008\u0010 \u001a\u0004\u0018\u00010\u00012\u000e\u0010!\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u000b2\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010\u0001H\u0007\u00a2\u0006\u0002\u0008#Jb\u0010\u001f\u001a\u00020\u00142\u0008\u0010 \u001a\u0004\u0018\u00010\u00012D\u0008\u0002\u0010$\u001a>\u0012\u0013\u0012\u00110\u0014\u00a2\u0006\u000c\u0008&\u0012\u0008\u0008\'\u0012\u0004\u0008\u0008((\u0012\u0015\u0012\u0013\u0018\u00010\u0001\u00a2\u0006\u000c\u0008&\u0012\u0008\u0008\'\u0012\u0004\u0008\u0008()\u0012\u0006\u0012\u0004\u0018\u00010\u0001\u0018\u00010%j\u0004\u0018\u0001`*2\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010\u0001J\"\u0010\u0012\u001a\u0002H\u0015\"\u0006\u0008\u0000\u0010\u0015\u0018\u0001*\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u0014H\u0086\u0008\u00a2\u0006\u0002\u0010+R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0016\u0010\u0007\u001a\n \t*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
    }
    d2 = {
        "Lio/dcloud/uts/JSON;",
        "",
        "()V",
        "cacheParseGson",
        "Lio/dcloud/uts/gson/Gson;",
        "getCacheParseGson",
        "()Lio/dcloud/uts/gson/Gson;",
        "hostAnyType",
        "Ljava/lang/reflect/Type;",
        "kotlin.jvm.PlatformType",
        "convertJSONArray",
        "Lio/dcloud/uts/UTSArray;",
        "jsonArray",
        "Lcom/alibaba/fastjson/JSONArray;",
        "convertJSONObject",
        "Lio/dcloud/uts/UTSJSONObject;",
        "inputObject",
        "Lcom/alibaba/fastjson/JSONObject;",
        "parse",
        "inputString",
        "",
        "T",
        "json",
        "parseType",
        "(Ljava/lang/String;)Ljava/lang/Object;",
        "typeOfT",
        "(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;",
        "parseArray",
        "parseArrayType",
        "parseObject",
        "parseObjectType",
        "stringify",
        "sourceInput",
        "replacerArray",
        "space",
        "stringify_replacerArray",
        "replacer",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "key",
        "value",
        "Lio/dcloud/uts/stringifyReplacer;",
        "(Lio/dcloud/uts/gson/Gson;Ljava/lang/String;)Ljava/lang/Object;",
        "JSON_SKIP_OBJECT",
        "utsplugin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lio/dcloud/uts/JSON;

.field private static final cacheParseGson:Lio/dcloud/uts/gson/Gson;

.field private static final hostAnyType:Ljava/lang/reflect/Type;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lio/dcloud/uts/JSON;

    invoke-direct {v0}, Lio/dcloud/uts/JSON;-><init>()V

    sput-object v0, Lio/dcloud/uts/JSON;->INSTANCE:Lio/dcloud/uts/JSON;

    .line 160
    new-instance v0, Lio/dcloud/uts/gson/GsonBuilder;

    invoke-direct {v0}, Lio/dcloud/uts/gson/GsonBuilder;-><init>()V

    .line 161
    sget-object v1, Lio/dcloud/uts/gson/ToNumberPolicy;->UTS_Number:Lio/dcloud/uts/gson/ToNumberPolicy;

    check-cast v1, Lio/dcloud/uts/gson/ToNumberStrategy;

    invoke-virtual {v0, v1}, Lio/dcloud/uts/gson/GsonBuilder;->setObjectToNumberStrategy(Lio/dcloud/uts/gson/ToNumberStrategy;)Lio/dcloud/uts/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lio/dcloud/uts/UTSJSONObject;

    check-cast v1, Ljava/lang/reflect/Type;

    .line 162
    new-instance v2, Lio/dcloud/uts/UTSJsonDeserializer;

    invoke-direct {v2}, Lio/dcloud/uts/UTSJsonDeserializer;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/dcloud/uts/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lio/dcloud/uts/gson/GsonBuilder;

    move-result-object v0

    .line 163
    invoke-virtual {v0}, Lio/dcloud/uts/gson/GsonBuilder;->create()Lio/dcloud/uts/gson/Gson;

    move-result-object v0

    const-string v1, "GsonBuilder()\n        .s\u2026izer())\n        .create()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lio/dcloud/uts/JSON;->cacheParseGson:Lio/dcloud/uts/gson/Gson;

    .line 165
    new-instance v0, Lio/dcloud/uts/JSON$hostAnyType$1;

    invoke-direct {v0}, Lio/dcloud/uts/JSON$hostAnyType$1;-><init>()V

    invoke-virtual {v0}, Lio/dcloud/uts/JSON$hostAnyType$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    sput-object v0, Lio/dcloud/uts/JSON;->hostAnyType:Ljava/lang/reflect/Type;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic stringify$default(Lio/dcloud/uts/JSON;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/String;
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    .line 222
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lio/dcloud/uts/JSON;->stringify(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic stringify_replacerArray$default(Lio/dcloud/uts/JSON;Ljava/lang/Object;Lio/dcloud/uts/UTSArray;Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 200
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/dcloud/uts/JSON;->stringify_replacerArray(Ljava/lang/Object;Lio/dcloud/uts/UTSArray;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final convertJSONArray(Lcom/alibaba/fastjson/JSONArray;)Lio/dcloud/uts/UTSArray;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/fastjson/JSONArray;",
            ")",
            "Lio/dcloud/uts/UTSArray<",
            "*>;"
        }
    .end annotation

    const-string v0, "jsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    new-instance v0, Lio/dcloud/uts/UTSArray;

    invoke-direct {v0}, Lio/dcloud/uts/UTSArray;-><init>()V

    .line 140
    check-cast p1, Ljava/lang/Iterable;

    .line 334
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 142
    instance-of v2, v1, Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "it"

    if-eqz v2, :cond_0

    sget-object v2, Lio/dcloud/uts/JSON;->INSTANCE:Lio/dcloud/uts/JSON;

    .line 143
    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v1}, Lio/dcloud/uts/JSON;->convertJSONObject(Lcom/alibaba/fastjson/JSONObject;)Lio/dcloud/uts/UTSJSONObject;

    move-result-object v1

    goto :goto_1

    .line 146
    :cond_0
    instance-of v2, v1, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v2, :cond_1

    sget-object v2, Lio/dcloud/uts/JSON;->INSTANCE:Lio/dcloud/uts/JSON;

    .line 147
    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v2, v1}, Lio/dcloud/uts/JSON;->convertJSONArray(Lcom/alibaba/fastjson/JSONArray;)Lio/dcloud/uts/UTSArray;

    move-result-object v1

    .line 154
    :cond_1
    :goto_1
    invoke-virtual {v0, v1}, Lio/dcloud/uts/UTSArray;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public final convertJSONObject(Lcom/alibaba/fastjson/JSONObject;)Lio/dcloud/uts/UTSJSONObject;
    .locals 4

    const-string v0, "inputObject"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    new-instance v0, Lio/dcloud/uts/UTSJSONObject;

    invoke-direct {v0}, Lio/dcloud/uts/UTSJSONObject;-><init>()V

    .line 118
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONObject;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 119
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 120
    instance-of v3, v2, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v3, :cond_0

    .line 121
    invoke-virtual {v0}, Lio/dcloud/uts/UTSJSONObject;->getDynamicJSONFields()Lio/dcloud/uts/gson/internal/LinkedTreeMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p0, v2}, Lio/dcloud/uts/JSON;->convertJSONObject(Lcom/alibaba/fastjson/JSONObject;)Lio/dcloud/uts/UTSJSONObject;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 122
    :cond_0
    instance-of v3, v2, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v3, :cond_1

    .line 123
    invoke-virtual {v0}, Lio/dcloud/uts/UTSJSONObject;->getDynamicJSONFields()Lio/dcloud/uts/gson/internal/LinkedTreeMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v2, Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p0, v2}, Lio/dcloud/uts/JSON;->convertJSONArray(Lcom/alibaba/fastjson/JSONArray;)Lio/dcloud/uts/UTSArray;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 125
    :cond_1
    invoke-virtual {v0}, Lio/dcloud/uts/UTSJSONObject;->getDynamicJSONFields()Lio/dcloud/uts/gson/internal/LinkedTreeMap;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public final getCacheParseGson()Lio/dcloud/uts/gson/Gson;
    .locals 1

    sget-object v0, Lio/dcloud/uts/JSON;->cacheParseGson:Lio/dcloud/uts/gson/Gson;

    return-object v0
.end method

.method public final synthetic parse(Lio/dcloud/uts/gson/Gson;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/dcloud/uts/gson/Gson;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "json"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->needClassReification()V

    new-instance v0, Lio/dcloud/uts/JSON$parse$1;

    invoke-direct {v0}, Lio/dcloud/uts/JSON$parse$1;-><init>()V

    invoke-virtual {v0}, Lio/dcloud/uts/JSON$parse$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final parse(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    const-string v0, "inputString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentThread().name"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object p1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "JSON.parse error: input text is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3

    :cond_0
    :try_start_0
    sget-object v0, Lio/dcloud/uts/JSON;->cacheParseGson:Lio/dcloud/uts/gson/Gson;

    sget-object v1, Lio/dcloud/uts/JSON;->hostAnyType:Ljava/lang/reflect/Type;

    .line 189
    invoke-virtual {v0, p1, v1}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 191
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object v3
.end method

.method public final parse(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation

    const-string v0, "json"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentThread().name"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    sget-object v0, Lio/dcloud/uts/JSON;->cacheParseGson:Lio/dcloud/uts/gson/Gson;

    .line 103
    invoke-virtual {v0, p1, p2}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 106
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object p2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object v3
.end method

.method public final parseArray(Ljava/lang/String;)Lio/dcloud/uts/UTSArray;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/dcloud/uts/UTSArray<",
            "*>;"
        }
    .end annotation

    const-string v0, "inputString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 316
    invoke-virtual {p0, p1}, Lio/dcloud/uts/JSON;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 317
    :cond_0
    instance-of v1, p1, Lio/dcloud/uts/UTSArray;

    if-eqz v1, :cond_1

    .line 318
    check-cast p1, Lio/dcloud/uts/UTSArray;

    return-object p1

    :cond_1
    return-object v0
.end method

.method public final synthetic parseArrayType(Ljava/lang/String;)Lio/dcloud/uts/UTSArray;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lio/dcloud/uts/UTSArray<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "inputString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 349
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentThread().name"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/uts/JSON;->getCacheParseGson()Lio/dcloud/uts/gson/Gson;

    move-result-object v0

    .line 356
    new-instance v1, Lio/dcloud/uts/JSON$parseArray$$inlined$parseType$1;

    invoke-direct {v1}, Lio/dcloud/uts/JSON$parseArray$$inlined$parseType$1;-><init>()V

    invoke-virtual {v1}, Lio/dcloud/uts/JSON$parseArray$$inlined$parseType$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 359
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v3

    .line 325
    :goto_0
    check-cast p1, Lio/dcloud/uts/UTSArray;

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object v3
.end method

.method public final parseObject(Ljava/lang/String;)Lio/dcloud/uts/UTSJSONObject;
    .locals 2

    const-string v0, "inputString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 303
    invoke-virtual {p0, p1}, Lio/dcloud/uts/JSON;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 304
    :cond_0
    instance-of v1, p1, Lio/dcloud/uts/UTSJSONObject;

    if-eqz v1, :cond_1

    .line 305
    check-cast p1, Lio/dcloud/uts/UTSJSONObject;

    return-object p1

    :cond_1
    return-object v0
.end method

.method public final synthetic parseObjectType(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const-string v0, "inputString"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentThread().name"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/uts/JSON;->getCacheParseGson()Lio/dcloud/uts/gson/Gson;

    move-result-object v0

    .line 343
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->needClassReification()V

    new-instance v1, Lio/dcloud/uts/JSON$parseObject$$inlined$parseType$1;

    invoke-direct {v1}, Lio/dcloud/uts/JSON$parseObject$$inlined$parseType$1;-><init>()V

    invoke-virtual {v1}, Lio/dcloud/uts/JSON$parseObject$$inlined$parseType$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 346
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v3

    :goto_0
    if-nez p1, :cond_0

    return-object v3

    :cond_0
    return-object p1
.end method

.method public final synthetic parseType(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const-string v0, "json"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "currentThread().name"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/uts/JSON;->getCacheParseGson()Lio/dcloud/uts/gson/Gson;

    move-result-object v0

    .line 333
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->needClassReification()V

    new-instance v1, Lio/dcloud/uts/JSON$parse$$inlined$parse$1;

    invoke-direct {v1}, Lio/dcloud/uts/JSON$parse$$inlined$parse$1;-><init>()V

    invoke-virtual {v1}, Lio/dcloud/uts/JSON$parse$$inlined$parse$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lio/dcloud/uts/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 85
    invoke-static {}, Lio/dcloud/uts/ObjectKt;->getGlobalError()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object v3
.end method

.method public final stringify(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p2, :cond_0

    const-string v0, ""

    .line 228
    invoke-interface {p2, v0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :cond_0
    const-string v0, "INSTANCE.toString()"

    if-nez p1, :cond_1

    .line 232
    sget-object p1, Lio/dcloud/uts/gson/JsonNull;->INSTANCE:Lio/dcloud/uts/gson/JsonNull;

    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonNull;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 236
    :cond_1
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_5

    .line 238
    sget-object p2, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    invoke-virtual {p2, p1}, Lio/dcloud/uts/UTSNumber$Companion;->isNaN(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 239
    sget-object p1, Lio/dcloud/uts/gson/JsonNull;->INSTANCE:Lio/dcloud/uts/gson/JsonNull;

    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonNull;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_2
    const-wide/high16 p2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 241
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const/high16 p2, 0x7f800000    # Float.POSITIVE_INFINITY

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const-wide/high16 p2, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const/high16 p2, -0x800000    # Float.NEGATIVE_INFINITY

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    .line 249
    :cond_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 242
    :cond_4
    :goto_0
    sget-object p1, Lio/dcloud/uts/gson/JsonNull;->INSTANCE:Lio/dcloud/uts/gson/JsonNull;

    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonNull;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 252
    :cond_5
    instance-of v1, p1, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v1, :cond_6

    .line 253
    check-cast p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "inputObject.toJSONString()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 257
    :cond_6
    new-instance v1, Lio/dcloud/uts/android/UTSGsonEncoder;

    invoke-direct {v1}, Lio/dcloud/uts/android/UTSGsonEncoder;-><init>()V

    invoke-virtual {v1, p1, p2}, Lio/dcloud/uts/android/UTSGsonEncoder;->encode(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Lio/dcloud/uts/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_7

    sget-object p1, Lio/dcloud/uts/gson/JsonNull;->INSTANCE:Lio/dcloud/uts/gson/JsonNull;

    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonNull;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_7
    const-string p2, "gsonTree.toString()"

    if-nez p3, :cond_8

    .line 260
    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 264
    :cond_8
    instance-of v0, p3, Ljava/lang/Number;

    const/16 v1, 0xa

    if-eqz v0, :cond_b

    .line 265
    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-lez p2, :cond_a

    if-le p2, v1, :cond_9

    goto :goto_1

    :cond_9
    move v1, p2

    .line 271
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    const-string p3, " "

    invoke-static {p3, p2}, Lio/dcloud/uts/StringKt;->repeat(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p2

    .line 272
    invoke-virtual {p1, p2}, Lio/dcloud/uts/gson/JsonElement;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "{\n                      \u2026tr)\n                    }"

    .line 266
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    .line 274
    :cond_a
    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p2, "{\n                      \u2026g()\n                    }"

    .line 273
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    return-object p1

    .line 278
    :cond_b
    instance-of v0, p3, Ljava/lang/String;

    if-eqz v0, :cond_d

    .line 279
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, v1, :cond_c

    const/4 p2, 0x0

    .line 280
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-static {p3, p2, v0}, Lio/dcloud/uts/StringKt;->substring(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p3

    .line 284
    :cond_c
    invoke-virtual {p1, p3}, Lio/dcloud/uts/gson/JsonElement;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "gsonTree.toString(spaceStr)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 288
    :cond_d
    invoke-virtual {p1}, Lio/dcloud/uts/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final stringify_replacerArray(Ljava/lang/Object;Lio/dcloud/uts/UTSArray;Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lio/dcloud/uts/UTSArray<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "replacerArray"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    new-instance v0, Lio/dcloud/uts/JSON$stringify$replacer$1;

    invoke-direct {v0, p2}, Lio/dcloud/uts/JSON$stringify$replacer$1;-><init>(Lio/dcloud/uts/UTSArray;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    .line 218
    invoke-virtual {p0, p1, v0, p3}, Lio/dcloud/uts/JSON;->stringify(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
