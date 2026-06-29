.class final Lcom/amap/api/col/s/dd$1;
.super Lcom/amap/api/col/s/ey;
.source "Log.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/dd;->a(Landroid/content/Context;)V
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

    .line 127
    iput-object p1, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/amap/api/col/s/ey;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 132
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/dg;->b(Landroid/content/Context;)V

    .line 133
    iget-object v0, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/dg;->d(Landroid/content/Context;)V

    .line 134
    iget-object v0, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/dg;->c(Landroid/content/Context;)V

    .line 136
    iget-object v0, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/eg;->a(Landroid/content/Context;)V

    .line 137
    iget-object v0, p0, Lcom/amap/api/col/s/dd$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/ee;->a(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Lg"

    const-string v2, "proL"

    .line 143
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :catch_0
    return-void
.end method
