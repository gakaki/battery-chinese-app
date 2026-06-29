.class public Lcom/amap/api/col/3l/hy;
.super Ljava/lang/Object;
.source "DownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/hy$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3l/ia;

.field private b:Lcom/amap/api/col/3l/id;

.field private c:J

.field private d:J


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/id;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/hy;-><init>(Lcom/amap/api/col/3l/id;B)V

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/3l/id;B)V
    .locals 7

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 58
    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3l/hy;-><init>(Lcom/amap/api/col/3l/id;JJZ)V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3l/id;JJZ)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    .line 63
    iput-wide p2, p0, Lcom/amap/api/col/3l/hy;->c:J

    .line 64
    iput-wide p4, p0, Lcom/amap/api/col/3l/hy;->d:J

    if-eqz p6, :cond_0

    .line 65
    sget-object p2, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/amap/api/col/3l/id$c;->a:Lcom/amap/api/col/3l/id$c;

    :goto_0
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/id;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    .line 66
    iget-object p1, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    sget-object p2, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/id;->setDegradeAbility(Lcom/amap/api/col/3l/id$a;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->a:Lcom/amap/api/col/3l/ia;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ia;->a()V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/hy$a;)V
    .locals 3

    .line 79
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/ia;

    invoke-direct {v0}, Lcom/amap/api/col/3l/ia;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/hy;->a:Lcom/amap/api/col/3l/ia;

    .line 80
    iget-wide v1, p0, Lcom/amap/api/col/3l/hy;->d:J

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/ia;->b(J)V

    .line 81
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->a:Lcom/amap/api/col/3l/ia;

    iget-wide v1, p0, Lcom/amap/api/col/3l/hy;->c:J

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/ia;->a(J)V

    .line 83
    invoke-static {}, Lcom/amap/api/col/3l/hw;->a()Lcom/amap/api/col/3l/hw;

    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    invoke-static {v0}, Lcom/amap/api/col/3l/hw;->b(Lcom/amap/api/col/3l/id;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    sget-object v1, Lcom/amap/api/col/3l/id$b;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/id;->setDegradeType(Lcom/amap/api/col/3l/id$b;)V

    .line 85
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->a:Lcom/amap/api/col/3l/ia;

    iget-object v1, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/hy$a;)V

    return-void

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    sget-object v1, Lcom/amap/api/col/3l/id$b;->d:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/id;->setDegradeType(Lcom/amap/api/col/3l/id$b;)V

    .line 88
    iget-object v0, p0, Lcom/amap/api/col/3l/hy;->a:Lcom/amap/api/col/3l/ia;

    iget-object v1, p0, Lcom/amap/api/col/3l/hy;->b:Lcom/amap/api/col/3l/id;

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/hy$a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 91
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
