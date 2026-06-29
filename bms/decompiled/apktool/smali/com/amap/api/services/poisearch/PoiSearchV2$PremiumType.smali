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
    .locals 6

    .line 47
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const-string v1, ""

    const-string v2, "DEFAULT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 53
    new-instance v1, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const-string v2, "entirety_poi"

    const-string v4, "ENTIRETY"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->b:[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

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

    iput-object p3, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a:Ljava/lang/String;

    return-void
.end method

.method static a(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 3

    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->DEFAULT:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 66
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->ENTIRETY:Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 68
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    :cond_1
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 1

    const-class v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 41
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;
    .locals 1

    sget-object v0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->b:[Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    .line 41
    invoke-virtual {v0}, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;

    return-object v0
.end method


# virtual methods
.method final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiSearchV2$PremiumType;->a:Ljava/lang/String;

    return-object v0
.end method
