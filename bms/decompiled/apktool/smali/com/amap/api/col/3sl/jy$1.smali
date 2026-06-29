.class final Lcom/amap/api/col/3sl/jy$1;
.super Lcom/amap/api/col/3sl/me;
.source "ErrorLogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/lg;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/amap/api/col/3sl/it;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/amap/api/col/3sl/lg;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/lg;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/jy$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/jy$1;->b:Lcom/amap/api/col/3sl/it;

    iput-object p3, p0, Lcom/amap/api/col/3sl/jy$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/amap/api/col/3sl/jy$1;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/amap/api/col/3sl/jy$1;->e:Lcom/amap/api/col/3sl/lg;

    .line 214
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/jy$1;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3sl/jy$1;->b:Lcom/amap/api/col/3sl/it;

    iget-object v2, p0, Lcom/amap/api/col/3sl/jy$1;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$1;->d:Ljava/lang/String;

    .line 217
    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/jy$1;->e:Lcom/amap/api/col/3sl/lg;

    .line 218
    iget-object v1, v1, Lcom/amap/api/col/3sl/lg;->e:Lcom/amap/api/col/3sl/ko;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/jy$1;->e:Lcom/amap/api/col/3sl/lg;

    .line 219
    new-instance v2, Lcom/amap/api/col/3sl/km;

    new-instance v3, Lcom/amap/api/col/3sl/kn;

    new-instance v4, Lcom/amap/api/col/3sl/kp;

    new-instance v5, Lcom/amap/api/col/3sl/kq;

    invoke-direct {v5}, Lcom/amap/api/col/3sl/kq;-><init>()V

    invoke-direct {v4, v5}, Lcom/amap/api/col/3sl/kp;-><init>(Lcom/amap/api/col/3sl/ko;)V

    invoke-direct {v3, v4}, Lcom/amap/api/col/3sl/kn;-><init>(Lcom/amap/api/col/3sl/ko;)V

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/km;-><init>(Lcom/amap/api/col/3sl/ko;)V

    iput-object v2, v1, Lcom/amap/api/col/3sl/lg;->e:Lcom/amap/api/col/3sl/ko;

    .line 226
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/ip;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    :try_start_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/jy$1;->e:Lcom/amap/api/col/3sl/lg;

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3sl/lh;->a(Ljava/lang/String;[BLcom/amap/api/col/3sl/lg;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
