.class public Lcom/alibaba/sdk/android/tbrest/rest/e;
.super Ljava/lang/Object;
.source "RestReqDataBuilder.java"


# static fields
.field private static c:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/alibaba/sdk/android/tbrest/rest/e;->c:J

    return-void
.end method

.method public static a(Lcom/alibaba/sdk/android/tbrest/SendService;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)Lcom/alibaba/sdk/android/tbrest/rest/d;
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/sdk/android/tbrest/SendService;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "J",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/alibaba/sdk/android/tbrest/rest/d;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, ""

    const-string v2, "-"

    const/4 v3, 0x0

    if-nez p7, :cond_0

    return-object v3

    .line 322
    :cond_0
    :try_start_0
    iget-object v4, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v0, "get utdid failure, so build report failure, now return"

    .line 324
    invoke-static {v0}, Lcom/alibaba/sdk/android/tbrest/utils/LogUtil;->e(Ljava/lang/String;)V

    return-object v3

    .line 328
    :cond_1
    iget-object v5, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v5}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getNetworkType(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 329
    aget-object v6, v5, v6

    .line 331
    array-length v7, v5

    const/4 v8, 0x1

    if-le v7, v8, :cond_2

    if-eqz v6, :cond_2

    const-string v7, "Wi-Fi"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 332
    aget-object v5, v5, v8

    goto :goto_0

    :cond_2
    move-object v5, v3

    :goto_0
    const-wide/16 v7, 0x0

    cmp-long v9, p4, v7

    if-lez v9, :cond_3

    move-wide/from16 v7, p4

    goto :goto_1

    .line 335
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 336
    :goto_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 337
    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v11, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v10, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 338
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 339
    invoke-static/range {p6 .. p6}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 340
    invoke-static/range {p7 .. p7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 341
    invoke-static/range {p8 .. p8}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 342
    invoke-static/range {p9 .. p9}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 343
    invoke-static/range {p10 .. p10}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 344
    invoke-static/range {p11 .. p11}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertMapToString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "5.0.1"

    .line 346
    iget-object v3, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getImei(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 p4, v14

    .line 347
    iget-object v14, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v14}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getImsi(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 348
    sget-object v16, Landroid/os/Build;->BRAND:Ljava/lang/String;

    move-object/from16 p5, v13

    invoke-static/range {v16 .. v16}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 349
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCpuName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 p6, v12

    invoke-static/range {v16 .. v16}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 p7, v11

    .line 350
    invoke-static {v3}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 351
    sget-object v16, Landroid/os/Build;->MODEL:Ljava/lang/String;

    move-object/from16 v17, v10

    invoke-static/range {v16 .. v16}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v16, v8

    .line 352
    iget-object v8, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v8}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getResolution(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v18, v9

    .line 353
    iget-object v9, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v9}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCarrier(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 354
    invoke-static {v6}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 355
    invoke-static {v5}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v19, v7

    .line 356
    invoke-static/range {p1 .. p1}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v20, v2

    .line 357
    iget-object v2, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->appVersion:Ljava/lang/String;

    invoke-static {v2}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 p1, v2

    .line 358
    iget-object v2, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->channel:Ljava/lang/String;

    invoke-static {v2}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 p8, v7

    .line 360
    iget-object v7, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->userNick:Ljava/lang/String;

    invoke-static {v7}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 p9, v7

    .line 361
    iget-object v7, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->userNick:Ljava/lang/String;

    invoke-static {v7}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 363
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCountry()Ljava/lang/String;

    move-result-object v21

    move-object/from16 p10, v7

    invoke-static/range {v21 .. v21}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 364
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getLanguage()Ljava/lang/String;

    move-result-object v21

    move-object/from16 p11, v7

    invoke-static/range {v21 .. v21}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 365
    iget-object v0, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->appId:Ljava/lang/String;

    const-string v21, "Android"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v22, v7

    const-string v7, "aliyunos"

    if-eqz v0, :cond_4

    .line 368
    :try_start_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    move-object/from16 v7, v21

    .line 371
    :goto_2
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 p0, v0

    const-string v0, "mini"

    move-object/from16 v21, v0

    const-string v0, "1.0"

    move-object/from16 v23, v0

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v25, v5

    move-object/from16 v24, v6

    sget-wide v5, Lcom/alibaba/sdk/android/tbrest/rest/e;->c:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 375
    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 381
    invoke-static {v1}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->isBlank(Ljava/lang/CharSequence;)Z

    .line 385
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "||"

    .line 389
    invoke-virtual {v1, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 390
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 391
    invoke-virtual {v1, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 392
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 393
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 394
    invoke-virtual {v1, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 395
    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 396
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 397
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v24

    .line 398
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, v25

    .line 399
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 400
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, p8

    .line 401
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v6, p1

    .line 402
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v8, p9

    .line 403
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v8, p10

    .line 404
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v8, v20

    .line 405
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v9, p11

    .line 406
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v9, v22

    .line 407
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 408
    invoke-virtual {v1, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v9, p0

    .line 409
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v9, v21

    .line 410
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v9, v23

    .line 411
    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 412
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 413
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 414
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 415
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 416
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 417
    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, v19

    .line 418
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, v18

    .line 419
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, v16

    .line 420
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, v17

    .line 421
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, p7

    .line 422
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, p6

    .line 423
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, p5

    .line 424
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v0, p4

    .line 425
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 427
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 429
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const-string v5, "stm_x"

    .line 430
    invoke-interface {v1, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    new-instance v0, Lcom/alibaba/sdk/android/tbrest/rest/d;

    invoke-direct {v0}, Lcom/alibaba/sdk/android/tbrest/rest/d;-><init>()V

    const/16 v20, 0x0

    const-string v27, ""

    move-object/from16 v19, p2

    move-object/from16 v21, v1

    move-object/from16 v22, p3

    move-object/from16 v23, v3

    move-object/from16 v24, v2

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v28, v4

    .line 433
    invoke-static/range {v19 .. v28}, Lcom/alibaba/sdk/android/tbrest/rest/RestUrlWrapper;->getSignedTransferUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 436
    invoke-virtual {v0, v2}, Lcom/alibaba/sdk/android/tbrest/rest/d;->b(Ljava/lang/String;)V

    .line 437
    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/tbrest/rest/d;->a(Ljava/util/Map;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "UTRestAPI buildTracePostReqDataObj catch!"

    .line 441
    invoke-static {v1, v0}, Lcom/alibaba/sdk/android/tbrest/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v1, 0x0

    return-object v1
.end method

.method public static a(Lcom/alibaba/sdk/android/tbrest/SendService;Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/String;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/sdk/android/tbrest/SendService;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, ""

    const-string v2, "-"

    const/4 v3, 0x0

    if-nez p5, :cond_0

    return-object v3

    .line 65
    :cond_0
    :try_start_0
    iget-object v4, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v0, "get utdid failure, so build report failure, now return"

    .line 67
    invoke-static {v0}, Lcom/alibaba/sdk/android/tbrest/utils/LogUtil;->e(Ljava/lang/String;)V

    return-object v3

    .line 71
    :cond_1
    iget-object v5, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v5}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getNetworkType(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 72
    aget-object v6, v5, v6

    .line 74
    array-length v7, v5

    const/4 v8, 0x1

    if-le v7, v8, :cond_2

    if-eqz v6, :cond_2

    const-string v7, "Wi-Fi"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 75
    aget-object v3, v5, v8

    :cond_2
    const-wide/16 v7, 0x0

    cmp-long v5, p2, v7

    if-lez v5, :cond_3

    move-wide/from16 v7, p2

    goto :goto_0

    .line 78
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 79
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 81
    invoke-static/range {p4 .. p4}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 82
    invoke-static/range {p5 .. p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 83
    invoke-static/range {p6 .. p6}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 84
    invoke-static/range {p7 .. p7}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 85
    invoke-static/range {p8 .. p8}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 86
    invoke-static/range {p9 .. p9}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertMapToString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 88
    iget-object v13, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v13}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getImei(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 89
    iget-object v14, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v14}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getImsi(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 90
    sget-object v15, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v15}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 91
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCpuName()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    invoke-static {v13}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 93
    sget-object v16, Landroid/os/Build;->MODEL:Ljava/lang/String;

    move-object/from16 p2, v12

    invoke-static/range {v16 .. v16}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 p3, v11

    .line 94
    iget-object v11, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v11}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getResolution(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 p4, v10

    .line 95
    iget-object v10, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->context:Landroid/content/Context;

    invoke-static {v10}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCarrier(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 96
    invoke-static {v6}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 97
    invoke-static {v3}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 p5, v9

    .line 98
    invoke-static/range {p1 .. p1}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v16, v8

    .line 99
    iget-object v8, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->appVersion:Ljava/lang/String;

    invoke-static {v8}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v7

    .line 100
    iget-object v7, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->channel:Ljava/lang/String;

    invoke-static {v7}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v5

    .line 102
    iget-object v5, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->userNick:Ljava/lang/String;

    invoke-static {v5}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v19, v2

    .line 103
    iget-object v2, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->userNick:Ljava/lang/String;

    invoke-static {v2}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 105
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getCountry()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/utils/DeviceUtils;->getLanguage()Ljava/lang/String;

    move-result-object v20

    move-object/from16 p1, v2

    invoke-static/range {v20 .. v20}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 p6, v2

    .line 107
    iget-object v2, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->appId:Ljava/lang/String;

    const-string v20, "a"

    .line 111
    sget-object v21, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    move-object/from16 p7, v5

    invoke-static/range {v21 .. v21}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 p8, v5

    const-string v5, "mini"

    move-object/from16 p9, v5

    const-string v5, "1.0"

    .line 115
    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 119
    iget-object v0, v0, Lcom/alibaba/sdk/android/tbrest/SendService;->country:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-static {v1}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->isBlank(Ljava/lang/CharSequence;)Z

    if-eqz v2, :cond_4

    move-object/from16 p0, v0

    const-string v0, "aliyunos"

    .line 127
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v20, "y"

    goto :goto_1

    :cond_4
    move-object/from16 p0, v0

    :cond_5
    :goto_1
    move-object/from16 v0, v20

    .line 131
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 132
    sget-object v20, Lcom/alibaba/sdk/android/tbrest/rest/a;->a:Lcom/alibaba/sdk/android/tbrest/rest/a;

    move-object/from16 v21, v4

    invoke-virtual/range {v20 .. v20}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->b:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->c:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->d:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->e:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->f:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->g:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v4, Lcom/alibaba/sdk/android/tbrest/rest/a;->h:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v4}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->i:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->j:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->k:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->l:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p7

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->m:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p1

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->n:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v19

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->o:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->p:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v6, p6

    invoke-interface {v2, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    sget-object v3, Lcom/alibaba/sdk/android/tbrest/rest/a;->q:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->r:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p8

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->s:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->t:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v5, Lcom/alibaba/sdk/android/tbrest/rest/e;->c:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->u:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v21

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->v:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v5, p9

    invoke-interface {v2, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->w:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->x:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->y:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->z:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->A:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p0

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->B:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v18

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->C:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v17

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->D:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v16

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->E:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p5

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->F:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p4

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->G:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    sget-object v0, Lcom/alibaba/sdk/android/tbrest/rest/a;->H:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p2

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    invoke-static {v2}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v2, "UTRestAPI buildTracePostReqDataObj catch!"

    .line 169
    invoke-static {v2, v0}, Lcom/alibaba/sdk/android/tbrest/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 28
    invoke-static {p0}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "-"

    return-object p0

    :cond_0
    const-string v0, ""

    .line 31
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 36
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/4 v1, 0x0

    .line 37
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 38
    aget-char v2, p0, v1

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    aget-char v2, p0, v1

    const/16 v3, 0xd

    if-eq v2, v3, :cond_2

    aget-char v2, p0, v1

    const/16 v3, 0x9

    if-eq v2, v3, :cond_2

    aget-char v2, p0, v1

    const/16 v3, 0x7c

    if-ne v2, v3, :cond_1

    goto :goto_1

    .line 41
    :cond_1
    aget-char v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method public static a(Ljava/util/Map;)Ljava/lang/String;
    .locals 12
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

    .line 183
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 184
    invoke-static {}, Lcom/alibaba/sdk/android/tbrest/rest/a;->values()[Lcom/alibaba/sdk/android/tbrest/rest/a;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const-string v5, "||"

    const/4 v6, 0x0

    if-ge v4, v2, :cond_2

    aget-object v7, v1, v4

    .line 185
    sget-object v8, Lcom/alibaba/sdk/android/tbrest/rest/a;->H:Lcom/alibaba/sdk/android/tbrest/rest/a;

    if-ne v7, v8, :cond_0

    goto :goto_1

    .line 190
    :cond_0
    invoke-virtual {v7}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 191
    invoke-virtual {v7}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 192
    invoke-virtual {v7}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    :cond_1
    invoke-static {v6}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 199
    :cond_2
    :goto_1
    sget-object v1, Lcom/alibaba/sdk/android/tbrest/rest/a;->H:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 200
    sget-object v1, Lcom/alibaba/sdk/android/tbrest/rest/a;->H:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-static {v1}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 202
    sget-object v1, Lcom/alibaba/sdk/android/tbrest/rest/a;->H:Lcom/alibaba/sdk/android/tbrest/rest/a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/tbrest/rest/a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    const/4 v1, 0x1

    .line 206
    :goto_2
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 207
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 208
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 210
    invoke-interface {p0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 211
    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->convertObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_4
    move-object v7, v6

    :goto_4
    const-string v8, "StackTrace=====>"

    const-string v9, "="

    const-string v10, "StackTrace"

    if-eqz v1, :cond_6

    .line 215
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 216
    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5

    .line 218
    :cond_5
    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_5
    const/4 v1, 0x0

    goto :goto_3

    .line 223
    :cond_6
    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, ","

    if-eqz v10, :cond_7

    .line 224
    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 226
    :cond_7
    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {v4}, Lcom/alibaba/sdk/android/tbrest/rest/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 232
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    .line 233
    invoke-static {p0}, Lcom/alibaba/sdk/android/tbrest/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 234
    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_9
    return-object p0
.end method
