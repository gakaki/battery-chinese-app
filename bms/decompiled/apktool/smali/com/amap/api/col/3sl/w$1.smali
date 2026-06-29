.class final Lcom/amap/api/col/3sl/w$1;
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/w$1;->a:Lcom/amap/api/col/3sl/w;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/w$1;->a:Lcom/amap/api/col/3sl/w;

    .line 43
    invoke-static {v0}, Lcom/amap/api/col/3sl/w;->a(Lcom/amap/api/col/3sl/w;)Lcom/amap/api/col/3sl/w$a;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/w$1;->a:Lcom/amap/api/col/3sl/w;

    .line 44
    new-instance v1, Lcom/amap/api/col/3sl/w$a;

    invoke-static {v0}, Lcom/amap/api/col/3sl/w;->b(Lcom/amap/api/col/3sl/w;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/w$1;->a:Lcom/amap/api/col/3sl/w;

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3sl/w$a;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/w;)V

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/w;->a(Lcom/amap/api/col/3sl/w;Lcom/amap/api/col/3sl/w$a;)Lcom/amap/api/col/3sl/w$a;

    .line 46
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/w$1;->a:Lcom/amap/api/col/3sl/w;

    invoke-static {v1}, Lcom/amap/api/col/3sl/w;->a(Lcom/amap/api/col/3sl/w;)Lcom/amap/api/col/3sl/w$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method
