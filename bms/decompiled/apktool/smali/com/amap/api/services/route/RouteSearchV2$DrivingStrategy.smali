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
    .locals 17

    .line 35
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v1, 0x20

    const-string v2, "DEFAULT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 40
    new-instance v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v2, 0x21

    const-string v4, "AVOID_CONGESTION"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 45
    new-instance v2, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v4, 0x22

    const-string v6, "HIGHWAY_PRIORITY"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 50
    new-instance v4, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v6, 0x23

    const-string v8, "AVOID_HIGHWAY"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 55
    new-instance v6, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v8, 0x24

    const-string v10, "LESS_CHARGE"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 60
    new-instance v8, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v10, 0x25

    const-string v12, "ROAD_PRIORITY"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 65
    new-instance v10, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v12, 0x26

    const-string v14, "SPEED_PRIORITY"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 70
    new-instance v12, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v14, 0x27

    const-string v15, "AVOID_CONGESTION_HIGHWAY_PRIORITY"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_HIGHWAY_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 75
    new-instance v14, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x28

    const-string v13, "AVOID_CONGESTION_AVOID_HIGHWAY"

    const/16 v11, 0x8

    invoke-direct {v14, v13, v11, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 80
    new-instance v13, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x29

    const-string v11, "AVOID_CONGESTION_LESS_CHARGE"

    const/16 v9, 0x9

    invoke-direct {v13, v11, v9, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 85
    new-instance v11, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x2a

    const-string v9, "LESS_CHARGE_AVOID_HIGHWAY"

    const/16 v7, 0xa

    invoke-direct {v11, v9, v7, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 90
    new-instance v9, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x2b

    const-string v7, "AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY"

    const/16 v5, 0xb

    invoke-direct {v9, v7, v5, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_LESS_CHARGE_AVOID_HIGHWAY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 95
    new-instance v7, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x2c

    const-string v5, "AVOID_CONGESTION_ROAD_PRIORITY"

    const/16 v3, 0xc

    invoke-direct {v7, v5, v3, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_ROAD_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 100
    new-instance v5, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v15, 0x2d

    const-string v3, "AVOID_CONGESTION_SPEED_PRIORITY"

    move-object/from16 v16, v7

    const/16 v7, 0xd

    invoke-direct {v5, v3, v7, v15}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->AVOID_CONGESTION_SPEED_PRIORITY:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/16 v3, 0xe

    new-array v3, v3, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    const/4 v15, 0x0

    aput-object v0, v3, v15

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const/4 v0, 0x3

    aput-object v4, v3, v0

    const/4 v0, 0x4

    aput-object v6, v3, v0

    const/4 v0, 0x5

    aput-object v8, v3, v0

    const/4 v0, 0x6

    aput-object v10, v3, v0

    const/4 v0, 0x7

    aput-object v12, v3, v0

    const/16 v0, 0x8

    aput-object v14, v3, v0

    const/16 v0, 0x9

    aput-object v13, v3, v0

    const/16 v0, 0xa

    aput-object v11, v3, v0

    const/16 v0, 0xb

    aput-object v9, v3, v0

    const/16 v0, 0xc

    aput-object v16, v3, v0

    aput-object v5, v3, v7

    sput-object v3, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->b:[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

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

    const-class v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 31
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    return-object p0
.end method

.method public static values()[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    .locals 1

    sget-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->b:[Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    .line 31
    invoke-virtual {v0}, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->a:I

    return v0
.end method
