.class public Lcom/mtxny/ibms/util/GsonUtil;
.super Ljava/lang/Object;
.source "GsonUtil.java"


# static fields
.field private static gson:Lcom/google/gson/Gson;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    if-nez v0, :cond_0

    .line 17
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    sput-object v0, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    :cond_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GsonString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 47
    sget-object v0, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static GsonToList(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 62
    sget-object p1, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    if-eqz p1, :cond_0

    .line 63
    new-instance v0, Lcom/mtxny/ibms/util/GsonUtil$1;

    invoke-direct {v0}, Lcom/mtxny/ibms/util/GsonUtil$1;-><init>()V

    .line 64
    invoke-virtual {v0}, Lcom/mtxny/ibms/util/GsonUtil$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 63
    invoke-virtual {p1, p0, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static GsonToListMaps(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TT;>;>;"
        }
    .end annotation

    .line 77
    sget-object v0, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    if-eqz v0, :cond_0

    .line 78
    new-instance v1, Lcom/mtxny/ibms/util/GsonUtil$2;

    invoke-direct {v1}, Lcom/mtxny/ibms/util/GsonUtil$2;-><init>()V

    .line 80
    invoke-virtual {v1}, Lcom/mtxny/ibms/util/GsonUtil$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 78
    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static GsonToMaps(Ljava/lang/String;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TT;>;"
        }
    .end annotation

    .line 93
    sget-object v0, Lcom/mtxny/ibms/util/GsonUtil;->gson:Lcom/google/gson/Gson;

    if-eqz v0, :cond_0

    .line 94
    new-instance v1, Lcom/mtxny/ibms/util/GsonUtil$3;

    invoke-direct {v1}, Lcom/mtxny/ibms/util/GsonUtil$3;-><init>()V

    .line 95
    invoke-virtual {v1}, Lcom/mtxny/ibms/util/GsonUtil$3;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 94
    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
