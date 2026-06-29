.class final Lcom/amap/api/col/3sl/w$2;
.super Ljava/lang/Object;
.source "AuthTerrainTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/w;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/w;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/w$2;->a:Lcom/amap/api/col/3sl/w;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/w$2;->a:Lcom/amap/api/col/3sl/w;

    .line 53
    invoke-static {v0}, Lcom/amap/api/col/3sl/w;->c(Lcom/amap/api/col/3sl/w;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 55
    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setTerrainAuth(Z)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/w$2;->a:Lcom/amap/api/col/3sl/w;

    .line 59
    invoke-static {v0}, Lcom/amap/api/col/3sl/w;->b(Lcom/amap/api/col/3sl/w;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u5730\u5f62\u56fe\u9274\u6743\u5931\u8d25\uff0c\u5f53\u524dkey\u6ca1\u6709\u5730\u5f62\u56fe\u7684\u4f7f\u7528\u6743\u9650\uff0c\u5730\u5f62\u56fe\uff0c\u5c06\u4e0d\u4f1a\u5448\u73b0\uff01"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/de;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
