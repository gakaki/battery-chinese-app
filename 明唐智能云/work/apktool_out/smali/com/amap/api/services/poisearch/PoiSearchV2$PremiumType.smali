.class public final enum Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
.super Ljava/lang/Enum;
.source "PoiSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/poisearch/PoiSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PremiumType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

.field public static final enum ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

.field private static final synthetic b:[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 47
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const/4 v1, 0x0

    const-string v2, "DEFAULT"

    const-string v3, ""

    invoke-direct {v0, v2, v1, v3}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 53
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const/4 v2, 0x1

    const-string v3, "ENTIRETY"

    const-string v4, "entirety_poi"

    invoke-direct {v0, v3, v2, v4}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 41
    sget-object v4, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->b:[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 58
    iput-object p3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a:Ljava/lang/String;

    return-void
.end method

.method static a(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 1

    .line 66
    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    sget-object p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object p0

    .line 68
    :cond_0
    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 69
    sget-object p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object p0

    .line 71
    :cond_1
    sget-object p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 1

    .line 41
    const-class v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 1

    .line 41
    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->b:[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    invoke-virtual {v0}, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object v0
.end method


# virtual methods
.method final a()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a:Ljava/lang/String;

    return-object v0
.end method
