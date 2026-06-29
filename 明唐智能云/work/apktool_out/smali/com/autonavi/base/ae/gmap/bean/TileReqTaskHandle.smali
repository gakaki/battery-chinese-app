.class public Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;
.super Ljava/lang/Object;
.source "TileReqTaskHandle.java"


# instance fields
.field nativeObj:J

.field status:I

.field tile:Lcom/amap/api/maps/model/Tile;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finish(Lcom/amap/api/maps/model/Tile;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;->tile:Lcom/amap/api/maps/model/Tile;

    return-void
.end method
