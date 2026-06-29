.class final Lcom/amap/api/col/3sl/m$40;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->showHideBuildings(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;I)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$40;->b:Lcom/amap/api/col/3sl/m;

    iput p2, p0, Lcom/amap/api/col/3sl/m$40;->a:I

    .line 7288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$40;->b:Lcom/amap/api/col/3sl/m;

    .line 7291
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m$40;->a:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->showHideBuildings(I)V

    return-void
.end method
