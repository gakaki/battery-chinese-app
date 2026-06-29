.class final Lcom/amap/api/col/3l/gf$1;
.super Ljava/lang/Object;
.source "AMapLogManager.java"

# interfaces
.implements Lcom/amap/api/col/3l/gz$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/gf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/gf;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/gf;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    if-gtz p1, :cond_0

    return-void

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-static {v0}, Lcom/amap/api/col/3l/gf;->a(Lcom/amap/api/col/3l/gf;)Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 324
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-static {v0}, Lcom/amap/api/col/3l/gf;->b(Lcom/amap/api/col/3l/gf;)Lcom/amap/api/col/3l/ig;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    check-cast v0, Lcom/amap/api/col/3l/gg;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/gg;->a(I)V

    .line 325
    iget-object p1, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-static {p1}, Lcom/amap/api/col/3l/gf;->b(Lcom/amap/api/col/3l/gf;)Lcom/amap/api/col/3l/ig;

    move-result-object p1

    iget-object p1, p1, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    check-cast p1, Lcom/amap/api/col/3l/gg;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/gg;->b()J

    move-result-wide v0

    .line 326
    iget-object p1, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3l/gf;->a(Lcom/amap/api/col/3l/gf;Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    iget-object p1, p0, Lcom/amap/api/col/3l/gf$1;->a:Lcom/amap/api/col/3l/gf;

    invoke-static {p1}, Lcom/amap/api/col/3l/gf;->a(Lcom/amap/api/col/3l/gf;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/amap/api/col/3l/gf$1$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/gf$1$1;-><init>(Lcom/amap/api/col/3l/gf$1;)V

    const-wide/32 v1, 0xa1220

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
