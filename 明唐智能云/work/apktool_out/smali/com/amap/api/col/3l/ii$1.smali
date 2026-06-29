.class final Lcom/amap/api/col/3l/ii$1;
.super Ljava/lang/Object;
.source "MarkInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ii;->a(Ljava/lang/String;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/amap/api/col/3l/ii$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/amap/api/col/3l/ii$1;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 51
    const-class v0, Lcom/amap/api/col/3l/ii;

    monitor-enter v0

    .line 53
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/ii$1;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object v1

    .line 54
    invoke-static {v1}, Lcom/amap/api/col/3l/fq;->a([B)Ljava/lang/String;

    move-result-object v1

    .line 55
    sget-object v2, Lcom/amap/api/col/3l/ii;->a:Ljava/lang/ref/WeakReference;

    invoke-static {v2}, Lcom/amap/api/col/3l/in;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/3l/ig;

    move-result-object v2

    .line 56
    iget-object v3, p0, Lcom/amap/api/col/3l/ii$1;->b:Landroid/content/Context;

    sget-object v5, Lcom/amap/api/col/3l/gw;->j:Ljava/lang/String;

    const/16 v6, 0x32

    const v7, 0x19000

    const-string v8, "10"

    move-object v4, v2

    invoke-static/range {v3 .. v8}, Lcom/amap/api/col/3l/in;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Ljava/lang/String;IILjava/lang/String;)V

    .line 58
    iget-object v3, v2, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    if-nez v3, :cond_0

    .line 59
    new-instance v3, Lcom/amap/api/col/3l/ho;

    new-instance v4, Lcom/amap/api/col/3l/hr;

    new-instance v5, Lcom/amap/api/col/3l/hq;

    invoke-direct {v5}, Lcom/amap/api/col/3l/hq;-><init>()V

    invoke-direct {v4, v5}, Lcom/amap/api/col/3l/hr;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v3, v4}, Lcom/amap/api/col/3l/ho;-><init>(Lcom/amap/api/col/3l/hp;)V

    iput-object v3, v2, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    .line 65
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "yyyyMMdd HH:mm:ss"

    invoke-static {v3, v4, v5}, Lcom/amap/api/col/3l/fv;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 67
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " \"timestamp\":\""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\",\"details\":"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/amap/api/col/3l/ii$1;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 69
    invoke-static {v3}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/amap/api/col/3l/ih;->a(Ljava/lang/String;[BLcom/amap/api/col/3l/ig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "mam"

    const-string v3, "ap"

    .line 72
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v1
.end method
