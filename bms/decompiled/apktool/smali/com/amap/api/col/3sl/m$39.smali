.class final Lcom/amap/api/col/3sl/m$39;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->hideBuildings(Ljava/util/List;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$39;->b:Lcom/amap/api/col/3sl/m;

    iput-object p2, p0, Lcom/amap/api/col/3sl/m$39;->a:Ljava/util/List;

    .line 7264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Ljava/lang/Integer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$39;->b:Lcom/amap/api/col/3sl/m;

    .line 7267
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$39;->a:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->hideBuildings(Ljava/util/List;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 7264
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m$39;->a()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
