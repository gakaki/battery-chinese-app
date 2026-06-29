.class final Lcom/amap/api/col/3l/l$12;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->k()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ed;

.field final synthetic b:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;Lcom/amap/api/col/3l/ed;)V
    .locals 0

    .line 2769
    iput-object p1, p0, Lcom/amap/api/col/3l/l$12;->b:Lcom/amap/api/col/3l/l;

    iput-object p2, p0, Lcom/amap/api/col/3l/l$12;->a:Lcom/amap/api/col/3l/ed;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 2772
    iget-object v0, p0, Lcom/amap/api/col/3l/l$12;->b:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->n(Lcom/amap/api/col/3l/l;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2778
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$12;->b:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    if-eqz v0, :cond_1

    .line 2779
    iget-object v0, p0, Lcom/amap/api/col/3l/l$12;->b:Lcom/amap/api/col/3l/l;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$12;->b:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/l;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2782
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2784
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$12;->a:Lcom/amap/api/col/3l/ed;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ed;->a()V

    return-void
.end method
