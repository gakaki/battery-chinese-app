.class final Lcom/amap/api/maps/AMapUtils$a;
.super Ljava/lang/Thread;
.source "AMapUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/AMapUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 1

    .line 450
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, ""

    .line 447
    iput-object v0, p0, Lcom/amap/api/maps/AMapUtils$a;->a:Ljava/lang/String;

    .line 451
    iput-object p1, p0, Lcom/amap/api/maps/AMapUtils$a;->a:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 453
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/AMapUtils$a;->b:Landroid/content/Context;

    :cond_0
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 459
    iget-object v0, p0, Lcom/amap/api/maps/AMapUtils$a;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 461
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/fu$a;

    iget-object v1, p0, Lcom/amap/api/maps/AMapUtils$a;->a:Ljava/lang/String;

    const-string v2, "9.7.0"

    sget-object v3, Lcom/amap/api/col/3l/w;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/col/3l/fu$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.amap.api.maps"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 463
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/fu$a;->a([Ljava/lang/String;)Lcom/amap/api/col/3l/fu$a;

    move-result-object v0

    .line 464
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fu$a;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    .line 465
    iget-object v1, p0, Lcom/amap/api/maps/AMapUtils$a;->b:Landroid/content/Context;

    const-string v2, ""

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;

    .line 466
    invoke-virtual {p0}, Lcom/amap/api/maps/AMapUtils$a;->interrupt()V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 468
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->printStackTrace()V

    :cond_0
    return-void
.end method
