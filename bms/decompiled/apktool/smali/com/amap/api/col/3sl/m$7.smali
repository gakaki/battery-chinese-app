.class final Lcom/amap/api/col/3sl/m$7;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/m;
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$7;->a:Lcom/amap/api/col/3sl/m;

    .line 917
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$7;->a:Lcom/amap/api/col/3sl/m;

    .line 920
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$7;->a:Lcom/amap/api/col/3sl/m;

    .line 921
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v0

    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->f()Lcom/amap/api/col/3sl/em;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 923
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/em;->c()V

    :cond_0
    return-void
.end method
