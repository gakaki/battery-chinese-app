.class public Lc/t/m/g/p6$c;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/p6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:J

.field public c:Z

.field public d:Z

.field public e:I

.field public f:Lc/t/m/g/t6$c;

.field public final synthetic g:Lc/t/m/g/p6;


# direct methods
.method public constructor <init>(Lc/t/m/g/p6;Landroid/os/Looper;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string p1, "TxLocManagerImpl#MyHandler"

    .line 3
    iput-object p1, p0, Lc/t/m/g/p6$c;->a:Ljava/lang/String;

    const/4 p1, 0x0

    .line 8
    iput p1, p0, Lc/t/m/g/p6$c;->e:I

    .line 443
    new-instance p2, Lc/t/m/g/p6$c$a;

    invoke-direct {p2, p0}, Lc/t/m/g/p6$c$a;-><init>(Lc/t/m/g/p6$c;)V

    iput-object p2, p0, Lc/t/m/g/p6$c;->f:Lc/t/m/g/t6$c;

    const-wide/16 v0, 0x0

    .line 444
    iput-wide v0, p0, Lc/t/m/g/p6$c;->b:J

    .line 445
    iput-boolean p1, p0, Lc/t/m/g/p6$c;->c:Z

    .line 446
    iput-boolean p1, p0, Lc/t/m/g/p6$c;->d:Z

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6$c;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lc/t/m/g/p6$c;->b(I)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 51
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->i()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/w5;->u()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 53
    iget-object v2, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lc/t/m/g/w5;->b(J)V

    :cond_0
    return-void
.end method

.method public final a(I)V
    .locals 13

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3
    iget-object v2, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->x(Lc/t/m/g/p6;)J

    move-result-wide v2

    sub-long v2, v0, v2

    .line 4
    iget-object v4, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v4}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v4}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v4

    invoke-virtual {v4}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v4

    sub-long v4, v0, v4

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    .line 5
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    const-string v7, "handleLocFailed"

    if-eqz v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "error:"

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", locTimeDiff:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v6

    const-string v8, "cache"

    const-string v9, "AllowUseCache"

    const/4 v10, 0x0

    if-nez v6, :cond_4

    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v6

    if-eqz v6, :cond_4

    const-wide/32 v11, 0xafc8

    cmp-long v6, v4, v11

    if-gez v6, :cond_4

    .line 9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "use cache location"

    invoke-static {v7, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_2
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 11
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    invoke-virtual {v0, v8}, Lc/t/m/g/v7;->a(Ljava/lang/String;)Lc/t/m/g/v7;

    .line 13
    :cond_3
    invoke-virtual {p0, p1}, Lc/t/m/g/p6$c;->b(I)V

    return-void

    .line 18
    :cond_4
    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v6

    if-eqz v6, :cond_6

    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v6

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v6, v9, v10}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 19
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "isAllowCache == true, use cache location"

    invoke-static {v7, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_5
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    invoke-virtual {v0, v8}, Lc/t/m/g/v7;->a(Ljava/lang/String;)Lc/t/m/g/v7;

    .line 21
    invoke-virtual {p0, p1}, Lc/t/m/g/p6$c;->b(I)V

    return-void

    .line 26
    :cond_6
    sget-boolean v6, Lc/t/m/g/m7;->a:Z

    if-eqz v6, :cond_b

    .line 28
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "nlpTimeDiff: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_7
    iget-object v4, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v4}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v4

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const-wide/16 v4, 0x7530

    cmp-long v6, v2, v4

    if-lez v6, :cond_a

    .line 30
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "mNlpProvider.startup()"

    invoke-static {v7, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_8
    iget-object v2, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2, v0, v1}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;J)J

    .line 32
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v1}, Lc/t/m/g/p6;->k(Lc/t/m/g/p6;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_9

    const/4 v10, 0x1

    :cond_9
    invoke-virtual {v0, v10}, Lc/t/m/g/t6;->a(Z)V

    .line 33
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/p6$c;->f:Lc/t/m/g/t6$c;

    invoke-virtual {v0, v1}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6$c;)V

    .line 34
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v1}, Lc/t/m/g/p6;->m(Lc/t/m/g/p6;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/t6;->a(Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v1}, Lc/t/m/g/p6;->k(Lc/t/m/g/p6;)I

    move-result v1

    invoke-virtual {v0, v1}, Lc/t/m/g/t6;->a(I)V

    .line 36
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/t6;->b(I)V

    .line 37
    iget-object p1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {p1}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc/t/m/g/t6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;)V

    .line 38
    iget-object p1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {p1}, Lc/t/m/g/p6;->w(Lc/t/m/g/p6;)Lc/t/m/g/t6;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/t6;->b()Z

    return-void

    .line 41
    :cond_a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "don\'t start nlp location"

    invoke-static {v7, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 44
    :cond_b
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "not allow nlp location"

    invoke-static {v7, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_c
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    if-eqz v0, :cond_d

    const-wide/32 v0, 0xea60

    cmp-long v2, v4, v0

    if-gez v2, :cond_d

    .line 46
    invoke-virtual {p0, v10}, Lc/t/m/g/p6$c;->b(I)V

    return-void

    .line 48
    :cond_d
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v1, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    invoke-static {v0, p1, v1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z

    .line 49
    invoke-virtual {p0, p1}, Lc/t/m/g/p6$c;->b(I)V

    .line 50
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "cache timeout, error location"

    invoke-static {v7, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

.method public final b(I)V
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 3
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v0

    const/16 v1, 0xc1f

    const-string v2, "TxLocManagerImpl#handleSingleLocationUpdate"

    if-nez v0, :cond_1

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 2"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {p1}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 7
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 3"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_2
    iget-object v0, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v2, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    invoke-static {v0, v2, p1, v1}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    :cond_3
    return-void
.end method

.method public final b()Z
    .locals 3

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v1}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v1}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "NetLocAccOptimize"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput v0, p0, Lc/t/m/g/p6$c;->e:I

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "cc startup useid: "

    const-string v3, "MSG_ID_HTTP_LOCATION_RESPONSE updateLastLocation: "

    const-string v4, "nation code is "

    const-string v5, "indoor stop,"

    const-string v6, "isGpsValid(): "

    const-string v7, "loc:"

    const-string v8, "bad json "

    const-string v9, "nationcode, response: "

    const-string v10, "response:"

    const-string v11, "request:"

    const-string v12, "MSG_ID_HTTP_LOCATION_RESPONSE -> response: "

    const-string v13, "MSG_ID_TIMED_CALLBACK mLastLocation: "

    const-string v14, "the daemonLocation, so we delay long time upload:"

    const-string v15, "https://apis.map.qq.com/ws/geocoder/v1/?location="

    move-object/from16 v16, v8

    const-string v8, "nationcode, request bundle: "

    move-object/from16 v17, v14

    const-string v14, "nationcode, requestLevel="

    move-object/from16 v18, v4

    const-string v4, "handleMessage: bad json "

    move-object/from16 v19, v4

    .line 1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v9

    iget-object v9, v1, Lc/t/m/g/p6$c;->a:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "#handleMessage"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2
    iget-object v9, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v9}, Lc/t/m/g/p6;->D(Lc/t/m/g/p6;)Ljava/lang/Object;

    move-result-object v9

    monitor-enter v9

    move-object/from16 v21, v15

    .line 3
    :try_start_0
    iget-object v15, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v15}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v15

    invoke-static {v15}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_0

    iget-object v15, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v15}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_0

    iget-object v15, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v15}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;)Lc/t/m/g/p6$d;

    move-result-object v15

    move-object/from16 v22, v8

    sget-object v8, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    if-ne v15, v8, :cond_1

    .line 4
    monitor-exit v9

    return-void

    :cond_0
    move-object/from16 v22, v8

    .line 6
    :cond_1
    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 7
    iget-object v8, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v8

    .line 9
    invoke-virtual {v8}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result v9

    .line 10
    iget-object v15, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    move-object/from16 v23, v14

    invoke-static {v15}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;)J

    move-result-wide v14

    move-object/from16 v30, v8

    .line 12
    :try_start_1
    iget v8, v0, Landroid/os/Message;->what:I

    move-object/from16 v24, v10

    const/16 v10, 0x22b

    if-eq v8, v10, :cond_5c

    const/16 v10, 0x3e9

    const-wide/16 v27, 0x0

    if-eq v8, v10, :cond_5a

    const/16 v10, 0xf97

    if-eq v8, v10, :cond_55

    const/16 v10, 0xf9d

    move-object/from16 v25, v11

    if-eq v8, v10, :cond_4d

    const/16 v11, 0xf9f

    if-eq v8, v11, :cond_35

    const/16 v11, 0x176d

    if-eq v8, v11, :cond_34

    const/16 v11, 0x176f

    if-eq v8, v11, :cond_2e

    const/16 v11, 0x1f3f

    if-eq v8, v11, :cond_2a

    const/16 v11, 0x1386

    if-eq v8, v11, :cond_24

    const/16 v11, 0x1387

    const/16 v10, 0x194

    if-eq v8, v11, :cond_c

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_c

    .line 15
    :pswitch_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "MSG_ID_TIMED_CALLBACK"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_2
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual/range {v30 .. v30}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v2

    cmp-long v0, v2, v27

    if-lez v0, :cond_4

    .line 17
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;)V

    .line 18
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "send msg MSG_ID_USER_LOCATION_CHANGED(3101)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_3
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v2

    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v3

    const/16 v5, 0xc1d

    invoke-static {v0, v2, v3, v5}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    .line 20
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/v7;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    cmp-long v0, v14, v27

    if-lez v0, :cond_60

    .line 23
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "send msg MSG_ID_TIMED_CALLBACK, "

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/16 v0, 0x2edf

    .line 24
    invoke-virtual {v1, v0, v14, v15}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    .line 28
    :pswitch_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "MSG_ID_DIRECT_CALLBACK(11998)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_6
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 30
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;)V

    .line 31
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "to processLocationChanged, send msg MSG_ID_USER_LOCATION_CHANGED(3101)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_7
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v2

    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v3

    const/16 v5, 0xc1d

    invoke-static {v0, v2, v3, v5}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 36
    :pswitch_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "MSG_ID_TIME_OUT_CALLBACK(11997)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_8
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    const/16 v2, 0xc1f

    if-nez v0, :cond_a

    .line 38
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "mLastLocation is null, to processLocationChanged"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    :cond_9
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v3, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    const/16 v5, 0xc1d

    invoke-static {v0, v3, v10, v5}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    .line 40
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v3, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    invoke-static {v0, v3, v10, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 42
    :cond_a
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v3

    invoke-static {v0, v3}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;)V

    .line 43
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "mLastLocation is not null, to processLocationChanged"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_b
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v3

    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v5

    const/16 v6, 0xc1d

    invoke-static {v0, v3, v5, v6}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    .line 45
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v3

    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->e(Lc/t/m/g/p6;)I

    move-result v5

    invoke-static {v0, v3, v5, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 384
    :cond_c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8

    if-eqz v8, :cond_d

    const-string v8, "MSG_ID_HTTP_LOCATION_RESPONSE(4999)"

    invoke-static {v4, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    :cond_d
    invoke-virtual {v1}, Lc/t/m/g/p6$c;->a()V

    const/16 v8, 0x1386

    .line 387
    invoke-virtual {v1, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 388
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    .line 389
    iget-object v8, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 390
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lc/t/m/g/u6$b;

    .line 391
    iget-object v11, v0, Lc/t/m/g/u6$b;->e:Ljava/lang/Object;

    check-cast v11, Lc/t/m/g/g7;

    .line 392
    iget-object v13, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-virtual {v11}, Lc/t/m/g/g7;->a()Lc/t/m/g/k7;

    move-result-object v11

    invoke-static {v13, v11}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/k7;)Lc/t/m/g/k7;

    .line 393
    iget-object v0, v0, Lc/t/m/g/u6$b;->g:Ljava/lang/String;

    .line 395
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    if-eqz v11, :cond_e

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 398
    :cond_e
    :try_start_2
    new-instance v11, Lc/t/m/g/v7$b;

    invoke-direct {v11}, Lc/t/m/g/v7$b;-><init>()V

    .line 399
    invoke-virtual {v11, v8}, Lc/t/m/g/v7$b;->a(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v11

    invoke-virtual {v11, v9}, Lc/t/m/g/v7$b;->a(I)Lc/t/m/g/v7$b;

    move-result-object v9

    const-string v11, "network"

    .line 400
    invoke-virtual {v9, v11}, Lc/t/m/g/v7$b;->b(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v9

    invoke-virtual {v9}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v9

    .line 405
    invoke-virtual {v9}, Lc/t/m/g/v7;->isMockGps()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_f

    .line 406
    iput-boolean v12, v1, Lc/t/m/g/p6$c;->d:Z

    .line 408
    :cond_f
    invoke-static {v9}, Lc/t/m/g/v7;->e(Lc/t/m/g/v7;)V

    .line 409
    iget-object v11, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v11}, Lc/t/m/g/p6;->q(Lc/t/m/g/p6;)Lc/t/m/g/b;

    move-result-object v12

    if-eqz v12, :cond_10

    .line 412
    invoke-virtual {v9}, Lc/t/m/g/v7;->b()J

    move-result-wide v13

    iget-object v11, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v11}, Lc/t/m/g/p6;->k(Lc/t/m/g/p6;)I

    move-result v15

    .line 413
    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v16

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v18

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v11

    float-to-double v10, v11

    move-wide/from16 v20, v10

    .line 414
    invoke-virtual/range {v12 .. v21}, Lc/t/m/g/b;->a(JIDDD)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 447
    :cond_10
    :try_start_3
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v0, v10, v11}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;J)J

    .line 448
    invoke-virtual {v9}, Lc/t/m/g/v7;->getIndoorBuildingId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v8, v0, 0x1

    if-nez v0, :cond_11

    .line 449
    iget-object v10, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v10}, Lc/t/m/g/p6;->r(Lc/t/m/g/p6;)I

    move-result v10

    const/4 v12, 0x1

    if-ne v10, v12, :cond_11

    .line 450
    iget-object v10, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v11, 0x2

    invoke-static {v10, v11}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;I)I

    const/4 v10, 0x0

    .line 451
    iput v10, v1, Lc/t/m/g/p6$c;->e:I

    .line 453
    :cond_11
    iget-object v10, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v10}, Lc/t/m/g/p6;->r(Lc/t/m/g/p6;)I

    move-result v10

    const/4 v11, 0x2

    if-ne v10, v11, :cond_14

    if-eqz v0, :cond_12

    .line 455
    iget v10, v1, Lc/t/m/g/p6$c;->e:I

    const/16 v31, 0x1

    add-int/lit8 v10, v10, 0x1

    iput v10, v1, Lc/t/m/g/p6$c;->e:I

    goto :goto_0

    :cond_12
    const/4 v10, 0x0

    .line 458
    iput v10, v1, Lc/t/m/g/p6$c;->e:I

    .line 461
    :goto_0
    iget v10, v1, Lc/t/m/g/p6$c;->e:I

    const/4 v11, 0x5

    if-lt v10, v11, :cond_14

    .line 464
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v10

    if-eqz v10, :cond_13

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v5

    invoke-virtual {v5}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    :cond_13
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v12, 0x1

    invoke-static {v5, v12}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;I)I

    const/4 v10, 0x0

    .line 467
    iput v10, v1, Lc/t/m/g/p6$c;->e:I

    .line 470
    :cond_14
    invoke-virtual {v9}, Lc/t/m/g/v7;->c()V

    .line 471
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v5, :cond_15

    const-string v5, "NET_UPDATE"

    :try_start_4
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    :cond_15
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v5, :cond_16

    const-string v5, "UPDATE_LOCATION"

    :try_start_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->s(Lc/t/m/g/p6;)Z

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", isIndoorLocation: "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", mIndoorLocationStatus: "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->r(Lc/t/m/g/p6;)I

    move-result v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    :cond_16
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->s(Lc/t/m/g/p6;)Z

    move-result v5

    if-eqz v5, :cond_18

    if-nez v0, :cond_17

    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->r(Lc/t/m/g/p6;)I

    move-result v0

    if-lez v0, :cond_17

    goto :goto_1

    :cond_17
    const/4 v10, 0x1

    goto :goto_3

    .line 477
    :cond_18
    :goto_1
    invoke-virtual {v1}, Lc/t/m/g/p6$c;->b()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 478
    invoke-static {v9}, Lc/t/m/g/v7;->f(Lc/t/m/g/v7;)V

    goto :goto_2

    .line 480
    :cond_19
    invoke-static {v9, v8}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;Z)Lc/t/m/g/v7;

    .line 481
    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    if-nez v0, :cond_1a

    .line 482
    invoke-static {v9}, Lc/t/m/g/v7;->c(Lc/t/m/g/v7;)Lc/t/m/g/v7;

    .line 485
    :cond_1a
    :goto_2
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v10, 0x0

    invoke-static {v0, v10, v9}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z

    move-result v0

    .line 486
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v5, :cond_1b

    const-string v5, "UPDATE_LOCATION"

    :try_start_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    move v10, v0

    .line 490
    :goto_3
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    if-eqz v0, :cond_1c

    if-eqz v10, :cond_1c

    .line 491
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->d(Lc/t/m/g/p6;)Lc/t/m/g/v7;

    move-result-object v0

    invoke-static {v0, v9}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;Lc/t/m/g/v7;)Lc/t/m/g/v7;

    :cond_1c
    const/4 v10, 0x0

    .line 494
    invoke-virtual {v1, v10}, Lc/t/m/g/p6$c;->b(I)V

    .line 495
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0, v9}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;Lc/t/m/g/v7;)Lc/t/m/g/v7;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 506
    :try_start_7
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v0

    .line 507
    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w5;->r()Ljava/lang/String;

    move-result-object v3

    .line 508
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1d

    move-object v0, v3

    .line 512
    :cond_1d
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v5, :cond_1e

    const-string v5, "TxCC"

    :try_start_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",outerid: "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",lid: "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",use final imei to CC: "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    :cond_1e
    invoke-static {}, Lc/t/m/g/q0;->i()Lc/t/m/g/q0;

    move-result-object v2

    invoke-virtual {v2, v0}, Lc/t/m/g/q0;->b(Ljava/lang/String;)V

    .line 515
    invoke-static {}, Lc/t/m/g/q0;->i()Lc/t/m/g/q0;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/k3;->e()I

    .line 517
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v0

    invoke-virtual {v9}, Lc/t/m/g/v7;->getIndoorLocationType()I

    move-result v2

    invoke-virtual {v9}, Lc/t/m/g/v7;->getadCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/n5;->a(ILjava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_4

    :catch_0
    move-exception v0

    .line 519
    :try_start_9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1f

    const-string v2, "TxCC"

    const-string v3, ""

    invoke-static {v2, v3, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 523
    :cond_1f
    :goto_4
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->n(Lc/t/m/g/p6;)Lc/t/m/g/v5;

    move-result-object v0

    iget-object v0, v0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v0}, Lc/t/m/g/w7;->a(Landroid/content/Context;)V

    goto/16 :goto_c

    .line 524
    :catch_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_20

    const-string v2, "handleLocationfailed due to use json to build txlocation with exception"

    invoke-static {v4, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    :cond_20
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "LOC"

    const-string v3, "server location error."

    invoke-static {v2, v3}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    :cond_21
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v2, :cond_22

    const-string v2, "LOC"

    :try_start_a
    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v5, v25

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    :cond_22
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    if-eqz v0, :cond_23

    const-string v0, "LOC"

    :try_start_b
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v24

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    const/16 v0, 0x194

    .line 528
    invoke-virtual {v1, v0}, Lc/t/m/g/p6$c;->a(I)V

    goto/16 :goto_c

    .line 633
    :cond_24
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "MSG_ID_HTTP_LOCATION_TIMEOUT(4998)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    :cond_25
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->i()J

    move-result-wide v2

    const-wide/16 v5, -0x1

    cmp-long v0, v2, v27

    if-nez v0, :cond_26

    .line 635
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Lc/t/m/g/w5;->b(J)V

    .line 637
    :cond_26
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "location timeout"

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 638
    :cond_27
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const v2, 0xafc8

    invoke-static {v0, v2, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;II)Z

    move-result v0

    if-nez v0, :cond_29

    .line 639
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_28

    const-string v0, "handleLocationfailed due to http location timeout "

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_28
    const/4 v12, 0x1

    .line 640
    invoke-virtual {v1, v12}, Lc/t/m/g/p6$c;->a(I)V

    .line 642
    :cond_29
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0, v5, v6}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;J)J

    return-void

    .line 49
    :cond_2a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2b

    const-string v0, "MSG_ID_NETWORK_CONNECTED(7999)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :cond_2b
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->f(Lc/t/m/g/p6;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 51
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "MSG_ID_NETWORK_CONNECTED(7999), is first loc return"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 55
    :cond_2c
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v2

    const-wide/16 v5, 0xfa0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 56
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->g(Lc/t/m/g/p6;)J

    move-result-wide v5

    cmp-long v0, v5, v27

    if-eqz v0, :cond_60

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->g(Lc/t/m/g/p6;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v0, v5, v2

    if-gez v0, :cond_2d

    goto/16 :goto_c

    .line 60
    :cond_2d
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "network connected --> prepare json"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto/16 :goto_5

    .line 357
    :cond_2e
    :try_start_c
    iget v2, v0, Landroid/os/Message;->arg1:I

    .line 358
    iget v3, v0, Landroid/os/Message;->arg2:I

    .line 359
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lc/t/m/g/v7;

    .line 360
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_2f

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v23

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v6

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", current NationCode: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lc/t/m/g/v7;->getNationCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    :cond_2f
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_30

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v22

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v6

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    :cond_30
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v5

    invoke-virtual {v5}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result v5

    if-lez v5, :cond_60

    invoke-virtual {v0}, Lc/t/m/g/v7;->getNationCode()I

    move-result v5

    if-nez v5, :cond_60

    .line 363
    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v21

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, "&key="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lc/t/m/g/m6;->d:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 364
    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->n(Lc/t/m/g/p6;)Lc/t/m/g/v5;

    move-result-object v6

    invoke-virtual {v6, v5}, Lc/t/m/g/v5;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 365
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_31

    new-instance v6, Ljava/lang/StringBuilder;

    move-object/from16 v7, v20

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    if-eqz v5, :cond_33

    .line 367
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 368
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const-string v7, "status"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v5, v7}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;I)I

    .line 369
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const-string v7, "result"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "ad_info"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "nation_code"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, v6}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;I)I

    .line 370
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_32

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v6, v18

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->u(Lc/t/m/g/p6;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", processLocationChanged"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    :cond_32
    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5, v0, v2, v3}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 373
    :cond_33
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    sget-object v2, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    const/4 v12, 0x1

    invoke-static {v0, v12, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z

    .line 374
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "get nation code failed, ERROR_NETWORK"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 378
    :try_start_d
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_60

    const-string v2, ""

    invoke-static {v4, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_c

    .line 382
    :cond_34
    iget v0, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v0}, Lc/t/m/g/p6$c;->a(I)V

    .line 383
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "handleLocationfailed due to MSG_ID_NLP_RETRY"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 643
    :cond_35
    :goto_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "MSG_ID_PREPARE_JSON(3999)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    :cond_36
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v12, 0x1

    invoke-static {v0, v12}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Z)Z

    const/16 v11, 0xf9f

    .line 645
    invoke-virtual {v1, v11}, Landroid/os/Handler;->removeMessages(I)V

    .line 647
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;)Lc/t/m/g/p6$d;

    move-result-object v0

    sget-object v2, Lc/t/m/g/p6$d;->b:Lc/t/m/g/p6$d;

    if-eq v0, v2, :cond_37

    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->i(Lc/t/m/g/p6;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 648
    :cond_37
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "up_daemon_delay"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v5, 0x1d4c0

    cmp-long v0, v2, v5

    if-gez v0, :cond_38

    move-wide v2, v5

    .line 653
    :cond_38
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_39

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v5, v17

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->j(Lc/t/m/g/p6;)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    :cond_39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->j(Lc/t/m/g/p6;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v0, v5, v2

    if-ltz v0, :cond_4c

    .line 655
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;J)J

    .line 662
    :cond_3a
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->k(Lc/t/m/g/p6;)I

    move-result v0

    .line 663
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3b

    const-string v2, "getFromLastKnownInfo"

    invoke-static {v4, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    :cond_3b
    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->l(Lc/t/m/g/p6;)Lc/t/m/g/g7;

    move-result-object v23

    if-nez v23, :cond_3e

    .line 666
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string v0, "handleLocationfailed due to getFromLastKnownInfo is null"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    :cond_3c
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string v0, "LOC"

    const-string v2, "info is null."

    invoke-static {v0, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    const/4 v11, 0x2

    .line 668
    invoke-virtual {v1, v11}, Lc/t/m/g/p6$c;->a(I)V

    return-void

    .line 671
    :cond_3e
    invoke-virtual/range {v23 .. v23}, Lc/t/m/g/g7;->b()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v5, v1, Lc/t/m/g/p6$c;->b:J

    sub-long/2addr v2, v5

    const-wide/32 v5, 0xea60

    cmp-long v7, v2, v5

    if-lez v7, :cond_3f

    const/4 v12, 0x1

    .line 672
    iput-boolean v12, v1, Lc/t/m/g/p6$c;->c:Z

    const/4 v10, 0x0

    .line 673
    iput-boolean v10, v1, Lc/t/m/g/p6$c;->d:Z

    .line 674
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lc/t/m/g/p6$c;->b:J

    goto :goto_6

    :cond_3f
    const/4 v10, 0x0

    .line 676
    iput-boolean v10, v1, Lc/t/m/g/p6$c;->c:Z

    .line 678
    :goto_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_40

    const-string v2, "toJsonString"

    invoke-static {v4, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 679
    :cond_40
    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->m(Lc/t/m/g/p6;)Ljava/lang/String;

    move-result-object v25

    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    .line 680
    invoke-static {v2}, Lc/t/m/g/p6;->n(Lc/t/m/g/p6;)Lc/t/m/g/v5;

    move-result-object v26

    iget-boolean v2, v1, Lc/t/m/g/p6$c;->c:Z

    iget-boolean v3, v1, Lc/t/m/g/p6$c;->d:Z

    iget-object v5, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;)Lc/t/m/g/p6$d;

    move-result-object v5

    sget-object v6, Lc/t/m/g/p6$d;->b:Lc/t/m/g/p6$d;

    if-ne v5, v6, :cond_41

    const/16 v29, 0x1

    goto :goto_7

    :cond_41
    const/16 v29, 0x0

    :goto_7
    move/from16 v27, v2

    move/from16 v28, v3

    move/from16 v24, v9

    .line 681
    invoke-virtual/range {v23 .. v29}, Lc/t/m/g/g7;->a(ILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v5, v23

    move/from16 v3, v24

    if-eqz v2, :cond_49

    .line 684
    invoke-static {v2}, Lc/t/m/g/m8;->a(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_42

    goto/16 :goto_8

    .line 694
    :cond_42
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_43

    const-string v6, "RUNNING_STATUS"

    invoke-static {v4, v6}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    :cond_43
    iget-object v6, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v6}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;)Lc/t/m/g/p6$d;

    move-result-object v6

    sget-object v7, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    if-ne v6, v7, :cond_45

    invoke-static/range {v30 .. v30}, Lc/t/m/g/m7;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;)Z

    move-result v6

    if-eqz v6, :cond_45

    .line 696
    new-instance v0, Lc/t/m/g/v7$b;

    invoke-direct {v0}, Lc/t/m/g/v7$b;-><init>()V

    const/4 v5, 0x0

    .line 697
    invoke-virtual {v0, v5}, Lc/t/m/g/v7$b;->a(Lc/t/m/g/v7;)Lc/t/m/g/v7$b;

    move-result-object v0

    invoke-virtual {v0, v3}, Lc/t/m/g/v7$b;->a(I)Lc/t/m/g/v7$b;

    move-result-object v0

    .line 698
    invoke-virtual {v0}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v0

    const-string v3, "UTF-8"

    .line 699
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/m7;->a(Lcom/tencent/map/geolocation/TencentLocation;[B)Lcom/tencent/map/geolocation/TencentLocation;

    .line 700
    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2, v0}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;)V

    .line 701
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_44

    const-string v2, "to processLocationChanged when isRequestRawData, send msg MSG_ID_USER_LOCATION_CHANGED(3101)"

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    :cond_44
    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/16 v5, 0xc1d

    const/4 v10, 0x0

    invoke-static {v2, v0, v10, v5}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V

    return-void

    .line 705
    :cond_45
    invoke-static {}, Lc/t/m/g/e6;->b()Z

    move-result v3

    if-eqz v3, :cond_46

    .line 706
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "!MOCK_LOCATION_FILTER, don\'t upload"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 710
    :cond_46
    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->f(Lc/t/m/g/p6;)Z

    move-result v3

    if-eqz v3, :cond_48

    .line 712
    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->o(Lc/t/m/g/p6;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_47

    const-string v6, "\"seed\":0"

    const-string v7, "\"seed\":1"

    .line 714
    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 715
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 717
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "first location, same request json, filter this"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 721
    :cond_47
    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Ljava/lang/String;)Ljava/lang/String;

    .line 725
    :cond_48
    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->p(Lc/t/m/g/p6;)Lc/t/m/g/u6;

    move-result-object v3

    invoke-virtual {v3, v2, v5, v0}, Lc/t/m/g/u6;->a(Ljava/lang/String;Lc/t/m/g/g7;I)V

    return-void

    .line 687
    :cond_49
    :goto_8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4a

    const-string v0, "handleLocationfailed due to bad json"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 688
    :cond_4a
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    if-eqz v0, :cond_4b

    const-string v0, "LOC"

    :try_start_e
    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v5, v16

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4b
    const/4 v11, 0x2

    .line 689
    invoke-virtual {v1, v11}, Lc/t/m/g/p6$c;->a(I)V

    return-void

    .line 726
    :cond_4c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "the daemonLocation, < daeInterval"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4d
    move v3, v9

    const/4 v10, 0x0

    .line 796
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string v0, "MSG_ID_SINGLE_PREPARE_JSON(3997)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    :cond_4e
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->l(Lc/t/m/g/p6;)Lc/t/m/g/g7;

    move-result-object v23

    if-eqz v23, :cond_4f

    .line 801
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->m(Lc/t/m/g/p6;)Ljava/lang/String;

    move-result-object v25

    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->n(Lc/t/m/g/p6;)Lc/t/m/g/v5;

    move-result-object v26

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v27, 0x0

    move/from16 v24, v3

    invoke-virtual/range {v23 .. v29}, Lc/t/m/g/g7;->a(ILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v0, v23

    .line 803
    invoke-static {v10}, Lc/t/m/g/m8;->a(Ljava/lang/String;)Z

    move-result v2

    const/16 v31, 0x1

    xor-int/lit8 v11, v2, 0x1

    goto :goto_9

    :cond_4f
    move-object/from16 v0, v23

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_9
    if-eqz v0, :cond_51

    if-eqz v11, :cond_50

    goto :goto_a

    .line 813
    :cond_50
    iget-object v2, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->p(Lc/t/m/g/p6;)Lc/t/m/g/u6;

    move-result-object v2

    iget-object v3, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->k(Lc/t/m/g/p6;)I

    move-result v3

    invoke-virtual {v2, v10, v0, v3}, Lc/t/m/g/u6;->a(Ljava/lang/String;Lc/t/m/g/g7;I)V

    return-void

    .line 814
    :cond_51
    :goto_a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    if-eqz v2, :cond_53

    if-nez v0, :cond_52

    const-string v0, "info3 is null"

    goto :goto_b

    :cond_52
    :try_start_f
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v2, v19

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b
    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    :cond_53
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_54

    const-string v0, "handleLocationfailed due to MSG_ID_SINGLE_PREPARE_JSON bad json"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    const/4 v11, 0x2

    .line 816
    invoke-virtual {v1, v11}, Lc/t/m/g/p6$c;->a(I)V

    return-void

    .line 822
    :cond_55
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_56

    const-string v0, "MSG_ID_CHECK_PREPARE_JSON(3991)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 823
    :cond_56
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->h(Lc/t/m/g/p6;)Z

    move-result v0

    if-nez v0, :cond_59

    .line 825
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_57

    const-string v0, "rany- send prepare json beacase no cell wifi gps"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 826
    :cond_57
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v0

    if-eqz v0, :cond_58

    const-string v0, "check: --> prepare json"

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    :cond_58
    const/16 v11, 0xf9f

    .line 827
    invoke-virtual {v1, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 828
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "P"

    const-string v2, "time out"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 831
    :cond_59
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "donot send prepare json beacase already send"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1041
    :cond_5a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5b

    const-string v0, "MSG_ID_STATISTICS_TIMED"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    :cond_5b
    invoke-virtual {v1, v10}, Landroid/os/Handler;->removeMessages(I)V

    .line 1043
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/o8;->d()V

    .line 1044
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget-wide v2, v0, Lc/t/m/g/o8;->b:J

    cmp-long v0, v2, v27

    if-lez v0, :cond_60

    .line 1045
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget-wide v2, v0, Lc/t/m/g/o8;->b:J

    invoke-virtual {v1, v10, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    .line 1046
    :cond_5c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5d

    const-string v0, "MSG_ID_CLEAR_WIFI(555)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1047
    :cond_5d
    iget-object v0, v1, Lc/t/m/g/p6$c;->g:Lc/t/m/g/p6;

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;Lc/t/m/g/k7;)Lc/t/m/g/k7;

    .line 1049
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_5e

    const-string v0, "WIFI"

    const-string v2, "rany- wifi clear req"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    :cond_5e
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v0

    if-eqz v0, :cond_5f

    const-string v0, "wifi disable: --> prepare json"

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    :cond_5f
    const/16 v11, 0xf9f

    .line 1051
    invoke-virtual {v1, v11}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1052
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget v2, v0, Lc/t/m/g/o8;->P:I

    const/16 v31, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lc/t/m/g/o8;->P:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    .line 1107
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_60

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_60
    :goto_c
    return-void

    :catchall_2
    move-exception v0

    .line 1108
    :try_start_10
    monitor-exit v9
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x2edd
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
