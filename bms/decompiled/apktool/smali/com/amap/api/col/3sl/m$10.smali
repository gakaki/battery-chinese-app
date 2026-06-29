.class final Lcom/amap/api/col/3sl/m$10;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->a(DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:D

.field final synthetic b:D

.field final synthetic c:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;DD)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$10;->c:Lcom/amap/api/col/3sl/m;

    iput-wide p2, p0, Lcom/amap/api/col/3sl/m$10;->a:D

    iput-wide p4, p0, Lcom/amap/api/col/3sl/m$10;->b:D

    .line 2338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 2342
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x13

    .line 2343
    iput v1, v0, Landroid/os/Message;->what:I

    iget-wide v1, p0, Lcom/amap/api/col/3sl/m$10;->a:D

    double-to-int v1, v1

    .line 2344
    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-wide v1, p0, Lcom/amap/api/col/3sl/m$10;->b:D

    double-to-int v1, v1

    .line 2345
    iput v1, v0, Landroid/os/Message;->arg2:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$10;->c:Lcom/amap/api/col/3sl/m;

    .line 2346
    iget-object v1, v1, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
