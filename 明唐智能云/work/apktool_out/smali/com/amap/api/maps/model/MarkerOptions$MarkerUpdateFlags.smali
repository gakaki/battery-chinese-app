.class public Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;
.super Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
.source "MarkerOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/MarkerOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "MarkerUpdateFlags"
.end annotation


# instance fields
.field protected bitmapDescriptorsUpdate:Z

.field protected gpsLatLngUpdate:Z

.field protected latlngUpdate:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 864
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;-><init>()V

    const/4 v0, 0x0

    .line 865
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->latlngUpdate:Z

    .line 866
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->gpsLatLngUpdate:Z

    .line 867
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->bitmapDescriptorsUpdate:Z

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 1

    .line 871
    invoke-super {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;->reset()V

    const/4 v0, 0x0

    .line 872
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->latlngUpdate:Z

    .line 873
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->gpsLatLngUpdate:Z

    .line 874
    iput-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->bitmapDescriptorsUpdate:Z

    return-void
.end method
