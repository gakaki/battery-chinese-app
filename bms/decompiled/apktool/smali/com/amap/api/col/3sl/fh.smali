.class public abstract Lcom/amap/api/col/3sl/fh;
.super Lcom/amap/api/col/3sl/io;
.source "BasicHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/amap/api/col/3sl/io;"
    }
.end annotation


# instance fields
.field protected a:Z

.field protected b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected c:I

.field protected d:Ljava/lang/String;

.field protected e:Landroid/content/Context;

.field protected f:Ljava/lang/String;

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Lcom/amap/api/col/3sl/io;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/fh;->a:Z

    iput v0, p0, Lcom/amap/api/col/3sl/fh;->c:I

    const-string v1, ""

    iput-object v1, p0, Lcom/amap/api/col/3sl/fh;->d:Ljava/lang/String;

    iput v0, p0, Lcom/amap/api/col/3sl/fh;->g:I

    iput-object v1, p0, Lcom/amap/api/col/3sl/fh;->f:Ljava/lang/String;

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fh;->a(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/fh;->b:Ljava/lang/Object;

    const/4 p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/fh;->c:I

    .line 55
    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/ServiceSettings;->getSoTimeOut()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/fh;->setSoTimeout(I)V

    .line 56
    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object p1

    .line 57
    invoke-virtual {p1}, Lcom/amap/api/services/core/ServiceSettings;->getConnectionTimeOut()I

    move-result p1

    .line 56
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/fh;->setConnectionTimeout(I)V

    return-void
.end method

.method private a(ILcom/amap/api/col/3sl/lb;Lcom/amap/api/col/3sl/io;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 231
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->b:Lcom/amap/api/col/3sl/lc$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/fh;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/fh;->a:Z

    if-eqz p1, :cond_1

    .line 233
    invoke-static {p3}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    goto :goto_1

    .line 235
    :cond_1
    invoke-static {p3}, Lcom/amap/api/col/3sl/lb;->e(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_2

    .line 239
    iget-object p2, p1, Lcom/amap/api/col/3sl/ld;->a:[B

    .line 240
    iget-object p1, p1, Lcom/amap/api/col/3sl/ld;->d:Ljava/lang/String;

    iput-object p1, p0, Lcom/amap/api/col/3sl/fh;->f:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    :goto_2
    return-object p2
.end method

.method private b([B)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 256
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/fh;->a([B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/fh;->f:Ljava/lang/String;

    return-object v0
.end method

.method private g()Ljava/lang/String;
    .locals 4

    .line 77
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/fh;->getIPV6URL()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    const-string v1, ".com/"

    const-string v2, "?"

    .line 82
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 83
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x5

    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    add-int/lit8 v1, v1, 0x5

    .line 88
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private h()Ljava/lang/Object;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 143
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3sl/fh;->e()Lcom/amap/api/col/3sl/gp$b;

    move-result-object v2

    .line 144
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/gp;->b(Lcom/amap/api/col/3sl/gp$b;)Z

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    iget v0, v1, Lcom/amap/api/col/3sl/fh;->c:I

    if-ge v6, v0, :cond_a

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v11, 0x1

    .line 150
    :try_start_1
    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Lcom/amap/api/services/core/ServiceSettings;->getProtocol()I

    move-result v0

    .line 153
    invoke-static {}, Lcom/amap/api/col/3sl/in;->a()Lcom/amap/api/col/3sl/in;

    move-result-object v12

    iget-object v13, v1, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    invoke-virtual {v12, v13}, Lcom/amap/api/col/3sl/in;->a(Landroid/content/Context;)V

    .line 154
    invoke-static {}, Lcom/amap/api/col/3sl/lb;->c()Lcom/amap/api/col/3sl/lb;

    move-result-object v12

    if-eqz v3, :cond_0

    .line 158
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v13

    invoke-virtual {v13, v2}, Lcom/amap/api/col/3sl/gp;->a(Lcom/amap/api/col/3sl/gp$b;)Lcom/amap/api/col/3sl/gp$c;

    move-result-object v13

    if-eqz v13, :cond_0

    .line 159
    iget-object v14, v13, Lcom/amap/api/col/3sl/gp$c;->a:Ljava/lang/Object;

    if-eqz v14, :cond_0

    .line 160
    iget-object v7, v13, Lcom/amap/api/col/3sl/gp$c;->a:Ljava/lang/Object;
    :try_end_1
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v8, v1, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    .line 162
    iget-object v14, v2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    iget-boolean v13, v13, Lcom/amap/api/col/3sl/gp$c;->b:Z

    invoke-static {v8, v14, v13}, Lcom/amap/api/col/3sl/gz;->a(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_2
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v8, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v4, v7

    const/4 v8, 0x1

    goto/16 :goto_7

    :catch_0
    move-exception v0

    const/4 v8, 0x1

    goto :goto_3

    :catch_1
    move-exception v0

    const/4 v8, 0x1

    goto :goto_4

    :cond_0
    :goto_1
    if-nez v7, :cond_1

    .line 170
    :try_start_3
    invoke-direct {v1, v0, v12, v1}, Lcom/amap/api/col/3sl/fh;->a(ILcom/amap/api/col/3sl/lb;Lcom/amap/api/col/3sl/io;)[B

    move-result-object v0

    .line 171
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 172
    invoke-direct {v1, v0}, Lcom/amap/api/col/3sl/fh;->b([B)Ljava/lang/Object;

    move-result-object v7

    iget-object v0, v1, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    .line 174
    invoke-direct/range {p0 .. p0}, Lcom/amap/api/col/3sl/fh;->g()Ljava/lang/String;

    move-result-object v14

    sub-long/2addr v12, v9

    invoke-static {v0, v14, v12, v13, v11}, Lcom/amap/api/col/3sl/gz;->a(Landroid/content/Context;Ljava/lang/String;JZ)V

    :cond_1
    iget v6, v1, Lcom/amap/api/col/3sl/fh;->c:I
    :try_end_3
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_3 .. :try_end_3} :catch_3
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_3

    if-nez v8, :cond_3

    .line 215
    :try_start_4
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    :goto_2
    invoke-virtual {v0, v2, v7}, Lcom/amap/api/col/3sl/gp;->a(Lcom/amap/api/col/3sl/gp$b;Ljava/lang/Object;)V
    :try_end_4
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v4, v7

    goto/16 :goto_7

    :catch_2
    move-exception v0

    .line 203
    :goto_3
    :try_start_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    iget-object v13, v1, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    .line 204
    invoke-direct/range {p0 .. p0}, Lcom/amap/api/col/3sl/fh;->g()Ljava/lang/String;

    move-result-object v14

    sub-long/2addr v11, v9

    invoke-static {v13, v14, v11, v12, v5}, Lcom/amap/api/col/3sl/gz;->a(Landroid/content/Context;Ljava/lang/String;JZ)V

    add-int/lit8 v6, v6, 0x1

    iget v9, v1, Lcom/amap/api/col/3sl/fh;->c:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-ge v6, v9, :cond_2

    if-eqz v3, :cond_3

    if-nez v8, :cond_3

    .line 215
    :try_start_6
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0
    :try_end_6
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_6 .. :try_end_6} :catch_5
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_2

    .line 211
    :cond_2
    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    const/4 v4, 0x0

    goto/16 :goto_7

    :catch_3
    move-exception v0

    .line 178
    :goto_4
    :try_start_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v14, v1, Lcom/amap/api/col/3sl/fh;->e:Landroid/content/Context;

    .line 179
    invoke-direct/range {p0 .. p0}, Lcom/amap/api/col/3sl/fh;->g()Ljava/lang/String;

    move-result-object v15

    sub-long/2addr v12, v9

    invoke-static {v14, v15, v12, v13, v5}, Lcom/amap/api/col/3sl/gz;->a(Landroid/content/Context;Ljava/lang/String;JZ)V

    add-int/lit8 v6, v6, 0x1

    iget v9, v1, Lcom/amap/api/col/3sl/fh;->c:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    const-string v10, "\u670d\u52a1\u5668\u8fde\u63a5\u5931\u8d25 - UnknownServiceException"

    const-string v12, "http\u6216socket\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    const-string v13, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    const-string v14, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    if-ge v6, v9, :cond_6

    :try_start_9
    iget v9, v1, Lcom/amap/api/col/3sl/fh;->g:I

    mul-int/lit16 v9, v9, 0x3e8

    int-to-long v4, v9

    .line 183
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_4
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    if-eqz v3, :cond_3

    if-nez v8, :cond_3

    .line 215
    :try_start_a
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    invoke-virtual {v0, v2, v7}, Lcom/amap/api/col/3sl/gp;->a(Lcom/amap/api/col/3sl/gp$b;Ljava/lang/Object;)V
    :try_end_a
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :cond_3
    const/4 v5, 0x0

    goto/16 :goto_0

    .line 185
    :catch_4
    :try_start_b
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 186
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 187
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_5

    .line 190
    :cond_4
    new-instance v4, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v5, v11, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    throw v4

    .line 188
    :cond_5
    :goto_5
    new-instance v4, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v12, v11, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    throw v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 194
    :cond_6
    :try_start_c
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 195
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    const-string v4, "\u672a\u77e5\u7684\u9519\u8bef"

    .line 196
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 197
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_6

    .line 200
    :cond_7
    new-instance v4, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v5, v11, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    throw v4

    .line 198
    :cond_8
    :goto_6
    new-instance v4, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v12, v11, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :goto_7
    if-eqz v3, :cond_9

    if-nez v8, :cond_9

    .line 215
    :try_start_d
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Lcom/amap/api/col/3sl/gp;->a(Lcom/amap/api/col/3sl/gp$b;Ljava/lang/Object;)V

    .line 217
    :cond_9
    throw v0
    :try_end_d
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_d .. :try_end_d} :catch_5
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    :cond_a
    return-object v7

    :catchall_3
    move-exception v0

    .line 222
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 223
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v2, "\u672a\u77e5\u9519\u8bef"

    invoke-direct {v0, v2}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_5
    move-exception v0

    .line 220
    goto :goto_9

    :goto_8
    throw v0

    :goto_9
    goto :goto_8
.end method


# virtual methods
.method protected abstract a(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation
.end method

.method protected a([B)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 101
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "utf-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v1, "ProtocalHandler"

    const-string v2, "loadData"

    .line 103
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    const-string p1, ""

    .line 105
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 108
    :cond_0
    invoke-static {v1}, Lcom/amap/api/col/3sl/fq;->b(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/fh;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    return-object v0
.end method

.method protected abstract c()Ljava/lang/String;
.end method

.method public final d()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/fh;->b:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 117
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/fh;->h()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 119
    invoke-direct {p0}, Lcom/amap/api/col/3sl/fh;->g()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/amap/api/col/3sl/fh;->f()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/amap/api/col/3sl/gz;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/services/core/AMapException;)V

    .line 120
    throw v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected e()Lcom/amap/api/col/3sl/gp$b;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRequestHead()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSDKName()Ljava/lang/String;
    .locals 1

    const-string v0, "sea"

    return-object v0
.end method
