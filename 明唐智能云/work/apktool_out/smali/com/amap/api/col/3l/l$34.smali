.class final Lcom/amap/api/col/3l/l$34;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->onIndoorBuildingActivity(I[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;)V
    .locals 0

    .line 5758
    iput-object p1, p0, Lcom/amap/api/col/3l/l$34;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 5761
    iget-object v0, p0, Lcom/amap/api/col/3l/l$34;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->q(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/l$b;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5762
    iget-object v0, p0, Lcom/amap/api/col/3l/l$34;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->q(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/l$b;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/l$34;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->r(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/au;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/l$b;->a(Lcom/amap/api/col/3l/au;)V

    :cond_0
    return-void
.end method
