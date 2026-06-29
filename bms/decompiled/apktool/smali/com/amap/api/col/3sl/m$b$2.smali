.class final Lcom/amap/api/col/3sl/m$b$2;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m$b;->a(Lcom/amap/api/col/3sl/av;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/eg;

.field final synthetic b:Lcom/amap/api/col/3sl/m$b;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m$b;Lcom/amap/api/col/3sl/eg;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$b$2;->b:Lcom/amap/api/col/3sl/m$b;

    iput-object p2, p0, Lcom/amap/api/col/3sl/m$b$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 6084
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b$2;->a:Lcom/amap/api/col/3sl/eg;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$b$2;->b:Lcom/amap/api/col/3sl/m$b;

    .line 6089
    iget-object v1, v1, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, v1, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    .line 6090
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/eg;->a([Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b$2;->a:Lcom/amap/api/col/3sl/eg;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$b$2;->b:Lcom/amap/api/col/3sl/m$b;

    .line 6091
    iget-object v1, v1, Lcom/amap/api/col/3sl/m$b;->a:Lcom/amap/api/col/3sl/m;

    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v1, v1, Lcom/amap/api/col/3sl/av;->activeFloorName:Ljava/lang/String;

    .line 6092
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/eg;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 6093
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$b$2;->a:Lcom/amap/api/col/3sl/eg;

    const/4 v1, 0x1

    .line 6094
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/eg;->a(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 6097
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
