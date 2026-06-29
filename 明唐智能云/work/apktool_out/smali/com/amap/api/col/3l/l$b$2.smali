.class final Lcom/amap/api/col/3l/l$b$2;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l$b;->a(Lcom/amap/api/col/3l/au;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ef;

.field final synthetic b:Lcom/amap/api/col/3l/l$b;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l$b;Lcom/amap/api/col/3l/ef;)V
    .locals 0

    .line 6070
    iput-object p1, p0, Lcom/amap/api/col/3l/l$b$2;->b:Lcom/amap/api/col/3l/l$b;

    iput-object p2, p0, Lcom/amap/api/col/3l/l$b$2;->a:Lcom/amap/api/col/3l/ef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 6075
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$b$2;->a:Lcom/amap/api/col/3l/ef;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$b$2;->b:Lcom/amap/api/col/3l/l$b;

    iget-object v1, v1, Lcom/amap/api/col/3l/l$b;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, v1, Lcom/amap/api/col/3l/au;->floor_names:[Ljava/lang/String;

    .line 6076
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ef;->a([Ljava/lang/String;)V

    .line 6077
    iget-object v0, p0, Lcom/amap/api/col/3l/l$b$2;->a:Lcom/amap/api/col/3l/ef;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$b$2;->b:Lcom/amap/api/col/3l/l$b;

    iget-object v1, v1, Lcom/amap/api/col/3l/l$b;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, v1, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, v1, Lcom/amap/api/col/3l/au;->activeFloorName:Ljava/lang/String;

    .line 6078
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ef;->a(Ljava/lang/String;)V

    .line 6079
    iget-object v0, p0, Lcom/amap/api/col/3l/l$b$2;->a:Lcom/amap/api/col/3l/ef;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ef;->b()Z

    move-result v0

    if-nez v0, :cond_0

    .line 6080
    iget-object v0, p0, Lcom/amap/api/col/3l/l$b$2;->a:Lcom/amap/api/col/3l/ef;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ef;->a(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 6083
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
