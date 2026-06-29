.class final Lcom/amap/api/col/3sl/m$23;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setIndoorEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;Z)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$23;->b:Lcom/amap/api/col/3sl/m;

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/m$23;->a:Z

    .line 4525
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m$23;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$23;->b:Lcom/amap/api/col/3sl/m;

    const/4 v1, 0x1

    .line 4530
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/m;->showIndoorSwitchControlsEnabled(Z)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$23;->b:Lcom/amap/api/col/3sl/m;

    .line 4533
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$23;->b:Lcom/amap/api/col/3sl/m;

    .line 4534
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/ej;->i(Ljava/lang/Boolean;)V

    :cond_1
    return-void
.end method
