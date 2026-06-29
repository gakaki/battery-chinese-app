.class final Lcom/amap/api/col/3l/l$13;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->b(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;I)V
    .locals 0

    .line 2805
    iput-object p1, p0, Lcom/amap/api/col/3l/l$13;->b:Lcom/amap/api/col/3l/l;

    iput p2, p0, Lcom/amap/api/col/3l/l$13;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 2808
    iget-object v0, p0, Lcom/amap/api/col/3l/l$13;->b:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->o(Lcom/amap/api/col/3l/l;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l$13;->b:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 2809
    iget-object v0, p0, Lcom/amap/api/col/3l/l$13;->b:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l$13;->a:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setHighlightSubwayEnable(IZ)V

    :cond_0
    return-void
.end method
