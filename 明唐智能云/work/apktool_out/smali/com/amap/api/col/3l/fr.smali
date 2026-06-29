.class public final Lcom/amap/api/col/3l/fr;
.super Ljava/lang/Object;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/fr$c;,
        Lcom/amap/api/col/3l/fr$a;,
        Lcom/amap/api/col/3l/fr$b;,
        Lcom/amap/api/col/3l/fr$d;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/amap/api/col/3l/fr$b;

.field private static volatile b:Lcom/amap/api/col/3l/fr$d;

.field private static volatile c:Ljava/lang/String;

.field private static volatile d:Ljava/lang/String;

.field private static volatile e:J

.field private static volatile f:Lcom/amap/api/col/3l/fr$a;

.field private static volatile g:J

.field private static volatile h:Ljava/lang/String;

.field private static volatile i:Ljava/lang/String;

.field private static volatile j:J

.field private static volatile k:J

.field private static volatile l:Z

.field private static volatile m:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 125
    sget-object v0, Lcom/amap/api/col/3l/fr$b;->a:Lcom/amap/api/col/3l/fr$b;

    sput-object v0, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    .line 128
    sget-object v0, Lcom/amap/api/col/3l/fr$d;->a:Lcom/amap/api/col/3l/fr$d;

    sput-object v0, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    const-string v0, ""

    .line 131
    sput-object v0, Lcom/amap/api/col/3l/fr;->c:Ljava/lang/String;

    .line 134
    sput-object v0, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 137
    sput-wide v1, Lcom/amap/api/col/3l/fr;->e:J

    .line 140
    sget-object v3, Lcom/amap/api/col/3l/fr$a;->a:Lcom/amap/api/col/3l/fr$a;

    sput-object v3, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    .line 143
    sput-wide v1, Lcom/amap/api/col/3l/fr;->g:J

    .line 146
    sput-object v0, Lcom/amap/api/col/3l/fr;->h:Ljava/lang/String;

    .line 149
    sput-object v0, Lcom/amap/api/col/3l/fr;->i:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 151
    sput-wide v0, Lcom/amap/api/col/3l/fr;->j:J

    .line 152
    sput-wide v0, Lcom/amap/api/col/3l/fr;->k:J

    const/4 v0, 0x0

    .line 154
    sput-boolean v0, Lcom/amap/api/col/3l/fr;->l:Z

    const/4 v0, 0x1

    .line 155
    sput-boolean v0, Lcom/amap/api/col/3l/fr;->m:Z

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;
    .locals 13

    const-class v0, Lcom/amap/api/col/3l/fr;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_10

    if-nez p1, :cond_0

    goto/16 :goto_6

    .line 288
    :cond_0
    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/3l/fr;->l:Z

    const/4 v3, 0x1

    if-nez v2, :cond_1

    .line 289
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->e(Landroid/content/Context;)V

    .line 290
    sput-boolean v3, Lcom/amap/api/col/3l/fr;->l:Z

    .line 297
    :cond_1
    sget-object v2, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    sget-object v4, Lcom/amap/api/col/3l/fr$d;->c:Lcom/amap/api/col/3l/fr$d;

    const/4 v5, 0x0

    if-eq v2, v4, :cond_4

    .line 299
    sget-object v2, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    sget-object v4, Lcom/amap/api/col/3l/fr$d;->a:Lcom/amap/api/col/3l/fr$d;

    if-ne v2, v4, :cond_2

    .line 300
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->b:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    goto :goto_0

    .line 301
    :cond_2
    sget-object v2, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    sget-object v4, Lcom/amap/api/col/3l/fr$d;->b:Lcom/amap/api/col/3l/fr$d;

    if-ne v2, v4, :cond_3

    .line 302
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->c:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    :cond_3
    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_4
    const/4 v2, 0x1

    :goto_1
    if-ne v2, v3, :cond_7

    .line 306
    sget-object v4, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    sget-object v6, Lcom/amap/api/col/3l/fr$b;->c:Lcom/amap/api/col/3l/fr$b;

    if-eq v4, v6, :cond_7

    .line 308
    sget-object v2, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    sget-object v4, Lcom/amap/api/col/3l/fr$b;->a:Lcom/amap/api/col/3l/fr$b;

    if-ne v2, v4, :cond_5

    .line 309
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->d:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    goto :goto_2

    .line 310
    :cond_5
    sget-object v2, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    sget-object v4, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    if-ne v2, v4, :cond_6

    .line 311
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->e:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    :cond_6
    :goto_2
    const/4 v2, 0x0

    :cond_7
    if-ne v2, v3, :cond_a

    .line 315
    sget-object v4, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    sget-object v6, Lcom/amap/api/col/3l/fr$a;->c:Lcom/amap/api/col/3l/fr$a;

    if-eq v4, v6, :cond_a

    .line 317
    sget-object v2, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    sget-object v4, Lcom/amap/api/col/3l/fr$a;->a:Lcom/amap/api/col/3l/fr$a;

    if-ne v2, v4, :cond_8

    .line 318
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->f:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    goto :goto_3

    .line 319
    :cond_8
    sget-object v2, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    sget-object v4, Lcom/amap/api/col/3l/fr$a;->b:Lcom/amap/api/col/3l/fr$a;

    if-ne v2, v4, :cond_9

    .line 320
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object v2, Lcom/amap/api/col/3l/fr$c;->g:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    :cond_9
    :goto_3
    const/4 v2, 0x0

    .line 324
    :cond_a
    sget-wide v6, Lcom/amap/api/col/3l/fr;->k:J

    sget-wide v8, Lcom/amap/api/col/3l/fr;->j:J

    cmp-long v4, v6, v8

    if-eqz v4, :cond_b

    .line 325
    sget-wide v9, Lcom/amap/api/col/3l/fr;->j:J

    .line 326
    sget-wide v6, Lcom/amap/api/col/3l/fr;->j:J

    sput-wide v6, Lcom/amap/api/col/3l/fr;->k:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1426
    :try_start_1
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "privacyInfo"

    .line 1427
    sget-object v6, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    invoke-virtual {v6}, Lcom/amap/api/col/3l/fr$b;->a()I

    move-result v6

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "privacyShow"

    .line 1428
    sget-object v6, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    invoke-virtual {v6}, Lcom/amap/api/col/3l/fr$d;->a()I

    move-result v6

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "showTime"

    .line 1429
    sget-wide v6, Lcom/amap/api/col/3l/fr;->e:J

    invoke-virtual {v11, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "show2SDK"

    .line 1430
    sget-object v6, Lcom/amap/api/col/3l/fr;->c:Ljava/lang/String;

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "show2SDKVer"

    .line 1431
    sget-object v6, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "privacyAgree"

    .line 1432
    sget-object v6, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    invoke-virtual {v6}, Lcom/amap/api/col/3l/fr$a;->a()I

    move-result v6

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "agreeTime"

    .line 1433
    sget-wide v6, Lcom/amap/api/col/3l/fr;->g:J

    invoke-virtual {v11, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "agree2SDK"

    .line 1434
    sget-object v6, Lcom/amap/api/col/3l/fr;->h:Ljava/lang/String;

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "agree2SDKVer"

    .line 1435
    sget-object v6, Lcom/amap/api/col/3l/fr;->i:Ljava/lang/String;

    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1446
    :try_start_2
    sget-boolean v7, Lcom/amap/api/col/3l/fr;->m:Z

    .line 1447
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v4

    new-instance v12, Lcom/amap/api/col/3l/fr$2;

    move-object v6, v12

    move-object v8, p0

    invoke-direct/range {v6 .. v11}, Lcom/amap/api/col/3l/fr$2;-><init>(ZLandroid/content/Context;JLorg/json/JSONObject;)V

    invoke-virtual {v4, v12}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V

    goto :goto_4

    .line 330
    :cond_b
    sget-boolean v4, Lcom/amap/api/col/3l/fr;->m:Z

    if-eqz v4, :cond_c

    .line 332
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v4

    new-instance v6, Lcom/amap/api/col/3l/fr$1;

    invoke-direct {v6, p0}, Lcom/amap/api/col/3l/fr$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V

    .line 344
    :catchall_0
    :cond_c
    :goto_4
    sput-boolean v5, Lcom/amap/api/col/3l/fr;->m:Z

    .line 346
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x2

    if-eqz p0, :cond_d

    .line 347
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-gtz p0, :cond_e

    .line 348
    :cond_d
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object p0, Lcom/amap/api/col/3l/fr$c;->h:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    .line 349
    invoke-virtual {p1}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p0

    const-string v6, "\u83b7\u53d6apikey\u5931\u8d25\uff1a\nerrorCode : %d\n\u539f\u56e0\uff1a%s"

    new-array v7, v4, [Ljava/lang/Object;

    iget-object v8, v1, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    invoke-virtual {v8}, Lcom/amap/api/col/3l/fr$c;->a()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    iget-object v8, v1, Lcom/amap/api/col/3l/fs;->b:Ljava/lang/String;

    aput-object v8, v7, v3

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    if-eqz v2, :cond_f

    .line 353
    new-instance v1, Lcom/amap/api/col/3l/fs;

    sget-object p0, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V

    goto :goto_5

    .line 355
    :cond_f
    invoke-virtual {p1}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p0

    const-string p1, "\u9690\u79c1\u5408\u89c4\u6821\u9a8c\u5931\u8d25\uff1a\nerrorCode : %d\n\u539f\u56e0\uff1a%s"

    new-array v2, v4, [Ljava/lang/Object;

    iget-object v4, v1, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    invoke-virtual {v4}, Lcom/amap/api/col/3l/fr$c;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v5

    iget-object v4, v1, Lcom/amap/api/col/3l/fs;->b:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 358
    :goto_5
    monitor-exit v0

    return-object v1

    .line 284
    :cond_10
    :goto_6
    :try_start_3
    new-instance p0, Lcom/amap/api/col/3l/fs;

    sget-object v1, Lcom/amap/api/col/3l/fr$c;->i:Lcom/amap/api/col/3l/fr$c;

    invoke-direct {p0, v1, p1}, Lcom/amap/api/col/3l/fs;-><init>(Lcom/amap/api/col/3l/fr$c;Lcom/amap/api/col/3l/fu;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 285
    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic a(J)Ljava/lang/String;
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/amap/api/col/3l/fr;->b(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3l/fr$a;Lcom/amap/api/col/3l/fu;)V
    .locals 2

    const-class v0, Lcom/amap/api/col/3l/fr;

    monitor-enter v0

    if-eqz p0, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/fr;->l:Z

    if-nez v1, :cond_1

    .line 260
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->e(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 261
    sput-boolean v1, Lcom/amap/api/col/3l/fr;->l:Z

    .line 264
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 266
    sget-object v1, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    if-eq p1, v1, :cond_2

    .line 267
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 268
    sput-object p1, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    .line 269
    invoke-virtual {p2}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3l/fr;->h:Ljava/lang/String;

    .line 270
    invoke-virtual {p2}, Lcom/amap/api/col/3l/fu;->b()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3l/fr;->i:Ljava/lang/String;

    .line 271
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 272
    sput-wide p1, Lcom/amap/api/col/3l/fr;->g:J

    sput-wide p1, Lcom/amap/api/col/3l/fr;->j:J

    .line 275
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->d(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 256
    :cond_3
    :goto_0
    monitor-exit v0

    return-void
.end method

.method private static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3l/fr$d;Lcom/amap/api/col/3l/fr$b;Lcom/amap/api/col/3l/fu;)V
    .locals 3

    const-class v0, Lcom/amap/api/col/3l/fr;

    monitor-enter v0

    if-eqz p0, :cond_5

    if-nez p3, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/fr;->l:Z

    if-nez v1, :cond_1

    .line 208
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->e(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 209
    sput-boolean v1, Lcom/amap/api/col/3l/fr;->l:Z

    .line 212
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 214
    sget-object v2, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    if-eq p1, v2, :cond_2

    .line 215
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 216
    sput-object p1, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    .line 219
    :cond_2
    sget-object p1, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    if-eq p2, p1, :cond_3

    .line 220
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 221
    sput-object p2, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    .line 224
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 225
    invoke-virtual {p3}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3l/fr;->c:Ljava/lang/String;

    .line 226
    invoke-virtual {p3}, Lcom/amap/api/col/3l/fu;->b()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 228
    sput-wide p1, Lcom/amap/api/col/3l/fr;->e:J

    sput-wide p1, Lcom/amap/api/col/3l/fr;->j:J

    .line 231
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->d(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 204
    :cond_5
    :goto_0
    monitor-exit v0

    return-void
.end method

.method static synthetic a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "/"

    if-eqz p1, :cond_3

    .line 1569
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1574
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1575
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1576
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1577
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 1581
    :cond_1
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 1582
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1583
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1584
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_2

    .line 1585
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1588
    :cond_2
    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 1591
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic a(Landroid/content/Context;Lorg/json/JSONObject;J)V
    .locals 1

    const/4 v0, 0x0

    .line 2520
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2521
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;[B)[B

    move-result-object p1

    .line 2522
    invoke-static {p2, p3}, Lcom/amap/api/col/3l/fr;->b(J)Ljava/lang/String;

    move-result-object p2

    .line 2523
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 2524
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2525
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2526
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 2527
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 2529
    :cond_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2530
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2536
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 2538
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :catchall_1
    move-exception p1

    move-object v0, p0

    move-object p0, p1

    goto :goto_0

    :catchall_2
    move-exception p0

    .line 2532
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v0, :cond_1

    .line 2536
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-void

    :catchall_3
    move-exception p0

    .line 2538
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void

    :catchall_4
    move-exception p0

    if-eqz v0, :cond_2

    .line 2536
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_1

    :catchall_5
    move-exception p1

    .line 2538
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2542
    :cond_2
    :goto_1
    throw p0
.end method

.method public static a(Landroid/content/Context;ZLcom/amap/api/col/3l/fu;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 245
    sget-object p1, Lcom/amap/api/col/3l/fr$a;->c:Lcom/amap/api/col/3l/fr$a;

    goto :goto_0

    .line 247
    :cond_0
    sget-object p1, Lcom/amap/api/col/3l/fr$a;->b:Lcom/amap/api/col/3l/fr$a;

    .line 250
    :goto_0
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fr$a;Lcom/amap/api/col/3l/fu;)V

    return-void
.end method

.method public static a(Landroid/content/Context;ZZLcom/amap/api/col/3l/fu;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 188
    sget-object p2, Lcom/amap/api/col/3l/fr$d;->c:Lcom/amap/api/col/3l/fr$d;

    goto :goto_0

    .line 190
    :cond_0
    sget-object p2, Lcom/amap/api/col/3l/fr$d;->b:Lcom/amap/api/col/3l/fr$d;

    :goto_0
    if-eqz p1, :cond_1

    .line 194
    sget-object p1, Lcom/amap/api/col/3l/fr$b;->c:Lcom/amap/api/col/3l/fr$b;

    goto :goto_1

    .line 196
    :cond_1
    sget-object p1, Lcom/amap/api/col/3l/fr$b;->b:Lcom/amap/api/col/3l/fr$b;

    .line 199
    :goto_1
    invoke-static {p0, p2, p1, p3}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fr$d;Lcom/amap/api/col/3l/fr$b;Lcom/amap/api/col/3l/fu;)V

    return-void
.end method

.method static synthetic a(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcom/amap/api/col/3l/fr;->b(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method

.method private static b(J)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 503
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v0, p1

    const/4 p0, 0x1

    const-string p1, "privacy.data"

    aput-object p1, v0, p0

    const-string p0, "%d-%s"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 596
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_3

    .line 597
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 600
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 601
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 605
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    .line 606
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 607
    aget-object v2, p0, v1

    .line 608
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 609
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method static synthetic b(Landroid/content/Context;)V
    .locals 7

    .line 1618
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/fr;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1619
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1622
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-privacy.data"

    .line 1623
    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1624
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_1
    const-string v3, "-"

    .line 1628
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    .line 1629
    array-length v3, v2

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    .line 1630
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 1634
    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_3

    .line 1636
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 1640
    :cond_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1641
    invoke-virtual {v2}, Ljava/io/FileInputStream;->available()I

    move-result v3

    .line 1642
    new-array v3, v3, [B

    .line 1643
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    .line 1645
    invoke-static {p0, v3}, Lcom/amap/api/col/3l/hl;->b(Landroid/content/Context;[B)[B

    move-result-object v2

    .line 1646
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    .line 1647
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1649
    invoke-static {p0, v2}, Lcom/amap/api/col/3l/fr;->b(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1651
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 1655
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :cond_4
    return-void

    :catchall_1
    move-exception p0

    .line 1660
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic b(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 2547
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2552
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 2553
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2554
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2555
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    .line 2559
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 2562
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method private static b(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .locals 3

    const-string v0, "status"

    const/4 v1, 0x0

    .line 475
    :try_start_0
    new-instance v2, Lcom/amap/api/col/3l/hf;

    invoke-direct {v2}, Lcom/amap/api/col/3l/hf;-><init>()V

    .line 476
    iput-object p0, v2, Lcom/amap/api/col/3l/hf;->b:Landroid/content/Context;

    .line 477
    iput-object p1, v2, Lcom/amap/api/col/3l/hf;->a:Lorg/json/JSONObject;

    .line 478
    new-instance p0, Lcom/amap/api/col/3l/hw;

    invoke-direct {p0}, Lcom/amap/api/col/3l/hw;-><init>()V

    .line 479
    invoke-static {v2}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p0, :cond_0

    .line 483
    iget-object p0, p0, Lcom/amap/api/col/3l/ie;->a:[B

    .line 484
    invoke-static {p0}, Lcom/amap/api/col/3l/fv;->a([B)Ljava/lang/String;

    move-result-object p0

    .line 485
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 486
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 487
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 495
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return v1
.end method

.method static synthetic c(Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->d(Landroid/content/Context;)V

    return-void
.end method

.method private static declared-synchronized d(Landroid/content/Context;)V
    .locals 6

    const-class v0, Lcom/amap/api/col/3l/fr;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 364
    monitor-exit v0

    return-void

    .line 367
    :cond_0
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/fr;->l:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 368
    invoke-static {p0}, Lcom/amap/api/col/3l/fr;->e(Landroid/content/Context;)V

    .line 369
    sput-boolean v2, Lcom/amap/api/col/3l/fr;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_1
    :try_start_1
    const-string v1, "%d&%d&%d&%s&%s&%d&%d&%s&%s&%d&%d"

    const/16 v3, 0xb

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 373
    sget-object v5, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    invoke-virtual {v5}, Lcom/amap/api/col/3l/fr$b;->a()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    sget-object v4, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    invoke-virtual {v4}, Lcom/amap/api/col/3l/fr$d;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    const/4 v2, 0x2

    sget-wide v4, Lcom/amap/api/col/3l/fr;->e:J

    .line 374
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    const/4 v2, 0x3

    sget-object v4, Lcom/amap/api/col/3l/fr;->c:Ljava/lang/String;

    aput-object v4, v3, v2

    const/4 v2, 0x4

    sget-object v4, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    aput-object v4, v3, v2

    const/4 v2, 0x5

    sget-object v4, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    invoke-virtual {v4}, Lcom/amap/api/col/3l/fr$a;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    const/4 v2, 0x6

    sget-wide v4, Lcom/amap/api/col/3l/fr;->g:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    const/4 v2, 0x7

    sget-object v4, Lcom/amap/api/col/3l/fr;->h:Ljava/lang/String;

    aput-object v4, v3, v2

    const/16 v2, 0x8

    sget-object v4, Lcom/amap/api/col/3l/fr;->i:Ljava/lang/String;

    aput-object v4, v3, v2

    const/16 v2, 0x9

    sget-wide v4, Lcom/amap/api/col/3l/fr;->j:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    const/16 v2, 0xa

    sget-wide v4, Lcom/amap/api/col/3l/fr;->k:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    .line 373
    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AMap.privacy.data"

    const-string v3, "AMap.privacy.data"

    .line 375
    invoke-static {p0, v2, v3, v1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 378
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 377
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 379
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static e(Landroid/content/Context;)V
    .locals 2

    const-string v0, "AMap.privacy.data"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 388
    :try_start_0
    invoke-static {p0, v0, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 391
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    if-nez v1, :cond_1

    return-void

    :cond_1
    const-string p0, "&"

    .line 398
    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 399
    array-length v0, p0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 404
    :try_start_1
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/amap/api/col/3l/fr$b;->a(I)Lcom/amap/api/col/3l/fr$b;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->a:Lcom/amap/api/col/3l/fr$b;

    const/4 v0, 0x1

    .line 405
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/amap/api/col/3l/fr$d;->a(I)Lcom/amap/api/col/3l/fr$d;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->b:Lcom/amap/api/col/3l/fr$d;

    const/4 v0, 0x2

    .line 406
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fr;->e:J

    const/4 v0, 0x3

    .line 407
    aget-object v0, p0, v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    const/4 v0, 0x4

    .line 408
    aget-object v0, p0, v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->d:Ljava/lang/String;

    const/4 v0, 0x5

    .line 409
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/amap/api/col/3l/fr$a;->a(I)Lcom/amap/api/col/3l/fr$a;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->f:Lcom/amap/api/col/3l/fr$a;

    const/4 v0, 0x6

    .line 410
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fr;->g:J

    const/4 v0, 0x7

    .line 411
    aget-object v0, p0, v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->h:Ljava/lang/String;

    const/16 v0, 0x8

    .line 412
    aget-object v0, p0, v0

    sput-object v0, Lcom/amap/api/col/3l/fr;->i:Ljava/lang/String;

    const/16 v0, 0x9

    .line 413
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fr;->j:J

    const/16 v0, 0xa

    .line 414
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fr;->k:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p0

    .line 417
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static f(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 507
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/AMap/Privacy/Upload"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static g(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 512
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/AMap/Privacy/Reload"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
