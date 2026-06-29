.class public final Lcom/autonavi/aps/amapapi/storage/a;
.super Ljava/lang/Object;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/aps/amapapi/storage/a$a;
    }
.end annotation


# instance fields
.field a:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/storage/a$a;",
            ">;>;"
        }
    .end annotation
.end field

.field b:Z

.field c:J

.field d:Ljava/lang/String;

.field e:Lcom/autonavi/aps/amapapi/restruct/d;

.field f:Z

.field g:Z

.field h:Ljava/lang/String;

.field private i:J

.field private j:Z

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:J


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    const-wide/16 v0, 0x0

    .line 40
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->i:J

    const/4 v2, 0x0

    .line 41
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    const-string v2, "2.0.201501131131"

    const-string v3, "."

    const-string v4, ""

    .line 708
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->k:Ljava/lang/String;

    const/4 v2, 0x0

    .line 709
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    const/4 v3, 0x1

    .line 1128
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/storage/a;->b:Z

    .line 1132
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    .line 1136
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    .line 1140
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->e:Lcom/autonavi/aps/amapapi/restruct/d;

    .line 1144
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    .line 1148
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->n:J

    .line 1149
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/storage/a;->f:Z

    .line 1150
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/storage/a;->g:Z

    .line 1151
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->h:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/StringBuilder;Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "cgiwifi"

    .line 295
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "wifi"

    .line 296
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "cgi"

    .line 298
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 302
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p2, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p2, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 303
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p2, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/autonavi/aps/amapapi/storage/a$a;

    goto :goto_1

    :cond_1
    move-object p2, v0

    goto :goto_1

    .line 297
    :cond_2
    :goto_0
    invoke-direct {p0, p2, p1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)Lcom/autonavi/aps/amapapi/storage/a$a;

    move-result-object p2

    :goto_1
    if-eqz p2, :cond_6

    .line 313
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/storage/a$a;->a()Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 314
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/storage/a$a;->a()Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    const-string v2, "mem"

    .line 315
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    .line 316
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/storage/a$a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    if-nez p3, :cond_4

    .line 317
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result p3

    if-eqz p3, :cond_3

    goto :goto_2

    .line 325
    :cond_3
    iget-object p3, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    if-eqz p3, :cond_6

    iget-object p3, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p3, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 326
    iget-object p3, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p3, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    .line 327
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    .line 318
    :cond_4
    :goto_2
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result p1

    if-eqz p1, :cond_5

    const-wide/16 p1, 0x0

    .line 319
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    :cond_5
    const/4 p1, 0x4

    .line 321
    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    const-string p2, "Cache"

    const-string p3, "get1"

    .line 332
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_3
    return-object v0
.end method

.method private a(Ljava/lang/StringBuilder;Ljava/lang/String;)Lcom/autonavi/aps/amapapi/storage/a$a;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 409
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_e

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_a

    .line 411
    :cond_0
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v3

    .line 415
    :cond_1
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    .line 416
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    .line 417
    new-instance v5, Ljava/util/Hashtable;

    invoke-direct {v5}, Ljava/util/Hashtable;-><init>()V

    .line 422
    iget-object v6, v0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v6, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 423
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_0
    if-ltz v6, :cond_d

    .line 425
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/autonavi/aps/amapapi/storage/a$a;

    .line 426
    invoke-virtual {v8}, Lcom/autonavi/aps/amapapi/storage/a$a;->b()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_b

    .line 430
    invoke-virtual {v8}, Lcom/autonavi/aps/amapapi/storage/a$a;->b()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v10, p1

    invoke-static {v9, v10}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;)Z

    move-result v9

    const/4 v11, 0x0

    if-eqz v9, :cond_3

    .line 432
    invoke-virtual {v8}, Lcom/autonavi/aps/amapapi/storage/a$a;->b()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    :goto_1
    move-object/from16 v16, v8

    goto/16 :goto_8

    :cond_2
    const/4 v9, 0x1

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    .line 445
    :goto_2
    invoke-virtual {v8}, Lcom/autonavi/aps/amapapi/storage/a$a;->b()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v2}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/util/Hashtable;)V

    .line 446
    invoke-virtual/range {p1 .. p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v4}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/util/Hashtable;)V

    .line 447
    invoke-virtual {v5}, Ljava/util/Hashtable;->clear()V

    .line 448
    invoke-virtual {v2}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const-string v14, ""

    if-eqz v13, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 449
    invoke-virtual {v5, v13, v14}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 451
    :cond_4
    invoke-virtual {v4}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 452
    invoke-virtual {v5, v13, v14}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 454
    :cond_5
    invoke-virtual {v5}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v12

    .line 455
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v13

    new-array v13, v13, [D

    .line 456
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v14

    new-array v14, v14, [D

    .line 458
    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v16, 0x0

    :goto_5
    if-eqz v15, :cond_8

    .line 459
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    .line 460
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v3, v17

    check-cast v3, Ljava/lang/String;

    .line 461
    invoke-virtual {v2, v3}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v17

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    const-wide/16 v20, 0x0

    if-eqz v17, :cond_6

    move-wide/from16 v22, v18

    goto :goto_6

    :cond_6
    move-wide/from16 v22, v20

    :goto_6
    aput-wide v22, v13, v16

    .line 462
    invoke-virtual {v4, v3}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_7

    :cond_7
    move-wide/from16 v18, v20

    :goto_7
    aput-wide v18, v14, v16

    add-int/lit8 v16, v16, 0x1

    const/4 v3, 0x0

    goto :goto_5

    .line 465
    :cond_8
    invoke-interface {v12}, Ljava/util/Set;->clear()V

    .line 466
    invoke-static {v13, v14}, Lcom/autonavi/aps/amapapi/storage/a;->a([D[D)[D

    move-result-object v3

    .line 476
    aget-wide v12, v3, v11

    const-wide v14, 0x3fe99999a0000000L    # 0.800000011920929

    cmpl-double v16, v12, v14

    if-ltz v16, :cond_9

    goto/16 :goto_1

    .line 479
    :cond_9
    aget-wide v12, v3, v7

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->g()D

    move-result-wide v14

    move-object/from16 v16, v8

    const-wide v7, 0x3fe3c6a7ef9db22dL    # 0.618

    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    cmpl-double v17, v12, v14

    if-ltz v17, :cond_a

    goto :goto_8

    :cond_a
    if-eqz v9, :cond_c

    .line 482
    aget-wide v11, v3, v11

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->g()D

    move-result-wide v13

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    cmpl-double v3, v11, v7

    if-ltz v3, :cond_c

    :goto_8
    move-object/from16 v3, v16

    goto :goto_9

    :cond_b
    move-object/from16 v10, p1

    :cond_c
    add-int/lit8 v6, v6, -0x1

    const/4 v3, 0x0

    const/4 v7, 0x1

    goto/16 :goto_0

    :cond_d
    const/4 v3, 0x0

    .line 494
    :goto_9
    invoke-virtual {v2}, Ljava/util/Hashtable;->clear()V

    .line 496
    invoke-virtual {v4}, Ljava/util/Hashtable;->clear()V

    .line 498
    invoke-virtual {v5}, Ljava/util/Hashtable;->clear()V

    return-object v3

    :cond_e
    :goto_a
    move-object v1, v3

    return-object v1
.end method

.method private a(Ljava/lang/String;Ljava/lang/StringBuilder;Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    const-string v0, ",access"

    const-string v1, "&"

    const-string v2, "cgi"

    const-string v3, "#"

    const/4 v4, 0x0

    if-nez p3, :cond_0

    return-object v4

    .line 725
    :cond_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 727
    :try_start_0
    invoke-static {p3}, Lcom/autonavi/aps/amapapi/utils/i;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 728
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    const/4 v6, 0x0

    if-eqz p3, :cond_1

    .line 729
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, v6, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 731
    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 733
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 739
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    add-int/lit8 p2, p2, -0xc

    invoke-virtual {p1, v6, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 741
    :cond_2
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v7, -0x1

    if-eq v1, v7, :cond_4

    .line 746
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, 0x9

    .line 747
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, p3

    invoke-virtual {p1, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 748
    invoke-virtual {v5, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 749
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 751
    aget-object p2, p1, v6

    invoke-virtual {p2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 752
    aget-object p2, p1, v6

    aget-object p1, p1, v6

    invoke-virtual {p1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 754
    :cond_3
    aget-object p1, p1, v6

    :goto_0
    const-string p2, "mmac"

    .line 756
    invoke-virtual {v5, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 759
    :cond_4
    :goto_1
    :try_start_1
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/security/a;->a([BLjava/lang/String;)[B

    move-result-object p1
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 763
    :try_start_2
    invoke-static {p1}, Lcom/amap/api/col/3l/fn;->b([B)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catch_0
    :catchall_0
    return-object v4
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "hist"

    const-string v8, "UTF-8"

    .line 864
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->e()Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v3, 0x0

    :try_start_0
    const-string v4, "hmdb"

    const/4 v9, 0x0

    .line 879
    invoke-virtual {v0, v4, v9, v3}, Landroid/content/Context;->openOrCreateDatabase(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 882
    :try_start_1
    invoke-static {v6, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-nez v4, :cond_3

    if-eqz v6, :cond_2

    .line 886
    :try_start_2
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 887
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v10, v3

    :goto_0
    move-object v3, v6

    goto/16 :goto_c

    :cond_2
    :goto_1
    return-void

    .line 905
    :cond_3
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const-string v4, "\'"

    const-string v10, " and feature = \'"

    const-string v11, "time >"

    if-nez p3, :cond_4

    .line 907
    :try_start_4
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v12

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->d()J

    move-result-wide v14

    sub-long/2addr v12, v14

    .line 908
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_5

    .line 910
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 913
    :cond_4
    :try_start_5
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v12

    const-wide/32 v14, 0xa4cb800

    sub-long/2addr v12, v14

    .line 914
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v1, :cond_5

    .line 916
    :try_start_6
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 921
    :cond_5
    :goto_2
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v7, Lcom/autonavi/aps/amapapi/storage/a;->k:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v1, "feature"

    const-string v2, " nb"

    const-string v4, "loc"

    filled-new-array {v1, v2, v4}, [Ljava/lang/String;

    move-result-object v12

    .line 922
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v17, "time ASC"

    const/16 v18, 0x0

    move-object v10, v6

    .line 921
    invoke-virtual/range {v10 .. v18}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 926
    :try_start_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 929
    iget-object v1, v7, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-nez v1, :cond_6

    .line 930
    :try_start_9
    invoke-static/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/utils/i;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    goto/16 :goto_0

    :cond_6
    :goto_3
    if-eqz v10, :cond_12

    .line 932
    :try_start_a
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 934
    :goto_4
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    const-string v2, "new"

    const-string v3, ",access"

    const-string v12, "type"

    const/4 v13, 0x1

    const-string v14, "mmac"

    const-string v15, "#"

    if-eqz v1, :cond_9

    .line 935
    :try_start_b
    new-instance v1, Lorg/json/JSONObject;

    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 936
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v11, v9, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 937
    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 938
    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 939
    :cond_7
    invoke-static {v1, v14}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 940
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 941
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 943
    :cond_8
    :goto_5
    new-instance v3, Lorg/json/JSONObject;

    const/4 v4, 0x2

    invoke-interface {v10, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 944
    invoke-static {v3, v12}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 945
    invoke-virtual {v3, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto/16 :goto_7

    .line 952
    :cond_9
    :try_start_c
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/fn;->b(Ljava/lang/String;)[B

    move-result-object v1

    .line 953
    new-instance v4, Lorg/json/JSONObject;

    new-instance v13, Ljava/lang/String;

    iget-object v9, v7, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 954
    invoke-static {v1, v9}, Lcom/autonavi/aps/amapapi/security/a;->b([BLjava/lang/String;)[B

    move-result-object v1

    invoke-direct {v13, v1, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v4, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 956
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v9, 0x0

    invoke-virtual {v11, v9, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    .line 957
    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    if-nez v9, :cond_a

    .line 959
    :try_start_d
    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/fn;->b(Ljava/lang/String;)[B

    move-result-object v1

    .line 960
    new-instance v3, Ljava/lang/String;

    iget-object v9, v7, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 961
    invoke-static {v1, v9}, Lcom/autonavi/aps/amapapi/security/a;->b([BLjava/lang/String;)[B

    move-result-object v1

    invoke-direct {v3, v1, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 960
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_6

    .line 963
    :cond_a
    :try_start_e
    invoke-static {v4, v14}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    if-eqz v1, :cond_b

    .line 964
    :try_start_f
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 965
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :cond_b
    :goto_6
    const/4 v1, 0x2

    .line 968
    :try_start_10
    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/fn;->b(Ljava/lang/String;)[B

    move-result-object v1

    .line 969
    new-instance v3, Lorg/json/JSONObject;

    new-instance v9, Ljava/lang/String;

    iget-object v13, v7, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 970
    invoke-static {v1, v13}, Lcom/autonavi/aps/amapapi/security/a;->b([BLjava/lang/String;)[B

    move-result-object v1

    invoke-direct {v9, v1, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 972
    invoke-static {v3, v12}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    if-eqz v1, :cond_c

    .line 973
    :try_start_11
    invoke-virtual {v3, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    :cond_c
    move-object v1, v4

    .line 976
    :cond_d
    :goto_7
    :try_start_12
    new-instance v4, Lcom/autonavi/aps/amapapi/model/a;

    const-string v2, ""

    invoke-direct {v4, v2}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 977
    invoke-virtual {v4, v3}, Lcom/autonavi/aps/amapapi/model/a;->b(Lorg/json/JSONObject;)V

    .line 979
    invoke-static {v1, v14}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    const-string v3, "network#"

    const-string v9, "cgi"

    if-eqz v2, :cond_f

    .line 980
    :try_start_13
    invoke-static {v1, v9}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 981
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 982
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 983
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 984
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "cgiwifi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 986
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    goto :goto_8

    .line 988
    :cond_f
    :try_start_14
    invoke-static {v1, v9}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 989
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 990
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 991
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 992
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    :goto_8
    move-object v2, v1

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-object v3, v11

    move-object v12, v5

    move-object/from16 v5, p1

    move-object v13, v6

    move v6, v9

    .line 1007
    :try_start_15
    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    goto :goto_9

    :cond_10
    move-object v12, v5

    move-object v13, v6

    .line 1013
    :goto_9
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_11

    .line 1014
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v11, v1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1018
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    invoke-virtual {v12, v1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    goto :goto_a

    :cond_11
    move-object v5, v12

    move-object v6, v13

    const/4 v9, 0x0

    goto/16 :goto_4

    :catchall_2
    move-exception v0

    goto :goto_b

    :cond_12
    move-object v13, v6

    :goto_a
    if-eqz v10, :cond_13

    .line 1025
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    :cond_13
    if-eqz v13, :cond_14

    .line 1028
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1029
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_14
    return-void

    :catchall_3
    move-exception v0

    move-object v13, v6

    goto :goto_b

    :catchall_4
    move-exception v0

    move-object v13, v6

    move-object v10, v3

    :goto_b
    move-object v3, v13

    goto :goto_c

    :catchall_5
    move-exception v0

    move-object v10, v3

    :goto_c
    :try_start_16
    const-string v1, "DB"

    const-string v2, "fetchHist p2"

    .line 1022
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    if-eqz v10, :cond_15

    .line 1025
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    :cond_15
    if-eqz v3, :cond_16

    .line 1028
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1029
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_16
    return-void

    :catchall_6
    move-exception v0

    if-eqz v10, :cond_17

    .line 1025
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    :cond_17
    if-eqz v3, :cond_18

    .line 1028
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1029
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 1032
    :cond_18
    throw v0
.end method

.method private a(Ljava/lang/String;Lcom/amap/api/location/AMapLocation;Ljava/lang/StringBuilder;Landroid/content/Context;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "UTF-8"

    if-nez p4, :cond_0

    return-void

    .line 790
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 791
    invoke-static {p4}, Lcom/autonavi/aps/amapapi/utils/i;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 793
    :cond_1
    invoke-direct {p0, p1, p3, p4}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 796
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "hmdb"

    .line 798
    invoke-virtual {p4, v4, v3, v2}, Landroid/content/Context;->openOrCreateDatabase(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string p4, "CREATE TABLE IF NOT EXISTS hist"

    .line 800
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 801
    iget-object p4, p0, Lcom/autonavi/aps/amapapi/storage/a;->k:Ljava/lang/String;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " (feature VARCHAR PRIMARY KEY, nb VARCHAR, loc VARCHAR, time VARCHAR);"

    .line 802
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 804
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, p4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 806
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p4

    invoke-virtual {v1, v3, p4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const-string p4, "REPLACE INTO "

    .line 807
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "hist"

    .line 808
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/autonavi/aps/amapapi/storage/a;->k:Ljava/lang/String;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " VALUES (?, ?, ?, ?)"

    .line 809
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p4, 0x4

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p1, p4, v3

    .line 813
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iget-object p3, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 812
    invoke-static {p1, p3}, Lcom/autonavi/aps/amapapi/security/a;->a([BLjava/lang/String;)[B

    move-result-object p1

    const/4 p3, 0x1

    aput-object p1, p4, p3

    const/4 p1, 0x2

    .line 815
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->toStr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/storage/a;->l:Ljava/lang/String;

    .line 814
    invoke-static {v0, v4}, Lcom/autonavi/aps/amapapi/security/a;->a([BLjava/lang/String;)[B

    move-result-object v0

    aput-object v0, p4, p1

    .line 816
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, p4, p2

    :goto_0
    if-ge p3, p2, :cond_2

    .line 819
    aget-object p1, p4, p3

    check-cast p1, [B

    .line 820
    invoke-static {p1}, Lcom/amap/api/col/3l/fn;->b([B)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p4, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 823
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, p4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 825
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 843
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_3

    .line 845
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 846
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    const-string p2, "DB"

    const-string p3, "updateHist"

    .line 838
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 843
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-virtual {v1, v3, p1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_4

    .line 845
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 846
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_4
    return-void

    :catchall_1
    move-exception p1

    .line 843
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    invoke-virtual {v1, v3, p2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_5

    .line 845
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 846
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 849
    :cond_5
    throw p1
.end method

.method private static a(Ljava/lang/String;Ljava/util/Hashtable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 540
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 543
    :cond_0
    invoke-virtual {p1}, Ljava/util/Hashtable;->clear()V

    const-string v0, "#"

    .line 544
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 545
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 546
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, ""

    .line 549
    invoke-virtual {p1, v2, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private a(Lcom/autonavi/aps/amapapi/model/a;Z)Z
    .locals 4

    .line 1187
    invoke-direct {p0, p2}, Lcom/autonavi/aps/amapapi/storage/a;->a(Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_1

    .line 1191
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result p1

    if-nez p1, :cond_1

    if-nez p2, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private static a(Ljava/lang/String;Lcom/autonavi/aps/amapapi/model/a;)Z
    .locals 2

    .line 366
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "#"

    .line 368
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    :cond_1
    const-string p1, "network"

    .line 372
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private static a(Ljava/lang/String;Ljava/lang/StringBuilder;)Z
    .locals 4

    .line 515
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, ",access"

    .line 518
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    goto :goto_1

    .line 521
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 523
    aget-object v2, p0, v1

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 524
    aget-object v2, p0, v1

    aget-object p0, p0, v1

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 526
    :cond_2
    aget-object p0, p0, v1

    .line 528
    :goto_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 531
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_4
    :goto_1
    return v1
.end method

.method private a(Z)Z
    .locals 2

    .line 1199
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->e()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    return v1

    .line 1202
    :cond_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->b:Z

    if-nez v0, :cond_2

    .line 1203
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->f()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private static a([D[D)[D
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v1, v1, [D

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    move-wide v7, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 568
    :goto_0
    array-length v12, v0

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    if-ge v9, v12, :cond_1

    .line 569
    aget-wide v15, v0, v9

    aget-wide v17, v0, v9

    mul-double v15, v15, v17

    add-double/2addr v5, v15

    .line 570
    aget-wide v15, p1, v9

    aget-wide v17, p1, v9

    mul-double v15, v15, v17

    add-double/2addr v7, v15

    .line 571
    aget-wide v15, v0, v9

    aget-wide v17, p1, v9

    mul-double v15, v15, v17

    add-double/2addr v2, v15

    .line 572
    aget-wide v15, p1, v9

    cmpl-double v12, v15, v13

    if-nez v12, :cond_0

    add-int/lit8 v11, v11, 0x1

    .line 574
    aget-wide v15, v0, v9

    cmpl-double v12, v15, v13

    if-nez v12, :cond_0

    add-int/lit8 v10, v10, 0x1

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 579
    :cond_1
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double v5, v5, v7

    div-double/2addr v2, v5

    aput-wide v2, v1, v4

    int-to-double v2, v10

    mul-double v5, v2, v13

    int-to-double v7, v11

    div-double/2addr v5, v7

    const/4 v0, 0x1

    aput-wide v5, v1, v0

    const/4 v0, 0x2

    aput-wide v2, v1, v0

    :goto_1
    if-ge v4, v0, :cond_3

    .line 583
    aget-wide v2, v1, v4

    cmpl-double v5, v2, v13

    if-lez v5, :cond_2

    .line 584
    aput-wide v13, v1, v4

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return-object v1
.end method

.method private b()Z
    .locals 8

    .line 344
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->i:J

    sub-long/2addr v0, v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-nez v7, :cond_0

    goto :goto_0

    .line 347
    :cond_0
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v2}, Ljava/util/Hashtable;->size()I

    move-result v2

    const/16 v3, 0x168

    if-gt v2, v3, :cond_1

    const-wide/32 v2, 0xa4cb800

    cmp-long v5, v0, v2

    if-lez v5, :cond_2

    :cond_1
    const/4 v4, 0x1

    :cond_2
    :goto_0
    return v4
.end method

.method private c()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 390
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->i:J

    .line 391
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 392
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    :cond_0
    const/4 v0, 0x0

    .line 394
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    return-void
.end method

.method private c(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "hist"

    const-string v1, "DB"

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "hmdb"

    const/4 v4, 0x0

    .line 1057
    invoke-virtual {p1, v3, v4, v2}, Landroid/content/Context;->openOrCreateDatabase(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 1059
    invoke-static {v2, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    if-eqz v2, :cond_1

    .line 1063
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1064
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_1
    return-void

    :cond_2
    const-string p1, "time<?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 1076
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v5

    const-wide/32 v7, 0xa4cb800

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1085
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->k:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1086
    invoke-virtual {v2, v0, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string v0, "clearHist"

    .line 1091
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 1093
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "no such table"

    .line 1094
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_3
    :goto_0
    if-eqz v2, :cond_4

    .line 1103
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1104
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_4
    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    const-string v0, "clearHist p2"

    .line 1101
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_5

    .line 1103
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1104
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_5
    return-void

    :catchall_2
    move-exception p1

    if-eqz v2, :cond_6

    .line 1103
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1104
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 1107
    :cond_6
    throw p1
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)Lcom/autonavi/aps/amapapi/model/a;
    .locals 3

    .line 250
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 253
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->e()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 256
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "&"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->f:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/storage/a;->g:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/storage/a;->h:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "gps"

    .line 258
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 259
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->e()Z

    move-result v0

    if-eqz v0, :cond_6

    if-nez p3, :cond_2

    goto :goto_1

    .line 263
    :cond_2
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 264
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->c()V

    return-object v1

    :cond_3
    if-eqz p4, :cond_4

    .line 268
    iget-boolean p4, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    if-nez p4, :cond_4

    .line 271
    :try_start_0
    invoke-direct {p0, p2, p3, p1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p4

    .line 272
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->c()V

    .line 274
    invoke-direct {p0, p1, p4, p5}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 279
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {p1}, Ljava/util/Hashtable;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    return-object v1

    .line 282
    :cond_5
    invoke-direct {p0, p2, p3, p5}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    :cond_6
    :goto_1
    return-object v1
.end method

.method public final a(Lcom/autonavi/aps/amapapi/restruct/e;ZLcom/autonavi/aps/amapapi/model/a;Lcom/autonavi/aps/amapapi/restruct/i;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/Context;Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 15

    move-object v6, p0

    move-object/from16 v0, p3

    move-object/from16 v1, p6

    move/from16 v2, p8

    .line 1232
    invoke-direct {p0, v0, v2}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/model/a;Z)Z

    move-result v2

    const/4 v7, 0x0

    if-nez v2, :cond_0

    return-object v7

    .line 1236
    :cond_0
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1239
    iget-object v3, v6, Lcom/autonavi/aps/amapapi/storage/a;->e:Lcom/autonavi/aps/amapapi/restruct/d;

    if-eqz v3, :cond_2

    :cond_1
    iget-object v3, v6, Lcom/autonavi/aps/amapapi/storage/a;->e:Lcom/autonavi/aps/amapapi/restruct/d;

    if-eqz v3, :cond_3

    iget-object v3, v6, Lcom/autonavi/aps/amapapi/storage/a;->e:Lcom/autonavi/aps/amapapi/restruct/d;

    .line 1240
    invoke-virtual {v3, v2}, Lcom/autonavi/aps/amapapi/restruct/d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-eqz v0, :cond_5

    .line 1242
    invoke-virtual/range {p4 .. p4}, Lcom/autonavi/aps/amapapi/restruct/i;->e()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 1243
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v4

    const v5, 0x43958000    # 299.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4

    const/4 v4, 0x5

    if-le v3, v4, :cond_4

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    move v10, v3

    goto :goto_3

    :cond_5
    const/4 v10, 0x0

    :goto_3
    const-wide/16 v3, 0xbb8

    const-wide/16 v11, 0x0

    if-eqz v0, :cond_8

    .line 1247
    iget-object v5, v6, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    if-eqz v5, :cond_8

    if-nez v10, :cond_8

    if-nez v2, :cond_8

    .line 1250
    iget-object v2, v6, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    .line 1251
    invoke-virtual/range {p5 .. p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1250
    invoke-static {v2, v5}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 1257
    iget-wide v13, v6, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    cmp-long v5, v13, v11

    if-eqz v5, :cond_6

    .line 1258
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v13

    iget-wide v8, v6, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    sub-long/2addr v13, v8

    cmp-long v5, v13, v3

    if-gez v5, :cond_6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-nez v2, :cond_7

    if-eqz v5, :cond_9

    .line 1260
    :cond_7
    invoke-static/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v5

    if-eqz v5, :cond_9

    const-string v1, "mem"

    .line 1265
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    const/4 v1, 0x2

    .line 1266
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    return-object v0

    :cond_8
    const/4 v2, 0x0

    :cond_9
    if-nez v2, :cond_a

    .line 1277
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v8

    iput-wide v8, v6, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    goto :goto_5

    .line 1279
    :cond_a
    iput-wide v11, v6, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    .line 1285
    :goto_5
    iget-object v0, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    if-eqz v0, :cond_c

    iget-object v0, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 1286
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v8

    iget-wide v13, v6, Lcom/autonavi/aps/amapapi/storage/a;->n:J

    sub-long/2addr v8, v13

    cmp-long v0, v8, v3

    if-gez v0, :cond_b

    .line 1287
    iget-object v0, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    move-object v2, v0

    goto :goto_7

    .line 1289
    :cond_b
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v2

    iput-wide v2, v6, Lcom/autonavi/aps/amapapi/storage/a;->n:J

    .line 1290
    iput-object v1, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    goto :goto_6

    .line 1292
    :cond_c
    iget-object v0, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    if-nez v0, :cond_d

    .line 1293
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v2

    iput-wide v2, v6, Lcom/autonavi/aps/amapapi/storage/a;->n:J

    .line 1294
    iput-object v1, v6, Lcom/autonavi/aps/amapapi/storage/a;->m:Ljava/lang/String;

    goto :goto_6

    .line 1296
    :cond_d
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v2

    iput-wide v2, v6, Lcom/autonavi/aps/amapapi/storage/a;->n:J

    :goto_6
    move-object v2, v1

    :goto_7
    if-nez v10, :cond_e

    if-nez p2, :cond_e

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object/from16 v1, p7

    move-object/from16 v3, p5

    .line 1302
    invoke-virtual/range {v0 .. v5}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    goto :goto_8

    :cond_e
    move-object v0, v7

    :goto_8
    if-nez p2, :cond_f

    .line 1317
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v1

    if-nez v1, :cond_f

    const/4 v8, 0x1

    goto :goto_9

    :cond_f
    const/4 v8, 0x0

    :goto_9
    if-nez v8, :cond_12

    if-eqz v10, :cond_10

    goto :goto_a

    :cond_10
    if-eqz p2, :cond_11

    return-object v7

    .line 1328
    :cond_11
    iput-wide v11, v6, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    const/4 v1, 0x4

    .line 1330
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_12
    :goto_a
    return-object v7
.end method

.method public final a()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 1358
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->c:J

    const/4 v0, 0x0

    .line 1359
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .locals 2

    .line 601
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    if-eqz v0, :cond_0

    return-void

    .line 611
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->c()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 613
    invoke-direct {p0, p1, v0, v1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "Cache"

    const-string v1, "loadDB"

    .line 615
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    .line 617
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 1

    .line 1164
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->g:Z

    .line 1165
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->f:Z

    .line 1166
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->b:Z

    .line 1167
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->h:Ljava/lang/String;

    return-void
.end method

.method public final a(Lcom/autonavi/aps/amapapi/restruct/d;)V
    .locals 0

    .line 1178
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->e:Lcom/autonavi/aps/amapapi/restruct/d;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 1348
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V
    .locals 15

    move-object v7, p0

    move-object/from16 v0, p2

    move-object/from16 v8, p3

    const-string v1, "cgiwifi"

    const-string v2, "offpct"

    const-string v9, "add"

    const-string v10, "Cache"

    const-string v3, "&"

    .line 74
    :try_start_0
    invoke-static/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v4

    if-nez v4, :cond_0

    return-void

    .line 77
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->isOffset()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->i()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->j()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 79
    invoke-static {v11, v8}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 86
    :cond_1
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->e()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mem"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 87
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->e()Ljava/lang/String;

    move-result-object v3

    const-string v4, "file"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 88
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->e()Ljava/lang/String;

    move-result-object v3

    const-string v4, "wifioff"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_4

    :cond_2
    const-string v3, "-3"

    .line 96
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    .line 105
    :cond_3
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->b()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 106
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->c()V

    .line 108
    :cond_4
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->f()Lorg/json/JSONObject;

    move-result-object v3

    .line 109
    invoke-static {v3, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 113
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 114
    invoke-virtual {v8, v3}, Lcom/autonavi/aps/amapapi/model/a;->a(Lorg/json/JSONObject;)V

    :cond_5
    const-string v2, "wifi"

    .line 116
    invoke-virtual {v11, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v3, ","

    const-string v4, "cgi"

    const/4 v12, 0x0

    if-eqz v2, :cond_b

    .line 117
    :try_start_1
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-void

    .line 122
    :cond_6
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v2

    const/high16 v5, 0x43960000    # 300.0f

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_9

    .line 126
    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "#"

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 128
    array-length v5, v2

    const/4 v6, 0x0

    const/4 v13, 0x0

    :goto_0
    if-ge v6, v5, :cond_8

    aget-object v14, v2, v6

    .line 129
    invoke-virtual {v14, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_7

    add-int/lit8 v13, v13, 0x1

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_8
    const/16 v2, 0x8

    if-lt v13, v2, :cond_a

    return-void

    .line 139
    :cond_9
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_a

    return-void

    .line 151
    :cond_a
    invoke-virtual {v11, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 152
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 154
    invoke-virtual {v11, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 155
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->h()Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v4

    .line 156
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 160
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x1

    move-object v1, p0

    move-object/from16 v5, p4

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    goto :goto_1

    .line 169
    :cond_b
    invoke-virtual {v11, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    if-eqz v0, :cond_c

    .line 170
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_c

    return-void

    :cond_c
    const-string v1, "4"

    .line 178
    invoke-virtual/range {p3 .. p3}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    .line 188
    :cond_d
    :goto_1
    invoke-direct {p0, v11, v0, v12}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    .line 189
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 190
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/model/a;->toStr()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Lcom/autonavi/aps/amapapi/model/a;->toStr(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    return-void

    .line 197
    :cond_e
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    iput-wide v1, v7, Lcom/autonavi/aps/amapapi/storage/a;->i:J

    .line 198
    new-instance v1, Lcom/autonavi/aps/amapapi/storage/a$a;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/storage/a$a;-><init>()V

    .line 199
    invoke-virtual {v1, v8}, Lcom/autonavi/aps/amapapi/storage/a$a;->a(Lcom/autonavi/aps/amapapi/model/a;)V

    .line 200
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v2, 0x0

    goto :goto_2

    :cond_f
    invoke-virtual/range {p2 .. p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/storage/a$a;->a(Ljava/lang/String;)V

    .line 201
    iget-object v2, v7, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v2, v11}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 203
    iget-object v2, v7, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v2, v11}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 205
    :cond_10
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 206
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    iget-object v1, v7, Lcom/autonavi/aps/amapapi/storage/a;->a:Ljava/util/Hashtable;

    invoke-virtual {v1, v11, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_3
    if-eqz p5, :cond_11

    move-object/from16 v1, p4

    .line 214
    :try_start_2
    invoke-direct {p0, v11, v8, v0, v1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Lcom/amap/api/location/AMapLocation;Ljava/lang/StringBuilder;Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 216
    :try_start_3
    invoke-static {v1, v10, v9}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_11
    :goto_4
    return-void

    :catchall_1
    move-exception v0

    .line 228
    invoke-static {v0, v10, v9}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .locals 2

    .line 1115
    :try_start_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/storage/a;->c()V

    .line 1116
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/storage/a;->c(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 1117
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->j:Z

    const/4 p1, 0x0

    .line 1118
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/storage/a;->d:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1119
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/storage/a;->n:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "Cache"

    const-string v1, "destroy part"

    .line 1121
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
