.class public final Lcom/amap/api/col/3sl/hp;
.super Ljava/lang/Object;
.source "InputtipsSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IInputtipsSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/help/Inputtips$InputtipsListener;

.field private c:Landroid/os/Handler;

.field private d:Lcom/amap/api/services/help/InputtipsQuery;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/help/Inputtips$InputtipsListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 46
    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v1, v2, :cond_0

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hp;->b:Lcom/amap/api/services/help/Inputtips$InputtipsListener;

    .line 52
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->c:Landroid/os/Handler;

    return-void

    .line 47
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object p2, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$c;->a()I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p1, p2, v2, v1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/help/InputtipsQuery;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    .line 64
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->c:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/hp;)Lcom/amap/api/services/help/Inputtips$InputtipsListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/hp;->b:Lcom/amap/api/services/help/Inputtips$InputtipsListener;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/hp;Lcom/amap/api/services/help/InputtipsQuery;)Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/hp;->a(Lcom/amap/api/services/help/InputtipsQuery;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/amap/api/services/help/InputtipsQuery;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/services/help/InputtipsQuery;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/services/help/Tip;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hp;->a:Landroid/content/Context;

    .line 166
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_1

    .line 171
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/services/help/InputtipsQuery;->getKeyword()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/services/help/InputtipsQuery;->getKeyword()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 174
    new-instance v0, Lcom/amap/api/col/3sl/fx;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hp;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3sl/fx;-><init>(Landroid/content/Context;Lcom/amap/api/services/help/InputtipsQuery;)V

    .line 175
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fx;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    return-object p1

    .line 172
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 169
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    const-string v0, "Inputtips"

    const-string v1, "requestInputtips"

    .line 178
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    instance-of v0, p1, Lcom/amap/api/services/core/AMapException;

    if-nez v0, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 180
    :cond_2
    check-cast p1, Lcom/amap/api/services/core/AMapException;

    throw p1
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/hp;)Lcom/amap/api/services/help/InputtipsQuery;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/hp;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/hp;->c:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public final getQuery()Lcom/amap/api/services/help/InputtipsQuery;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    return-object v0
.end method

.method public final requestInputtips()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/services/help/Tip;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    .line 128
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/hp;->a(Lcom/amap/api/services/help/InputtipsQuery;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public final requestInputtips(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 141
    invoke-virtual {p0, p1, p2, v0}, Lcom/amap/api/col/3sl/hp;->requestInputtips(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final requestInputtips(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 156
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 159
    new-instance v0, Lcom/amap/api/services/help/InputtipsQuery;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/services/help/InputtipsQuery;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    .line 160
    invoke-virtual {v0, p3}, Lcom/amap/api/services/help/InputtipsQuery;->setType(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hp;->requestInputtipsAsyn()V

    return-void

    .line 157
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string p2, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {p1, p2}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final requestInputtipsAsyn()V
    .locals 3

    .line 98
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hp$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/hp$1;-><init>(Lcom/amap/api/col/3sl/hp;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Inputtips"

    const-string v2, "requestInputtipsAsynThrowable"

    .line 119
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setInputtipsListener(Lcom/amap/api/services/help/Inputtips$InputtipsListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->b:Lcom/amap/api/services/help/Inputtips$InputtipsListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/help/InputtipsQuery;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hp;->d:Lcom/amap/api/services/help/InputtipsQuery;

    return-void
.end method
