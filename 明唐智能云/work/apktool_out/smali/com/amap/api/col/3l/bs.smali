.class public final Lcom/amap/api/col/3l/bs;
.super Ljava/lang/Object;
.source "NetFileFetch.java"

# interfaces
.implements Lcom/amap/api/col/3l/hy$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/bs$a;,
        Lcom/amap/api/col/3l/bs$b;
    }
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3l/bt;

.field b:J

.field c:J

.field d:J

.field e:Z

.field f:Lcom/amap/api/col/3l/bn;

.field g:J

.field h:Lcom/amap/api/col/3l/bs$a;

.field private i:Landroid/content/Context;

.field private j:Lcom/amap/api/col/3l/by;

.field private k:Ljava/lang/String;

.field private l:Lcom/amap/api/col/3l/if;

.field private m:Lcom/amap/api/col/3l/bo;

.field private n:Z


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/bt;Ljava/lang/String;Landroid/content/Context;Lcom/amap/api/col/3l/by;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    .line 49
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->c:J

    const/4 v2, 0x1

    .line 51
    iput-boolean v2, p0, Lcom/amap/api/col/3l/bs;->e:Z

    .line 63
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->g:J

    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lcom/amap/api/col/3l/bs;->n:Z

    .line 76
    invoke-virtual {p3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 75
    invoke-static {v0}, Lcom/amap/api/col/3l/bn;->a(Landroid/content/Context;)Lcom/amap/api/col/3l/bn;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/bs;->f:Lcom/amap/api/col/3l/bn;

    .line 77
    iput-object p1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    .line 79
    iput-object p3, p0, Lcom/amap/api/col/3l/bs;->i:Landroid/content/Context;

    .line 80
    iput-object p2, p0, Lcom/amap/api/col/3l/bs;->k:Ljava/lang/String;

    .line 81
    iput-object p4, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    .line 84
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->d()V

    return-void
.end method

.method private a(J)V
    .locals 5

    .line 332
    iget-wide v0, p0, Lcom/amap/api/col/3l/bs;->d:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 333
    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v2, :cond_0

    .line 335
    invoke-interface {v2, v0, v1, p1, p2}, Lcom/amap/api/col/3l/by;->a(JJ)V

    .line 336
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/amap/api/col/3l/bs;->g:J

    :cond_0
    return-void
.end method

.method private c()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    new-instance v1, Lcom/amap/api/col/3l/bz;

    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->k:Ljava/lang/String;

    invoke-direct {v1, v0}, Lcom/amap/api/col/3l/bz;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x7530

    .line 93
    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/bz;->setConnectionTimeout(I)V

    .line 94
    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/bz;->setSoTimeout(I)V

    .line 95
    new-instance v7, Lcom/amap/api/col/3l/if;

    iget-wide v2, p0, Lcom/amap/api/col/3l/bs;->b:J

    iget-wide v4, p0, Lcom/amap/api/col/3l/bs;->c:J

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getProtocol()I

    move-result v0

    const/4 v6, 0x2

    if-ne v0, v6, :cond_0

    const/4 v0, 0x1

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_0
    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3l/if;-><init>(Lcom/amap/api/col/3l/id;JJZ)V

    iput-object v7, p0, Lcom/amap/api/col/3l/bs;->l:Lcom/amap/api/col/3l/if;

    .line 96
    new-instance v0, Lcom/amap/api/col/3l/bo;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/bt;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    .line 97
    invoke-virtual {v2}, Lcom/amap/api/col/3l/bt;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lcom/amap/api/col/3l/bs;->b:J

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/col/3l/bo;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lcom/amap/api/col/3l/bs;->m:Lcom/amap/api/col/3l/bo;

    return-void
.end method

.method private d()V
    .locals 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/bt;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/bt;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 108
    iput-boolean v0, p0, Lcom/amap/api/col/3l/bs;->e:Z

    .line 109
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    .line 111
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->g()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->d:J

    .line 112
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->c:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    .line 114
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_0

    .line 115
    sget-object v1, Lcom/amap/api/col/3l/by$a;->c:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    :cond_0
    return-void

    :cond_1
    const-wide/16 v0, 0x0

    .line 121
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    .line 122
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->c:J

    return-void
.end method

.method private e()Z
    .locals 5

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/bt;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    .line 203
    invoke-virtual {v1}, Lcom/amap/api/col/3l/bt;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 205
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0xa

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private f()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/maps/AMapException;
        }
    .end annotation

    .line 219
    sget v0, Lcom/amap/api/col/3l/fk;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 223
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->i:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v3

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;

    .line 225
    sget v2, Lcom/amap/api/col/3l/fk;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v1, :cond_0

    return-void

    :catchall_0
    move-exception v2

    const-string v3, "SiteFileFetch"

    const-string v4, "authOffLineDownLoad"

    .line 229
    invoke-static {v2, v3, v4}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private g()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->i:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object v0

    .line 271
    iget-object v0, v0, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v1, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-eq v0, v1, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/bt;->a()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 280
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/ic;->b()Lcom/amap/api/col/3l/ic;

    new-instance v2, Lcom/amap/api/col/3l/bs$b;

    invoke-direct {v2, v0}, Lcom/amap/api/col/3l/bs$b;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getProtocol()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {v2, v0}, Lcom/amap/api/col/3l/ic;->d(Lcom/amap/api/col/3l/id;Z)Ljava/util/Map;

    move-result-object v1
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 282
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->printStackTrace()V

    :goto_1
    const/4 v0, -0x1

    if-eqz v1, :cond_3

    .line 290
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "Content-Length"

    .line 291
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 292
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 293
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_2

    :cond_3
    int-to-long v0, v0

    return-wide v0
.end method

.method private h()V
    .locals 7

    .line 308
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 310
    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/amap/api/col/3l/bs;->g:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 312
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->i()V

    .line 313
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->g:J

    .line 314
    iget-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/bs;->a(J)V

    :cond_0
    return-void
.end method

.method private i()V
    .locals 9

    .line 323
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->f:Lcom/amap/api/col/3l/bn;

    iget-object v1, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/bt;->e()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3l/bs;->a:Lcom/amap/api/col/3l/bt;

    .line 324
    invoke-virtual {v2}, Lcom/amap/api/col/3l/bt;->d()I

    move-result v2

    iget-wide v3, p0, Lcom/amap/api/col/3l/bs;->d:J

    iget-wide v5, p0, Lcom/amap/api/col/3l/bs;->b:J

    iget-wide v7, p0, Lcom/amap/api/col/3l/bs;->c:J

    .line 323
    invoke-virtual/range {v0 .. v8}, Lcom/amap/api/col/3l/bn;->a(Ljava/lang/String;IJJJ)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 131
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->d(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 133
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->f()V

    .line 143
    sget v0, Lcom/amap/api/col/3l/fk;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 147
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    sget-object v1, Lcom/amap/api/col/3l/by$a;->a:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    :cond_0
    return-void

    .line 154
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->e()Z

    move-result v0

    if-nez v0, :cond_2

    .line 156
    iput-boolean v1, p0, Lcom/amap/api/col/3l/bs;->e:Z

    .line 159
    :cond_2
    iget-boolean v0, p0, Lcom/amap/api/col/3l/bs;->e:Z

    if-eqz v0, :cond_4

    .line 160
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->g()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->d:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3

    .line 167
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->c:J

    :cond_3
    const-wide/16 v0, 0x0

    .line 169
    iput-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    .line 172
    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_5

    .line 173
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    invoke-interface {v0}, Lcom/amap/api/col/3l/by;->m()V

    .line 175
    :cond_5
    iget-wide v0, p0, Lcom/amap/api/col/3l/bs;->b:J

    iget-wide v2, p0, Lcom/amap/api/col/3l/bs;->c:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_6

    .line 176
    invoke-virtual {p0}, Lcom/amap/api/col/3l/bs;->onFinish()V

    return-void

    .line 178
    :cond_6
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->c()V

    .line 179
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->l:Lcom/amap/api/col/3l/if;

    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/if;->a(Lcom/amap/api/col/3l/hy$a;)V

    return-void

    .line 138
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_8

    .line 139
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    sget-object v1, Lcom/amap/api/col/3l/by$a;->b:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V
    :try_end_0
    .catch Lcom/amap/api/maps/AMapException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_8
    return-void

    :catch_0
    nop

    .line 189
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_9

    .line 190
    sget-object v1, Lcom/amap/api/col/3l/by$a;->c:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    :cond_9
    return-void

    :catch_1
    move-exception v0

    const-string v1, "SiteFileFetch"

    const-string v2, "download"

    .line 183
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_a

    .line 185
    sget-object v1, Lcom/amap/api/col/3l/by$a;->a:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    :cond_a
    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/bs$a;)V
    .locals 0

    .line 462
    iput-object p1, p0, Lcom/amap/api/col/3l/bs;->h:Lcom/amap/api/col/3l/bs$a;

    return-void
.end method

.method public final b()V
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->l:Lcom/amap/api/col/3l/if;

    if-eqz v0, :cond_0

    .line 347
    invoke-virtual {v0}, Lcom/amap/api/col/3l/if;->a()V

    :cond_0
    return-void
.end method

.method public final onDownload([BJ)V
    .locals 1

    .line 439
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->m:Lcom/amap/api/col/3l/bo;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/bo;->a([B)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    iput-wide p2, p0, Lcom/amap/api/col/3l/bs;->b:J

    .line 456
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->h()V

    return-void

    :catch_0
    move-exception p1

    .line 441
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const-string p2, "fileAccessI"

    const-string p3, "fileAccessI.write(byte[] data)"

    .line 442
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    iget-object p1, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz p1, :cond_0

    .line 445
    sget-object p2, Lcom/amap/api/col/3l/by$a;->c:Lcom/amap/api/col/3l/by$a;

    invoke-interface {p1, p2}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    .line 448
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/bs;->l:Lcom/amap/api/col/3l/if;

    if-eqz p1, :cond_1

    .line 449
    invoke-virtual {p1}, Lcom/amap/api/col/3l/if;->a()V

    :cond_1
    return-void
.end method

.method public final onException(Ljava/lang/Throwable;)V
    .locals 2

    const/4 v0, 0x1

    .line 410
    iput-boolean v0, p0, Lcom/amap/api/col/3l/bs;->n:Z

    .line 411
    invoke-virtual {p0}, Lcom/amap/api/col/3l/bs;->b()V

    .line 416
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_0

    .line 417
    sget-object v1, Lcom/amap/api/col/3l/by$a;->b:Lcom/amap/api/col/3l/by$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/by;->a(Lcom/amap/api/col/3l/by$a;)V

    .line 420
    :cond_0
    instance-of p1, p1, Ljava/io/IOException;

    if-eqz p1, :cond_1

    return-void

    .line 429
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/bs;->m:Lcom/amap/api/col/3l/bo;

    if-eqz p1, :cond_2

    .line 430
    invoke-virtual {p1}, Lcom/amap/api/col/3l/bo;->a()V

    :cond_2
    return-void
.end method

.method public final onFinish()V
    .locals 1

    .line 371
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->h()V

    .line 373
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_0

    .line 374
    invoke-interface {v0}, Lcom/amap/api/col/3l/by;->n()V

    .line 378
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->m:Lcom/amap/api/col/3l/bo;

    if-eqz v0, :cond_1

    .line 379
    invoke-virtual {v0}, Lcom/amap/api/col/3l/bo;->a()V

    .line 385
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->h:Lcom/amap/api/col/3l/bs$a;

    if-eqz v0, :cond_2

    .line 386
    invoke-interface {v0}, Lcom/amap/api/col/3l/bs$a;->c()V

    :cond_2
    return-void
.end method

.method public final onStop()V
    .locals 1

    .line 358
    iget-boolean v0, p0, Lcom/amap/api/col/3l/bs;->n:Z

    if-eqz v0, :cond_0

    return-void

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bs;->j:Lcom/amap/api/col/3l/by;

    if-eqz v0, :cond_1

    .line 362
    invoke-interface {v0}, Lcom/amap/api/col/3l/by;->o()V

    .line 365
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/bs;->i()V

    return-void
.end method
