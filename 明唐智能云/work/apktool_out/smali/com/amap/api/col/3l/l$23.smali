.class final Lcom/amap/api/col/3l/l$23;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->setIndoorEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;Z)V
    .locals 0

    .line 4508
    iput-object p1, p0, Lcom/amap/api/col/3l/l$23;->b:Lcom/amap/api/col/3l/l;

    iput-boolean p2, p0, Lcom/amap/api/col/3l/l$23;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 4512
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l$23;->a:Z

    if-eqz v0, :cond_0

    .line 4513
    iget-object v0, p0, Lcom/amap/api/col/3l/l$23;->b:Lcom/amap/api/col/3l/l;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/l;->showIndoorSwitchControlsEnabled(Z)V

    return-void

    .line 4516
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$23;->b:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4517
    iget-object v0, p0, Lcom/amap/api/col/3l/l$23;->b:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ei;->i(Ljava/lang/Boolean;)V

    :cond_1
    return-void
.end method
