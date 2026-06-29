.class final Lcom/amap/api/col/3l/l$7;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/l;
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

    .line 910
    iput-object p1, p0, Lcom/amap/api/col/3l/l$7;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 913
    iget-object v0, p0, Lcom/amap/api/col/3l/l$7;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 914
    iget-object v0, p0, Lcom/amap/api/col/3l/l$7;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;

    move-result-object v0

    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->f()Lcom/amap/api/col/3l/el;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 916
    invoke-virtual {v0}, Lcom/amap/api/col/3l/el;->c()V

    :cond_0
    return-void
.end method
