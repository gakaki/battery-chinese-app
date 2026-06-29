.class final Lcom/amap/api/col/3sl/jv$1;
.super Lcom/amap/api/col/3sl/me;
.source "Log.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 127
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 132
    invoke-static {v0}, Lcom/amap/api/col/3sl/jy;->b(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 133
    invoke-static {v0}, Lcom/amap/api/col/3sl/jy;->d(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 134
    invoke-static {v0}, Lcom/amap/api/col/3sl/jy;->c(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 136
    invoke-static {v0}, Lcom/amap/api/col/3sl/lm;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jv$1;->a:Landroid/content/Context;

    .line 137
    invoke-static {v0}, Lcom/amap/api/col/3sl/lk;->a(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Lg"

    const-string v2, "proL"

    .line 143
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :catch_0
    return-void
.end method
