.class public Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;
.super Ljava/lang/Object;
.source "AMap3DTileBuildingColor.java"


# instance fields
.field public color:I

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;->type:Ljava/lang/String;

    .line 18
    iput p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingColor;->color:I

    return-void
.end method
