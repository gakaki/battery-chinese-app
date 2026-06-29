.class public Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;
.super Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
.source "PolylineOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/PolylineOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "PolylineUpdateFlags"
.end annotation


# instance fields
.field protected eraseUpdate:Z

.field protected footPrintBDUpdate:Z

.field protected isColorValuesUpdated:Z

.field protected isCustomIndexesUpdated:Z

.field protected isCustomTextureListUpdated:Z

.field protected isPointsUpdated:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 1054
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;-><init>()V

    const/4 v0, 0x0

    .line 1055
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z

    .line 1056
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomIndexesUpdated:Z

    .line 1057
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomTextureListUpdated:Z

    .line 1058
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isColorValuesUpdated:Z

    .line 1059
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->footPrintBDUpdate:Z

    .line 1060
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->eraseUpdate:Z

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 1

    .line 1064
    invoke-super {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;->reset()V

    const/4 v0, 0x0

    .line 1065
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isPointsUpdated:Z

    .line 1066
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomIndexesUpdated:Z

    .line 1067
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isCustomTextureListUpdated:Z

    .line 1068
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->isColorValuesUpdated:Z

    .line 1069
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->footPrintBDUpdate:Z

    .line 1070
    iput-boolean v0, p0, Lcom/amap/api/maps/model/PolylineOptions$PolylineUpdateFlags;->eraseUpdate:Z

    return-void
.end method
