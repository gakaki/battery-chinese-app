.class public final enum Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
.super Ljava/lang/Enum;
.source "RouteSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DrivingStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AVOID_CONGESTION:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_CONGESTION_SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field public static final enum SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

.field private static final synthetic b:[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;


# instance fields
.field a:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 35
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v1, 0x0

    const-string v2, "DEFAULT"

    const/16 v3, 0x20

    invoke-direct {v0, v2, v1, v3}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 40
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v2, 0x1

    const-string v3, "AVOID_CONGESTION"

    const/16 v4, 0x21

    invoke-direct {v0, v3, v2, v4}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 45
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v3, 0x2

    const-string v4, "HIGHWAY_PRIORITY"

    const/16 v5, 0x22

    invoke-direct {v0, v4, v3, v5}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 50
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v4, 0x3

    const-string v5, "AVOID_HIGHWAY"

    const/16 v6, 0x23

    invoke-direct {v0, v5, v4, v6}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 55
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v5, 0x4

    const-string v6, "LESS_CHARGE"

    const/16 v7, 0x24

    invoke-direct {v0, v6, v5, v7}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 60
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v6, 0x5

    const-string v7, "ROAD_PRIORITY"

    const/16 v8, 0x25

    invoke-direct {v0, v7, v6, v8}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 65
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v7, 0x6

    const-string v8, "SPEED_PRIORITY"

    const/16 v9, 0x26

    invoke-direct {v0, v8, v7, v9}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 70
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v8, 0x7

    const-string v9, "AVOID_CONGESTION_HIGHWAY_PRIORITY"

    const/16 v10, 0x27

    invoke-direct {v0, v9, v8, v10}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 75
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v9, 0x8

    const-string v10, "AVOID_CONGESTION_AVOID_HIGHWAY"

    const/16 v11, 0x28

    invoke-direct {v0, v10, v9, v11}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 80
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v10, 0x9

    const-string v11, "AVOID_CONGESTION_LESS_CHARGE"

    const/16 v12, 0x29

    invoke-direct {v0, v11, v10, v12}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 85
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v11, 0xa

    const-string v12, "LESS_CHARGE_AVOID_HIGHWAY"

    const/16 v13, 0x2a

    invoke-direct {v0, v12, v11, v13}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 90
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v12, 0xb

    const-string v13, "AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY"

    const/16 v14, 0x2b

    invoke-direct {v0, v13, v12, v14}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 95
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v13, 0xc

    const-string v14, "AVOID_CONGESTION_ROAD_PRIORITY"

    const/16 v15, 0x2c

    invoke-direct {v0, v14, v13, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 100
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v14, 0xd

    const-string v15, "AVOID_CONGESTION_SPEED_PRIORITY"

    const/16 v13, 0x2d

    invoke-direct {v0, v15, v14, v13}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v13, 0xe

    new-array v13, v13, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 31
    sget-object v15, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v15, v13, v1

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v2

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v3

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v4

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v5

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v6

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v7

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v8

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v9

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v10

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v11

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    aput-object v1, v13, v12

    sget-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v2, 0xc

    aput-object v1, v13, v2

    aput-object v0, v13, v14

    sput-object v13, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->b:[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 104
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 105
    iput p3, p0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->a:I

    return-void
.end method

.method public static fromValue(I)Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    .locals 1

    .line 113
    invoke-static {}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->values()[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    move-result-object v0

    add-int/lit8 p0, p0, -0x20

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    .locals 1

    .line 31
    const-class v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    .locals 1

    .line 31
    sget-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->b:[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    invoke-virtual {v0}, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->a:I

    return v0
.end method
