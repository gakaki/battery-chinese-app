.class public final Lcom/amap/api/col/3sl/hn;
.super Ljava/lang/Object;
.source "DistrictSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IDistrictSearch;


# static fields
.field private static f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/amap/api/services/district/DistrictResult;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/district/DistrictSearchQuery;

.field private c:Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;

.field private d:Lcom/amap/api/services/district/DistrictSearchQuery;

.field private e:I

.field private g:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 51
    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v1, v2, :cond_0

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hn;->a:Landroid/content/Context;

    .line 56
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hn;->g:Landroid/os/Handler;

    return-void

    .line 52
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v2, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$c;->a()I

    move-result v0

    const/4 v3, 0x1

    invoke-direct {p1, v1, v3, v2, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method private a(I)Lcom/amap/api/services/district/DistrictResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 97
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/hn;->b(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/hn;->f:Ljava/util/HashMap;

    .line 100
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/district/DistrictResult;

    return-object p1

    .line 98
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/hn;)Lcom/amap/api/services/district/DistrictSearchQuery;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    return-object p0
.end method

.method private a(Lcom/amap/api/services/district/DistrictResult;)V
    .locals 2

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/hn;->f:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/amap/api/col/3sl/hn;->e:I

    if-lez v1, :cond_1

    .line 64
    invoke-virtual {v0}, Lcom/amap/api/services/district/DistrictSearchQuery;->getPageNum()I

    move-result v0

    if-le v1, v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/hn;->f:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 65
    invoke-virtual {v1}, Lcom/amap/api/services/district/DistrictSearchQuery;->getPageNum()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method private a()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/hn;)Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/3sl/hn;->c:Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;

    return-object p0
.end method

.method private b(I)Z
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/hn;->e:I

    if-ge p1, v0, :cond_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/hn;)Landroid/os/Handler;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/3sl/hn;->g:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public final getQuery()Lcom/amap/api/services/district/DistrictSearchQuery;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    return-object v0
.end method

.method public final searchDistrict()Lcom/amap/api/services/district/DistrictResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 109
    :try_start_0
    new-instance v0, Lcom/amap/api/services/district/DistrictResult;

    invoke-direct {v0}, Lcom/amap/api/services/district/DistrictResult;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->a:Landroid/content/Context;

    .line 110
    invoke-static {v1}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;

    .line 111
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hn;->a()Z

    move-result v1

    if-nez v1, :cond_0

    .line 112
    new-instance v1, Lcom/amap/api/services/district/DistrictSearchQuery;

    invoke-direct {v1}, Lcom/amap/api/services/district/DistrictSearchQuery;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 115
    invoke-virtual {v1}, Lcom/amap/api/services/district/DistrictSearchQuery;->clone()Lcom/amap/api/services/district/DistrictSearchQuery;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/services/district/DistrictResult;->setQuery(Lcom/amap/api/services/district/DistrictSearchQuery;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->d:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 117
    invoke-virtual {v0, v1}, Lcom/amap/api/services/district/DistrictSearchQuery;->weakEquals(Lcom/amap/api/services/district/DistrictSearchQuery;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/hn;->e:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 119
    invoke-virtual {v0}, Lcom/amap/api/services/district/DistrictSearchQuery;->clone()Lcom/amap/api/services/district/DistrictSearchQuery;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/hn;->d:Lcom/amap/api/services/district/DistrictSearchQuery;

    sget-object v0, Lcom/amap/api/col/3sl/hn;->f:Ljava/util/HashMap;

    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_1
    iget v0, p0, Lcom/amap/api/col/3sl/hn;->e:I

    if-nez v0, :cond_3

    .line 126
    new-instance v0, Lcom/amap/api/col/3sl/fs;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 127
    invoke-virtual {v2}, Lcom/amap/api/services/district/DistrictSearchQuery;->clone()Lcom/amap/api/services/district/DistrictSearchQuery;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3sl/fs;-><init>(Landroid/content/Context;Lcom/amap/api/services/district/DistrictSearchQuery;)V

    .line 128
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fs;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/district/DistrictResult;

    if-nez v0, :cond_2

    return-object v0

    .line 132
    :cond_2
    invoke-virtual {v0}, Lcom/amap/api/services/district/DistrictResult;->getPageCount()I

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/hn;->e:I

    .line 133
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/hn;->a(Lcom/amap/api/services/district/DistrictResult;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 135
    invoke-virtual {v0}, Lcom/amap/api/services/district/DistrictSearchQuery;->getPageNum()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/hn;->a(I)Lcom/amap/api/services/district/DistrictResult;

    move-result-object v0

    if-nez v0, :cond_5

    .line 137
    new-instance v0, Lcom/amap/api/col/3sl/fs;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 138
    invoke-virtual {v2}, Lcom/amap/api/services/district/DistrictSearchQuery;->clone()Lcom/amap/api/services/district/DistrictSearchQuery;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3sl/fs;-><init>(Landroid/content/Context;Lcom/amap/api/services/district/DistrictSearchQuery;)V

    .line 139
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fs;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/district/DistrictResult;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    if-eqz v1, :cond_5

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    iget v2, p0, Lcom/amap/api/col/3sl/hn;->e:I

    if-lez v2, :cond_5

    .line 144
    invoke-virtual {v1}, Lcom/amap/api/services/district/DistrictSearchQuery;->getPageNum()I

    move-result v1

    if-le v2, v1, :cond_5

    sget-object v1, Lcom/amap/api/col/3sl/hn;->f:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    .line 145
    invoke-virtual {v2}, Lcom/amap/api/services/district/DistrictSearchQuery;->getPageNum()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    :cond_5
    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "DistrictSearch"

    const-string v2, "searchDistrict"

    .line 153
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    throw v0
.end method

.method public final searchDistrictAnsy()V
    .locals 0

    .line 202
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hn;->searchDistrictAsyn()V

    return-void
.end method

.method public final searchDistrictAsyn()V
    .locals 2

    .line 164
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hn$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/hn$1;-><init>(Lcom/amap/api/col/3sl/hn;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 193
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setOnDistrictSearchListener(Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hn;->c:Lcom/amap/api/services/district/DistrictSearch$OnDistrictSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/district/DistrictSearchQuery;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hn;->b:Lcom/amap/api/services/district/DistrictSearchQuery;

    return-void
.end method
