.class final Lcom/amap/api/col/s/ca$1;
.super Lcom/amap/api/col/s/ey;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/ca;->a(Landroid/content/Context;)Ljava/lang/String;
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

    .line 214
    iput-object p1, p0, Lcom/amap/api/col/s/ca$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/amap/api/col/s/ey;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    const-string v0, ""

    .line 218
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/ca;->g:Lcom/amap/api/col/s/ca$a;

    invoke-interface {v1}, Lcom/amap/api/col/s/ca$a;->b()Ljava/util/Map;

    move-result-object v1

    .line 219
    sget-object v2, Lcom/amap/api/col/s/ca;->g:Lcom/amap/api/col/s/ca$a;

    iget-object v3, p0, Lcom/amap/api/col/s/ca$1;->a:Landroid/content/Context;

    invoke-static {v3}, Lcom/amap/api/col/s/ca;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 220
    invoke-static {}, Lcom/amap/api/col/s/ca;->m()Ljava/lang/String;

    move-result-object v4

    .line 219
    invoke-interface {v2, v3, v0, v0, v4}, Lcom/amap/api/col/s/ca$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 225
    :cond_0
    invoke-static {}, Lcom/amap/api/col/s/dt;->a()Lcom/amap/api/col/s/dt;

    sget-object v2, Lcom/amap/api/col/s/ca;->g:Lcom/amap/api/col/s/ca$a;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-interface {v2, v0, v1}, Lcom/amap/api/col/s/ca$a;->a([BLjava/util/Map;)Lcom/amap/api/col/s/dz;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/dt;->a(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;

    move-result-object v0

    .line 226
    sget-object v1, Lcom/amap/api/col/s/ca;->g:Lcom/amap/api/col/s/ca$a;

    iget-object v2, p0, Lcom/amap/api/col/s/ca$1;->a:Landroid/content/Context;

    new-instance v3, Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/s/ea;->a:[B

    invoke-direct {v3, v0}, Ljava/lang/String;-><init>([B)V

    invoke-interface {v1, v2, v3}, Lcom/amap/api/col/s/ca$a;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 227
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 228
    sput-object v0, Lcom/amap/api/col/s/ca;->b:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method
