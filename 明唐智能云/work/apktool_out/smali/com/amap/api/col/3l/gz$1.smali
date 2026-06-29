.class final Lcom/amap/api/col/3l/gz$1;
.super Lcom/amap/api/col/3l/je;
.source "ErrorLogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/ig;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/amap/api/col/3l/fu;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/amap/api/col/3l/ig;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3l/ig;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/amap/api/col/3l/gz$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3l/gz$1;->b:Lcom/amap/api/col/3l/fu;

    iput-object p3, p0, Lcom/amap/api/col/3l/gz$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/amap/api/col/3l/gz$1;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/amap/api/col/3l/gz$1;->e:Lcom/amap/api/col/3l/ig;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 6

    .line 217
    iget-object v0, p0, Lcom/amap/api/col/3l/gz$1;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3l/gz$1;->b:Lcom/amap/api/col/3l/fu;

    iget-object v2, p0, Lcom/amap/api/col/3l/gz$1;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3l/gz$1;->d:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 218
    iget-object v1, p0, Lcom/amap/api/col/3l/gz$1;->e:Lcom/amap/api/col/3l/ig;

    iget-object v1, v1, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    if-nez v1, :cond_0

    .line 219
    iget-object v1, p0, Lcom/amap/api/col/3l/gz$1;->e:Lcom/amap/api/col/3l/ig;

    new-instance v2, Lcom/amap/api/col/3l/hn;

    new-instance v3, Lcom/amap/api/col/3l/ho;

    new-instance v4, Lcom/amap/api/col/3l/hq;

    new-instance v5, Lcom/amap/api/col/3l/hr;

    invoke-direct {v5}, Lcom/amap/api/col/3l/hr;-><init>()V

    invoke-direct {v4, v5}, Lcom/amap/api/col/3l/hq;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v3, v4}, Lcom/amap/api/col/3l/ho;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v2, v3}, Lcom/amap/api/col/3l/hn;-><init>(Lcom/amap/api/col/3l/hp;)V

    iput-object v2, v1, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    .line 226
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fq;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    :try_start_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/col/3l/gz$1;->e:Lcom/amap/api/col/3l/ig;

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/ih;->a(Ljava/lang/String;[BLcom/amap/api/col/3l/ig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
