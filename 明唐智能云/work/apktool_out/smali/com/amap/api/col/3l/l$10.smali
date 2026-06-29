.class final Lcom/amap/api/col/3l/l$10;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->a(DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:D

.field final synthetic b:D

.field final synthetic c:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;DD)V
    .locals 0

    .line 2324
    iput-object p1, p0, Lcom/amap/api/col/3l/l$10;->c:Lcom/amap/api/col/3l/l;

    iput-wide p2, p0, Lcom/amap/api/col/3l/l$10;->a:D

    iput-wide p4, p0, Lcom/amap/api/col/3l/l$10;->b:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 2328
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13

    .line 2329
    iput v1, v0, Landroid/os/Message;->what:I

    .line 2330
    iget-wide v1, p0, Lcom/amap/api/col/3l/l$10;->a:D

    double-to-int v1, v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2331
    iget-wide v1, p0, Lcom/amap/api/col/3l/l$10;->b:D

    double-to-int v1, v1

    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 2332
    iget-object v1, p0, Lcom/amap/api/col/3l/l$10;->c:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
