.class public Lcom/amap/api/col/3sl/kx;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/kx$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/kz;

.field private b:Lcom/amap/api/col/3sl/lc;

.field private c:J

.field private d:J


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/lc;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3sl/kx;-><init>(Lcom/amap/api/col/3sl/lc;B)V

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/3sl/lc;B)V
    .locals 7

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 58
    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3sl/kx;-><init>(Lcom/amap/api/col/3sl/lc;JJZ)V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/lc;JJZ)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    iput-wide p2, p0, Lcom/amap/api/col/3sl/kx;->c:J

    iput-wide p4, p0, Lcom/amap/api/col/3sl/kx;->d:J

    if-eqz p6, :cond_0

    .line 65
    sget-object p2, Lcom/amap/api/col/3sl/lc$c;->b:Lcom/amap/api/col/3sl/lc$c;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    :goto_0
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/lc;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    .line 66
    sget-object p2, Lcom/amap/api/col/3sl/lc$a;->e:Lcom/amap/api/col/3sl/lc$a;

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/lc;->setDegradeAbility(Lcom/amap/api/col/3sl/lc$a;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->a:Lcom/amap/api/col/3sl/kz;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz;->a()V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/kx$a;)V
    .locals 3

    .line 79
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3sl/kz;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/kz;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/kx;->a:Lcom/amap/api/col/3sl/kz;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/kx;->d:J

    .line 80
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kz;->b(J)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->a:Lcom/amap/api/col/3sl/kz;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/kx;->c:J

    .line 81
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kz;->a(J)V

    .line 83
    invoke-static {}, Lcom/amap/api/col/3sl/kv;->a()Lcom/amap/api/col/3sl/kv;

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    invoke-static {v0}, Lcom/amap/api/col/3sl/kv;->b(Lcom/amap/api/col/3sl/lc;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    .line 84
    sget-object v1, Lcom/amap/api/col/3sl/lc$b;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/lc;->setDegradeType(Lcom/amap/api/col/3sl/lc$b;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->a:Lcom/amap/api/col/3sl/kz;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    .line 85
    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/kx$a;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    .line 87
    sget-object v1, Lcom/amap/api/col/3sl/lc$b;->d:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/lc;->setDegradeType(Lcom/amap/api/col/3sl/lc$b;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kx;->a:Lcom/amap/api/col/3sl/kz;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kx;->b:Lcom/amap/api/col/3sl/lc;

    .line 88
    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/kx$a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 91
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
