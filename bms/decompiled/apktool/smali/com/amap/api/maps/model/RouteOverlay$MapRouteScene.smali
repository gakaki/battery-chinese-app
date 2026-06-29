.class public final enum Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;
.super Ljava/lang/Enum;
.source "RouteOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/RouteOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MapRouteScene"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum CHARGE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum CIMMUTE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum HD:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum LIMIT:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum NORMAL:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum SHARE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

.field public static final enum WRONG:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 28
    new-instance v0, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->NORMAL:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 32
    new-instance v1, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v3, "CHARGE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->CHARGE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 36
    new-instance v3, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v5, "LIMIT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->LIMIT:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 40
    new-instance v5, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v7, "CIMMUTE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->CIMMUTE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 44
    new-instance v7, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v9, "WRONG"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->WRONG:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 48
    new-instance v9, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v11, "SHARE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->SHARE:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 52
    new-instance v11, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const-string v13, "HD"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->HD:Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    const/4 v13, 0x7

    new-array v13, v13, [Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    sput-object v13, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->$VALUES:[Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;
    .locals 1

    const-class v0, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 24
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;
    .locals 1

    sget-object v0, Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->$VALUES:[Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    .line 24
    invoke-virtual {v0}, [Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/maps/model/RouteOverlay$MapRouteScene;

    return-object v0
.end method
