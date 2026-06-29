.class public Lc/t/m/g/c2;
.super Lc/t/m/g/r4;
.source "TML"


# instance fields
.field public final c:Lc/t/m/g/z1;

.field public final d:Z

.field public final e:Ljava/lang/String;

.field public f:J

.field public g:J

.field public h:J


# direct methods
.method public constructor <init>(Lc/t/m/g/z1;ZLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    .line 3
    iput-boolean p2, p0, Lc/t/m/g/c2;->d:Z

    .line 4
    iput-object p3, p0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lc/t/m/g/y4$a;)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/c2;->d:Z

    if-eqz v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    .line 2
    iput-wide v0, p0, Lc/t/m/g/c2;->h:J

    iput-wide v0, p0, Lc/t/m/g/c2;->g:J

    iput-wide v0, p0, Lc/t/m/g/c2;->f:J

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    .line 4
    :cond_1
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object p1

    .line 5
    :goto_0
    sget-object v0, Lc/t/m/g/y4$a;->a:Lc/t/m/g/y4$a;

    if-ne p1, v0, :cond_2

    const-wide/16 v0, 0x0

    .line 6
    iput-wide v0, p0, Lc/t/m/g/c2;->h:J

    iput-wide v0, p0, Lc/t/m/g/c2;->g:J

    iput-wide v0, p0, Lc/t/m/g/c2;->f:J

    goto :goto_2

    .line 8
    :cond_2
    sget-object v0, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne p1, v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    .line 9
    :goto_1
    iget-object v1, p0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->p()[J

    move-result-object v1

    aget-wide v2, v1, v0

    iput-wide v2, p0, Lc/t/m/g/c2;->f:J

    .line 10
    iget-object v1, p0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->q()[J

    move-result-object v1

    aget-wide v0, v1, v0

    iput-wide v0, p0, Lc/t/m/g/c2;->g:J

    .line 11
    iget-object v0, p0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->r()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/c2;->h:J

    .line 14
    :goto_2
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 15
    iget-object v0, p0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UploadLocalDirTask: updateMaxUploadSize: forceUpload="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lc/t/m/g/c2;->d:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", netStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_4

    const-string p1, "null"

    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", maxUploadSize[Once, 1Day, 1Month]=["

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc/t/m/g/c2;->f:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc/t/m/g/c2;->g:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc/t/m/g/c2;->h:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public c()V
    .locals 3

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/c2;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    const-string v2, "UploadLocalDirTask: runInnerSync error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public final d()V
    .locals 25

    move-object/from16 v0, p0

    .line 1
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v1

    .line 3
    sget-object v2, Lc/t/m/g/y4$a;->a:Lc/t/m/g/y4$a;

    if-eq v1, v2, :cond_1

    iget-object v2, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    .line 4
    invoke-virtual {v2}, Lc/t/m/g/z1;->o()Lc/t/m/g/z1$c;

    move-result-object v2

    sget-object v5, Lc/t/m/g/z1$c;->a:Lc/t/m/g/z1$c;

    if-ne v2, v5, :cond_0

    sget-object v2, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 5
    :goto_1
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "UploadLocalDirTask: runInnerSync: isDenyUpload="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", uploadFileNetType="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v7}, Lc/t/m/g/z1;->o()Lc/t/m/g/z1$c;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", networkStatus="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz v2, :cond_3

    goto/16 :goto_12

    .line 9
    :cond_3
    new-instance v2, Ljava/io/File;

    iget-object v5, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v5}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 10
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_12

    .line 13
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 15
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 16
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "UploadLocalDirTask: runInnerSync: listFiles() length="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v2, :cond_5

    const-string v9, "null"

    goto :goto_2

    :cond_5
    array-length v9, v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_2
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", curT="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", cost="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v5

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "ms"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_6
    invoke-static {v2}, Lc/t/m/g/b5;->c([Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    goto/16 :goto_12

    .line 20
    :cond_7
    invoke-virtual {v0, v1}, Lc/t/m/g/c2;->a(Lc/t/m/g/y4$a;)V

    .line 22
    new-instance v7, Lc/t/m/g/z0;

    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    const-string v11, "_30_days_f_traffic"

    invoke-static {v10, v11}, Lc/t/m/g/f2;->a(Lc/t/m/g/z1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "_0"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lc/t/m/g/z0;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 23
    new-instance v8, Lc/t/m/g/z0;

    invoke-static {}, Lc/t/m/g/f2;->a()Landroid/content/SharedPreferences;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-static {v12, v11}, Lc/t/m/g/f2;->a(Lc/t/m/g/z1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "_1"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Lc/t/m/g/z0;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 25
    sget-object v9, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne v1, v9, :cond_8

    move-object v1, v7

    goto :goto_3

    :cond_8
    move-object v1, v8

    .line 27
    :goto_3
    invoke-virtual {v7, v5, v6}, Lc/t/m/g/z0;->b(J)J

    move-result-wide v9

    invoke-virtual {v8, v5, v6}, Lc/t/m/g/z0;->b(J)J

    move-result-wide v11

    add-long/2addr v9, v11

    .line 28
    invoke-virtual {v1, v5, v6}, Lc/t/m/g/z0;->c(J)J

    move-result-wide v11

    .line 29
    iget-wide v13, v0, Lc/t/m/g/c2;->h:J

    cmp-long v1, v9, v13

    if-lez v1, :cond_9

    const/4 v1, 0x1

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    :goto_4
    iget-wide v13, v0, Lc/t/m/g/c2;->g:J

    cmp-long v15, v11, v13

    if-lez v15, :cond_a

    const/4 v13, 0x1

    goto :goto_5

    :cond_a
    const/4 v13, 0x0

    .line 31
    :goto_5
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v14

    const-string v15, ", "

    if-eqz v14, :cond_b

    .line 32
    iget-object v14, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "UploadLocalDirTask: runInnerSync: lastCost[1Day, 1Month]=["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "], exceedUpload[1Day, 1Month]=["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    if-nez v1, :cond_21

    if-eqz v13, :cond_c

    goto/16 :goto_12

    .line 37
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 38
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 39
    iget-object v4, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v4}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v4, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v4}, Lc/t/m/g/z1;->e()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 41
    invoke-static {v9}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 43
    :cond_d
    array-length v4, v2

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v4, :cond_12

    aget-object v10, v2, v9

    if-eqz v10, :cond_11

    .line 44
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_e

    goto :goto_8

    .line 47
    :cond_e
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 50
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_f
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_10

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/regex/Pattern;

    .line 51
    invoke-virtual {v13, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 52
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    if-eqz v14, :cond_f

    .line 54
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v10

    if-eqz v10, :cond_11

    iget-object v10, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "UploadLocalDirTask: runInnerSync: ignore fileName by regex:"

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 61
    :cond_10
    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    :goto_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 64
    :cond_12
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-le v2, v3, :cond_13

    .line 65
    new-instance v2, Lc/t/m/g/c2$a;

    invoke-direct {v2, v0}, Lc/t/m/g/c2$a;-><init>(Lc/t/m/g/c2;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_13
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    .line 74
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v4, v9, :cond_1f

    .line 76
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 77
    invoke-static {v9}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object v10

    .line 78
    iget-object v11, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    invoke-virtual {v11}, Lc/t/m/g/z1;->A()Z

    move-result v11

    if-eqz v11, :cond_14

    .line 79
    invoke-static {v10}, Lc/t/m/g/y3;->a([B)[B

    move-result-object v10

    .line 81
    :cond_14
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v11

    if-eqz v11, :cond_15

    iget-object v11, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "UploadLocalDirTask: runInnerSync: fileName="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", fileLength="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ", encBytesLen="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v13, v10

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    :cond_15
    invoke-static {v10}, Lc/t/m/g/b5;->a([B)Z

    move-result v11

    if-eqz v11, :cond_16

    .line 83
    invoke-static {v9}, Lc/t/m/g/k4;->a(Ljava/io/File;)Z

    move-object/from16 v16, v1

    move/from16 v19, v4

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-wide v6, v5

    goto/16 :goto_f

    .line 86
    :cond_16
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v11

    .line 87
    invoke-virtual {v0, v11}, Lc/t/m/g/c2;->a(Lc/t/m/g/y4$a;)V

    .line 88
    sget-object v12, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne v11, v12, :cond_17

    move-object v12, v7

    goto :goto_a

    :cond_17
    move-object v12, v8

    .line 91
    :goto_a
    invoke-virtual {v12, v5, v6}, Lc/t/m/g/z0;->c(J)J

    move-result-wide v13

    .line 92
    invoke-virtual {v7, v5, v6}, Lc/t/m/g/z0;->b(J)J

    move-result-wide v16

    invoke-virtual {v8, v5, v6}, Lc/t/m/g/z0;->b(J)J

    move-result-wide v18

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    add-long v7, v16, v18

    move-object/from16 v16, v1

    .line 94
    array-length v1, v10

    move-wide/from16 v17, v5

    move v6, v4

    int-to-long v4, v1

    add-long/2addr v4, v2

    move-wide/from16 v22, v4

    iget-wide v4, v0, Lc/t/m/g/c2;->f:J

    cmp-long v1, v22, v4

    if-lez v1, :cond_18

    const/4 v1, 0x1

    goto :goto_b

    :cond_18
    const/4 v1, 0x0

    .line 95
    :goto_b
    array-length v4, v10

    int-to-long v4, v4

    add-long/2addr v4, v13

    move-wide/from16 v22, v4

    iget-wide v4, v0, Lc/t/m/g/c2;->g:J

    cmp-long v19, v22, v4

    if-lez v19, :cond_19

    const/4 v4, 0x1

    goto :goto_c

    :cond_19
    const/4 v4, 0x0

    .line 96
    :goto_c
    array-length v5, v10

    move/from16 v19, v6

    int-to-long v5, v5

    add-long/2addr v5, v7

    move-wide/from16 v22, v5

    iget-wide v5, v0, Lc/t/m/g/c2;->h:J

    cmp-long v24, v22, v5

    if-lez v24, :cond_1a

    const/4 v5, 0x1

    goto :goto_d

    :cond_1a
    const/4 v5, 0x0

    .line 98
    :goto_d
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 99
    iget-object v6, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    move-object/from16 v22, v12

    new-instance v12, Ljava/lang/StringBuilder;

    move-object/from16 v23, v9

    const-string v9, "UploadLocalDirTask: runInnerSync: exceedUpload[Once, 1Day, 1Month]=["

    invoke-direct {v12, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "], curUploadPre[Once, 1Day, 1Month]=["

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "], lenEncBytes="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v7, v10

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", fileName="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ",networkStatus="

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 101
    invoke-static {v6, v7}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e

    :cond_1b
    move-object/from16 v23, v9

    move-object/from16 v22, v12

    :goto_e
    if-nez v1, :cond_1e

    if-nez v4, :cond_1e

    if-eqz v5, :cond_1c

    goto :goto_10

    .line 110
    :cond_1c
    new-instance v1, Lc/t/m/g/d2;

    iget-object v4, v0, Lc/t/m/g/c2;->c:Lc/t/m/g/z1;

    iget-object v5, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    move-object/from16 v9, v23

    invoke-direct {v1, v4, v9, v10, v5}, Lc/t/m/g/d2;-><init>(Lc/t/m/g/z1;Ljava/io/File;[BLjava/lang/String;)V

    .line 111
    invoke-virtual {v1}, Lc/t/m/g/d2;->d()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 113
    array-length v1, v10

    int-to-long v4, v1

    add-long/2addr v2, v4

    .line 114
    array-length v1, v10

    int-to-long v4, v1

    move-wide/from16 v6, v17

    move-object/from16 v8, v22

    invoke-virtual {v8, v6, v7, v4, v5}, Lc/t/m/g/z0;->a(JJ)V

    :goto_f
    add-int/lit8 v4, v19, 0x1

    move-wide v5, v6

    move-object/from16 v1, v16

    move-object/from16 v7, v20

    move-object/from16 v8, v21

    goto/16 :goto_9

    :cond_1d
    move-wide/from16 v6, v17

    .line 116
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, v0, Lc/t/m/g/c2;->e:Ljava/lang/String;

    const-string v2, "UploadLocalDirTask: runInnerSync: uploadFailed, break it."

    invoke-static {v1, v2}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11

    :cond_1e
    :goto_10
    move-wide/from16 v6, v17

    goto :goto_11

    :cond_1f
    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-wide v6, v5

    :cond_20
    :goto_11
    move-object/from16 v1, v20

    .line 121
    invoke-virtual {v1, v6, v7}, Lc/t/m/g/z0;->d(J)V

    move-object/from16 v1, v21

    .line 122
    invoke-virtual {v1, v6, v7}, Lc/t/m/g/z0;->d(J)V

    :cond_21
    :goto_12
    return-void
.end method
