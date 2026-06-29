.class final Lcom/amap/api/col/3sl/m$14;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Z

.field final synthetic e:[Lcom/autonavi/base/ae/gmap/style/StyleItem;

.field final synthetic f:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$14;->f:Lcom/amap/api/col/3sl/m;

    iput p2, p0, Lcom/amap/api/col/3sl/m$14;->a:I

    iput p3, p0, Lcom/amap/api/col/3sl/m$14;->b:I

    iput p4, p0, Lcom/amap/api/col/3sl/m$14;->c:I

    iput-boolean p5, p0, Lcom/amap/api/col/3sl/m$14;->d:Z

    iput-object p6, p0, Lcom/amap/api/col/3sl/m$14;->e:[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    .line 3088
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$14;->f:Lcom/amap/api/col/3sl/m;

    .line 3094
    iget-object v1, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m$14;->a:I

    iget v3, p0, Lcom/amap/api/col/3sl/m$14;->b:I

    iget v4, p0, Lcom/amap/api/col/3sl/m$14;->c:I

    iget-boolean v5, p0, Lcom/amap/api/col/3sl/m$14;->d:Z

    iget-object v6, p0, Lcom/amap/api/col/3sl/m$14;->e:[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapModeAndStyle(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3097
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
