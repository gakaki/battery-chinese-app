.class public Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;
.super Ljava/lang/Object;
.source "AMap3DTileBuildingMaterialOptions.java"


# instance fields
.field public metallicFactor:F

.field public roughnessFactor:F

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;FF)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;->type:Ljava/lang/String;

    .line 20
    iput p2, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;->metallicFactor:F

    .line 21
    iput p3, p0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DTileBuildingMaterialOptions;->roughnessFactor:F

    return-void
.end method
