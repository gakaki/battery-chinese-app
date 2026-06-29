.class final Lcom/amap/api/col/3sl/m$34;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->onIndoorBuildingActivity(I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$34;->a:Lcom/amap/api/col/3sl/m;

    .line 5775
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$34;->a:Lcom/amap/api/col/3sl/m;

    .line 5778
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->q(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/m$b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$34;->a:Lcom/amap/api/col/3sl/m;

    .line 5779
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->q(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/m$b;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$34;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->r(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/av;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/m$b;->a(Lcom/amap/api/col/3sl/av;)V

    :cond_0
    return-void
.end method
