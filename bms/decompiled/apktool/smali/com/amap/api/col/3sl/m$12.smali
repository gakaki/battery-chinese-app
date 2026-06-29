.class final Lcom/amap/api/col/3sl/m$12;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->k()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ee;

.field final synthetic b:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;Lcom/amap/api/col/3sl/ee;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$12;->b:Lcom/amap/api/col/3sl/m;

    iput-object p2, p0, Lcom/amap/api/col/3sl/m$12;->a:Lcom/amap/api/col/3sl/ee;

    .line 2785
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$12;->b:Lcom/amap/api/col/3sl/m;

    .line 2788
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->n(Lcom/amap/api/col/3sl/m;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$12;->b:Lcom/amap/api/col/3sl/m;

    .line 2794
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$12;->b:Lcom/amap/api/col/3sl/m;

    .line 2795
    iget-object v1, v0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/m;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2798
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$12;->a:Lcom/amap/api/col/3sl/ee;

    .line 2800
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ee;->a()V

    return-void
.end method
