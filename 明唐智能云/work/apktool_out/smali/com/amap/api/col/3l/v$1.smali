.class final Lcom/amap/api/col/3l/v$1;
.super Ljava/lang/Object;
.source "AuthTerrainTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/v;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/v;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/amap/api/col/3l/v$1;->a:Lcom/amap/api/col/3l/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 43
    iget-object v0, p0, Lcom/amap/api/col/3l/v$1;->a:Lcom/amap/api/col/3l/v;

    invoke-static {v0}, Lcom/amap/api/col/3l/v;->a(Lcom/amap/api/col/3l/v;)Lcom/amap/api/col/3l/v$a;

    move-result-object v0

    if-nez v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/amap/api/col/3l/v$1;->a:Lcom/amap/api/col/3l/v;

    new-instance v1, Lcom/amap/api/col/3l/v$a;

    invoke-static {v0}, Lcom/amap/api/col/3l/v;->b(Lcom/amap/api/col/3l/v;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3l/v$1;->a:Lcom/amap/api/col/3l/v;

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3l/v$a;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/v;)V

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/v;->a(Lcom/amap/api/col/3l/v;Lcom/amap/api/col/3l/v$a;)Lcom/amap/api/col/3l/v$a;

    .line 46
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/v$1;->a:Lcom/amap/api/col/3l/v;

    invoke-static {v1}, Lcom/amap/api/col/3l/v;->a(Lcom/amap/api/col/3l/v;)Lcom/amap/api/col/3l/v$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/dv;->a(Lcom/amap/api/col/3l/je;)V

    return-void
.end method
