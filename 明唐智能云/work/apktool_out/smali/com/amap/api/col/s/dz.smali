.class public abstract Lcom/amap/api/col/s/dz;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/dz$c;,
        Lcom/amap/api/col/s/dz$b;,
        Lcom/amap/api/col/s/dz$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:I

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Z

.field private f:Z

.field private g:Lcom/amap/api/col/s/dz$a;

.field private h:Lcom/amap/api/col/s/dz$b;

.field l:I

.field m:I

.field n:Ljava/net/Proxy;

.field o:Lcom/amap/api/col/s/dt$a;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x4e20

    .line 16
    iput v0, p0, Lcom/amap/api/col/s/dz;->l:I

    .line 17
    iput v0, p0, Lcom/amap/api/col/s/dz;->m:I

    const/4 v1, 0x0

    .line 25
    iput-object v1, p0, Lcom/amap/api/col/s/dz;->n:Ljava/net/Proxy;

    const/4 v1, 0x0

    .line 29
    iput-boolean v1, p0, Lcom/amap/api/col/s/dz;->a:Z

    .line 30
    iput v0, p0, Lcom/amap/api/col/s/dz;->b:I

    const/4 v0, 0x1

    .line 31
    iput-boolean v0, p0, Lcom/amap/api/col/s/dz;->c:Z

    .line 37
    sget-object v0, Lcom/amap/api/col/s/dz$a;->a:Lcom/amap/api/col/s/dz$a;

    iput-object v0, p0, Lcom/amap/api/col/s/dz;->g:Lcom/amap/api/col/s/dz$a;

    .line 38
    sget-object v0, Lcom/amap/api/col/s/dz$b;->a:Lcom/amap/api/col/s/dz$b;

    iput-object v0, p0, Lcom/amap/api/col/s/dz;->h:Lcom/amap/api/col/s/dz$b;

    return-void
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 141
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->h()[B

    move-result-object v0

    if-eqz v0, :cond_4

    .line 142
    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 145
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->f()Ljava/util/Map;

    move-result-object v0

    .line 146
    sget-object v1, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 148
    sget-object v1, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_0

    .line 150
    :cond_1
    sget-object v0, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    :cond_2
    :goto_0
    if-nez v0, :cond_3

    return-object p1

    .line 156
    :cond_3
    invoke-static {v0}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 157
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 158
    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "?"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 159
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_4
    :goto_1
    return-object p1
.end method

.method private static a(Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "platinfo"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 413
    :cond_0
    :try_start_0
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 414
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 415
    invoke-static {p0}, Lcom/amap/api/col/s/dz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v1

    :catchall_0
    move-exception p0

    const-string v0, "ht"

    const-string v2, "pnfh"

    .line 422
    invoke-static {p0, v0, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "="

    const-string v1, ""

    .line 430
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "&"

    .line 431
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 432
    array-length v2, p0

    const/4 v3, 0x1

    if-le v2, v3, :cond_3

    .line 435
    array-length v2, p0

    const/4 v4, 0x0

    move-object v5, v1

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v6, p0, v4

    const-string v7, "sdkversion"

    .line 436
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v5, v6

    :cond_0
    const-string v7, "product"

    .line 439
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    move-object v6, v1

    .line 444
    :goto_1
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 445
    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 446
    array-length v2, p0

    if-le v2, v3, :cond_3

    .line 447
    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 448
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 449
    invoke-static {v1}, Lcom/amap/api/col/s/cr;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 450
    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 451
    array-length v0, p0

    if-le v0, v3, :cond_3

    .line 452
    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 453
    invoke-static {v1, p0}, Lcom/amap/api/col/s/cr;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    const-string v0, "ht"

    const-string v2, "pnfp"

    .line 465
    invoke-static {p0, v0, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-object v1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(I)V
    .locals 0

    .line 257
    iput p1, p0, Lcom/amap/api/col/s/dz;->l:I

    return-void
.end method

.method public final a(Lcom/amap/api/col/s/dz$a;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/amap/api/col/s/dz;->g:Lcom/amap/api/col/s/dz$a;

    return-void
.end method

.method public final a(Lcom/amap/api/col/s/dz$b;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lcom/amap/api/col/s/dz;->h:Lcom/amap/api/col/s/dz$b;

    return-void
.end method

.method public final a(Lcom/amap/api/col/s/dz$c;)V
    .locals 1

    .line 330
    sget-object v0, Lcom/amap/api/col/s/dz$c;->b:Lcom/amap/api/col/s/dz$c;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/amap/api/col/s/dz;->f:Z

    return-void
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public final b(I)V
    .locals 0

    .line 266
    iput p1, p0, Lcom/amap/api/col/s/dz;->m:I

    return-void
.end method

.method protected b_()Z
    .locals 1

    .line 358
    iget-boolean v0, p0, Lcom/amap/api/col/s/dz;->c:Z

    return v0
.end method

.method public final c(I)V
    .locals 0

    .line 354
    iput p1, p0, Lcom/amap/api/col/s/dz;->b:I

    return-void
.end method

.method public d()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 0

    .line 370
    iput-object p1, p0, Lcom/amap/api/col/s/dz;->d:Ljava/lang/String;

    return-void
.end method

.method public abstract f()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract g()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public h()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected i()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method final k()Ljava/lang/String;
    .locals 1

    .line 130
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/s/dz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final l()Ljava/lang/String;
    .locals 1

    .line 167
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/s/dz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m()I
    .locals 1

    .line 270
    iget v0, p0, Lcom/amap/api/col/s/dz;->l:I

    return v0
.end method

.method public final n()Ljava/net/Proxy;
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/amap/api/col/s/dz;->n:Ljava/net/Proxy;

    return-object v0
.end method

.method protected final o()Lcom/amap/api/col/s/dz$a;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/amap/api/col/s/dz;->g:Lcom/amap/api/col/s/dz$a;

    return-object v0
.end method

.method protected final p()Z
    .locals 1

    .line 318
    iget-boolean v0, p0, Lcom/amap/api/col/s/dz;->a:Z

    return v0
.end method

.method public final q()V
    .locals 1

    const/4 v0, 0x1

    .line 322
    iput-boolean v0, p0, Lcom/amap/api/col/s/dz;->a:Z

    return-void
.end method

.method protected final r()Z
    .locals 1

    .line 326
    iget-boolean v0, p0, Lcom/amap/api/col/s/dz;->f:Z

    return v0
.end method

.method public final s()Lcom/amap/api/col/s/dt$a;
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/amap/api/col/s/dz;->o:Lcom/amap/api/col/s/dt$a;

    return-object v0
.end method

.method protected final t()Lcom/amap/api/col/s/dz$b;
    .locals 1

    .line 342
    iget-object v0, p0, Lcom/amap/api/col/s/dz;->h:Lcom/amap/api/col/s/dz$b;

    return-object v0
.end method

.method protected final u()I
    .locals 1

    .line 350
    iget v0, p0, Lcom/amap/api/col/s/dz;->b:I

    return v0
.end method

.method public final v()V
    .locals 1

    const/4 v0, 0x0

    .line 362
    iput-boolean v0, p0, Lcom/amap/api/col/s/dz;->c:Z

    return-void
.end method

.method protected final w()Ljava/lang/String;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/amap/api/col/s/dz;->d:Ljava/lang/String;

    return-object v0
.end method

.method protected final x()Z
    .locals 1

    .line 374
    iget-boolean v0, p0, Lcom/amap/api/col/s/dz;->e:Z

    return v0
.end method

.method protected final y()Ljava/lang/String;
    .locals 4

    .line 388
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->d()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 389
    :try_start_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 390
    iget-boolean v1, p0, Lcom/amap/api/col/s/dz;->a:Z

    if-eqz v1, :cond_0

    .line 391
    move-object v1, p0

    check-cast v1, Lcom/amap/api/col/s/du;

    invoke-virtual {v1}, Lcom/amap/api/col/s/du;->j()Ljava/lang/String;

    move-result-object v1

    .line 392
    invoke-static {v1}, Lcom/amap/api/col/s/dz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 394
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->g()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/s/dz;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception v1

    const-string v0, ""

    :goto_0
    const-string v2, "ht"

    const-string v3, "pnfr"

    .line 401
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-object v0
.end method
