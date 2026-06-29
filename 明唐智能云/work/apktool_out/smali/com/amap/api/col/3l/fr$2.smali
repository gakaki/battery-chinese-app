.class final Lcom/amap/api/col/3l/fr$2;
.super Lcom/amap/api/col/3l/je;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/fr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:J

.field final synthetic d:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(ZLandroid/content/Context;JLorg/json/JSONObject;)V
    .locals 0

    .line 447
    iput-boolean p1, p0, Lcom/amap/api/col/3l/fr$2;->a:Z

    iput-object p2, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    iput-wide p3, p0, Lcom/amap/api/col/3l/fr$2;->c:J

    iput-object p5, p0, Lcom/amap/api/col/3l/fr$2;->d:Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 4

    .line 450
    iget-boolean v0, p0, Lcom/amap/api/col/3l/fr$2;->a:Z

    if-eqz v0, :cond_0

    .line 451
    iget-object v0, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/fr;->a(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 452
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 453
    iget-object v2, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 456
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fr;->c(Landroid/content/Context;)V

    .line 457
    iget-object v0, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3l/fr$2;->d:Lorg/json/JSONObject;

    iget-wide v2, p0, Lcom/amap/api/col/3l/fr$2;->c:J

    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lorg/json/JSONObject;J)V

    .line 458
    iget-object v0, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3l/fr$2;->d:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 460
    iget-object v1, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    iget-wide v2, p0, Lcom/amap/api/col/3l/fr$2;->c:J

    invoke-static {v2, v3}, Lcom/amap/api/col/3l/fr;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fr;->b(Landroid/content/Context;Ljava/lang/String;)V

    .line 462
    :cond_1
    iget-boolean v1, p0, Lcom/amap/api/col/3l/fr$2;->a:Z

    if-eqz v1, :cond_2

    .line 463
    iget-object v1, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/fr;->b(Landroid/content/Context;)V

    :cond_2
    if-nez v0, :cond_3

    .line 466
    iget-object v0, p0, Lcom/amap/api/col/3l/fr$2;->b:Landroid/content/Context;

    iget-wide v1, p0, Lcom/amap/api/col/3l/fr$2;->c:J

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fr;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
