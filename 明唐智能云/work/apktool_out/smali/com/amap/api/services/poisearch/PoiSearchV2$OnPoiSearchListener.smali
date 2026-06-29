.class public interface abstract Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;
.super Ljava/lang/Object;
.source "PoiSearchV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/poisearch/PoiSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPoiSearchListener"
.end annotation


# virtual methods
.method public abstract onPoiItemSearched(Lcom/amap/api/services/core/PoiItemV2;I)V
.end method

.method public abstract onPoiSearched(Lcom/amap/api/services/poisearch/PoiResultV2;I)V
.end method
