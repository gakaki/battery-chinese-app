.class public final Lcom/amap/api/col/3l/t;
.super Ljava/lang/Thread;
.source "AuthTask.java"


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 1

    .line 187
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    .line 188
    iput-object p1, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    .line 190
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 191
    iput-object p1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/t;)Landroid/content/Context;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    return-object p0
.end method

.method private a(Ljava/lang/StringBuilder;)Landroid/util/Pair;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            ")",
            "Landroid/util/Pair<",
            "Lorg/json/JSONObject;",
            "Lcom/amap/api/col/3l/fk$b$a;",
            ">;"
        }
    .end annotation

    const-string v0, "cloud_config_pull_timestamp"

    const-string v1, "cloud_config_pull"

    const/4 v2, 0x0

    .line 674
    :try_start_0
    iget-object v3, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v3, v1, v0, v4}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 675
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long v3, v5, v3

    .line 676
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/32 v7, 0x5265c00

    const-string v9, ""

    cmp-long v10, v3, v7

    if-ltz v10, :cond_0

    .line 677
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, ";;"

    const-string v4, ";"

    .line 678
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 679
    iget-object v3, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    new-instance v4, Ljava/lang/Long;

    invoke-direct {v4, v5, v6}, Ljava/lang/Long;-><init>(J)V

    invoke-static {v3, v1, v0, v4}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    move-object p1, v9

    .line 682
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1, p1, v2}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;

    move-result-object v0

    .line 684
    sget v1, Lcom/amap/api/col/3l/fk;->a:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2

    if-eq p1, v9, :cond_2

    if-eqz v0, :cond_2

    .line 685
    iget-object v1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 687
    iget-object v1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const/4 v3, 0x2

    .line 688
    iput v3, v1, Landroid/os/Message;->what:I

    .line 689
    iget-object v3, v0, Lcom/amap/api/col/3l/fk$b;->c:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 690
    iget-object v3, v0, Lcom/amap/api/col/3l/fk$b;->c:Ljava/lang/String;

    iput-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 692
    :cond_1
    iget-object v3, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 697
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->getCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/authCustomConfigName"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 698
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v0, :cond_3

    iget-object v3, v0, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;

    if-eqz v3, :cond_3

    .line 699
    iget-object v3, v0, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;

    .line 700
    iget-object v4, v0, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v1, v4}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->writeDatasToFile(Ljava/lang/String;[B)V

    goto :goto_1

    .line 702
    :cond_3
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    .line 703
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 707
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->getCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/authLogConfigName"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 708
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v4, "IsExceptionUpdate"

    const-string v5, "mOfflineLoc"

    if-nez p1, :cond_4

    if-eqz v0, :cond_4

    :try_start_2
    iget-object p1, v0, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    if-eqz p1, :cond_4

    .line 709
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 710
    iget-object v6, v0, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    iget-boolean v6, v6, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    invoke-virtual {p1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 711
    iget-object v4, v0, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    iget-object v4, v4, Lcom/amap/api/col/3l/fk$b$a;->c:Lorg/json/JSONObject;

    invoke-virtual {p1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 712
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {v1, p1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->writeDatasToFile(Ljava/lang/String;[B)V

    .line 713
    iget-object p1, v0, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    goto :goto_2

    .line 715
    :cond_4
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object p1

    .line 716
    new-instance v0, Lcom/amap/api/col/3l/fk$b$a;

    invoke-direct {v0}, Lcom/amap/api/col/3l/fk$b$a;-><init>()V

    .line 717
    new-instance v1, Lorg/json/JSONObject;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v1, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 718
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v0, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    .line 719
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 720
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, v0, Lcom/amap/api/col/3l/fk$b$a;->c:Lorg/json/JSONObject;

    :cond_5
    move-object p1, v0

    .line 724
    :goto_2
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v3, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v2, v0

    :catchall_0
    return-object v2
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, ""

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "16V"

    .line 578
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "di"

    .line 579
    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "dis"

    .line 580
    invoke-virtual {p2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "able"

    .line 581
    invoke-virtual {p2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    const-string v4, "isFilter"

    .line 582
    invoke-virtual {p2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz v1, :cond_1

    .line 585
    invoke-static {v3}, Lcom/amap/api/col/3l/fv;->e(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 589
    :cond_1
    invoke-static {p1}, Lcom/amap/api/col/3l/ha;->a(Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/ha;

    move-result-object p1

    invoke-virtual {p1, p0, v2, p2}, Lcom/amap/api/col/3l/ha;->a(Landroid/content/Context;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private a(Lcom/amap/api/col/3l/fk$b$a;)V
    .locals 5

    const-string v0, "maploc"

    if-eqz p1, :cond_2

    .line 627
    :try_start_0
    iget-boolean v1, p1, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    .line 631
    iget-object v2, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    const-string v3, "ue"

    .line 632
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 631
    invoke-static {v2, v0, v3, v1}, Lcom/amap/api/col/3l/dt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 636
    iget-object p1, p1, Lcom/amap/api/col/3l/fk$b$a;->c:Lorg/json/JSONObject;

    const-string v1, "fn"

    const/16 v2, 0x3e8

    .line 637
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "mpn"

    const/4 v3, 0x0

    .line 638
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0x1f4

    if-le v2, v4, :cond_0

    const/16 v2, 0x1f4

    :cond_0
    const/16 v4, 0x1e

    if-ge v2, v4, :cond_1

    const/16 v2, 0x1e

    :cond_1
    const-string v4, "igu"

    .line 648
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p1

    .line 650
    invoke-static {v1, p1}, Lcom/amap/api/col/3l/ik;->a(IZ)V

    .line 654
    iget-object p1, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    const-string v1, "opn"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/amap/api/col/3l/dt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AuthUtil"

    const-string v1, "loadConfigDataUploadException"

    .line 661
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static a(Lorg/json/JSONObject;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "17E"

    .line 496
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 497
    invoke-static {p0}, Lcom/amap/api/col/3l/dz;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "1A1"

    .line 509
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 510
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/x;->a(Lorg/json/JSONObject;)V

    .line 512
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object p1

    const-string v0, "feature_terrain"

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/x;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 513
    iget-object p1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 515
    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setTerrainAuth(Z)V

    .line 516
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v0, "\u5730\u5f62\u56fe\u529f\u80fd\u4e3a\u8ba1\u8d39\u80fd\u529b\uff0c\u8bf7\u8054\u7cfb\u5546\u52a1\u8fdb\u884c\u529f\u80fd\u5f00\u901a\u3002"

    invoke-direct {p1, v0}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 521
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object p1

    const-string v0, "feature_gltf"

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/x;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 522
    iget-object p1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz p1, :cond_3

    .line 524
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGlOverlayLayer()Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v0, "GLTFOVERLAY"

    .line 526
    invoke-interface {p1, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clearOverlayByType(Ljava/lang/String;)V

    .line 528
    :cond_2
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v0, "GLTF\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v0}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 533
    :cond_3
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object p1

    const-string v0, "feature_mvt"

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/x;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 534
    iget-object p1, p0, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz p1, :cond_5

    .line 536
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGlOverlayLayer()Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string v0, "MVTTILEOVERLAY"

    .line 538
    invoke-interface {p1, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clearOverlayByType(Ljava/lang/String;)V

    .line 540
    :cond_4
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v0, "MVT\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v0}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return-void

    :catch_0
    move-exception p1

    .line 545
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private static c(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "16G"

    .line 558
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "able"

    .line 560
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "removeCache"

    .line 561
    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "uploadInfo"

    .line 562
    invoke-virtual {p0, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p0

    .line 564
    invoke-static {v1}, Lcom/amap/api/col/3l/do;->a(Z)V

    .line 565
    invoke-static {v3}, Lcom/amap/api/col/3l/do;->b(Z)V

    .line 566
    invoke-static {p0}, Lcom/amap/api/col/3l/do;->c(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private d(Lorg/json/JSONObject;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "17W"

    .line 604
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "able"

    const-string v1, ""

    .line 606
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p1

    .line 610
    iget-object v1, p0, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    const-string v2, "amap_param"

    const-string v3, "overlay_use_old_type"

    if-nez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v1, v2, v3, p1}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public final interrupt()V
    .locals 0

    .line 667
    invoke-super {p0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public final run()V
    .locals 16

    move-object/from16 v10, p0

    const-string v0, "time"

    const-string v1, "te"

    const-string v2, "si"

    const-string v3, "mc"

    const-string v4, "15C"

    const-string v5, "156"

    const-string v6, "154"

    const-string v7, "14L"

    const-string v8, "14M"

    const-string v9, ";"

    .line 197
    :try_start_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getNetWorkEnable()Z

    move-result v11

    if-nez v11, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/fo;->a()Lcom/amap/api/col/3l/fo;

    move-result-object v11

    iget-object v12, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-virtual {v11, v12}, Lcom/amap/api/col/3l/fo;->a(Landroid/content/Context;)V

    .line 204
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "14S"

    .line 205
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "11K"

    .line 207
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "001"

    .line 209
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "16V"

    .line 215
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "14Z"

    .line 217
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "16G"

    .line 225
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "17W"

    .line 227
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "17E"

    .line 229
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "1A1"

    .line 231
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 236
    :try_start_1
    iget-object v12, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v12, :cond_2

    iget-object v12, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v12}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_2

    .line 237
    iget-object v12, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v12}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 238
    invoke-interface {v12}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;

    move-result-object v13

    if-eqz v13, :cond_2

    .line 240
    invoke-interface {v12}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;

    move-result-object v12

    invoke-virtual {v12}, Lcom/autonavi/extra/b;->g()Ljava/lang/String;

    move-result-object v12

    .line 241
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_2

    .line 242
    invoke-virtual {v12, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_1

    .line 243
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 256
    :catchall_0
    :cond_2
    :goto_0
    :try_start_2
    invoke-direct {v10, v11}, Lcom/amap/api/col/3l/t;->a(Ljava/lang/StringBuilder;)Landroid/util/Pair;

    move-result-object v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    const/4 v9, 0x1

    const-string v12, "able"

    if-eqz v11, :cond_5

    .line 259
    :try_start_3
    iget-object v13, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v13, :cond_5

    .line 260
    iget-object v13, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v13, Lorg/json/JSONObject;

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 263
    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 264
    invoke-static {v13, v9}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 268
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 271
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 274
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 276
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    const-string v9, "approval_number"

    if-nez v15, :cond_3

    .line 277
    :try_start_4
    iget-object v15, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {v15, v9, v3, v13}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 280
    :cond_3
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 281
    iget-object v3, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {v3, v9, v2, v14}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 284
    :cond_4
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 285
    iget-object v2, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {v2, v9, v1, v6}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    if-eqz v11, :cond_6

    .line 294
    iget-object v1, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_6

    .line 295
    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 297
    iget-object v2, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/col/3l/fk$b$a;

    iget-boolean v2, v2, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/fu;->a(Z)V

    :cond_6
    if-eqz v11, :cond_7

    .line 303
    iget-object v1, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3l/fk$b$a;

    invoke-direct {v10, v1}, Lcom/amap/api/col/3l/t;->a(Lcom/amap/api/col/3l/fk$b$a;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :cond_7
    if-eqz v11, :cond_9

    .line 312
    :try_start_5
    iget-object v1, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_9

    .line 313
    iget-object v1, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 315
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 317
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/4 v3, 0x1

    .line 318
    :try_start_6
    invoke-static {v2, v3}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_a

    const v2, 0x278d00

    .line 322
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 323
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x3c

    .line 324
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 327
    :cond_8
    iget-object v1, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    const-string v6, "Map3DCache"

    const-wide/16 v8, 0x0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v1, v6, v0, v8}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v0

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v0, v2

    cmp-long v2, v8, v0

    if-lez v2, :cond_a

    .line 331
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_a

    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 332
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->clearTileCache()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    const/4 v3, 0x1

    .line 341
    :goto_1
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_2

    :cond_9
    const/4 v3, 0x1

    :cond_a
    :goto_2
    const/4 v13, 0x0

    if-eqz v11, :cond_c

    .line 347
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-eqz v0, :cond_c

    .line 349
    :try_start_8
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 350
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 351
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 352
    invoke-static {v0, v13}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 353
    iget-object v1, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_c

    iget-object v1, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 354
    iget-object v1, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_b

    const/4 v9, 0x1

    goto :goto_3

    :cond_b
    const/4 v9, 0x0

    :goto_3
    invoke-interface {v1, v9}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setHideLogoEnble(Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    .line 358
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_c
    :goto_4
    if-eqz v11, :cond_d

    .line 364
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_d

    .line 365
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 368
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-static {v0, v13}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 372
    invoke-static {v0}, Lcom/amap/api/col/3l/dl;->a(Z)V

    :cond_d
    if-eqz v11, :cond_e

    .line 378
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_e

    .line 379
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    iget-object v2, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/t;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Lorg/json/JSONObject;)V

    :cond_e
    if-eqz v11, :cond_f

    .line 383
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_f

    .line 384
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 387
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 388
    invoke-static {v1, v13}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v5

    const-string v1, "logo_day_url"

    .line 389
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v1, "logo_day_md5"

    .line 390
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "logo_night_url"

    .line 391
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "logo_night_md5"

    .line 392
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "logo_day_ipv6_url"

    .line 394
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "logo_night_ipv6_url"

    .line 395
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 397
    invoke-static {}, Lcom/amap/api/col/3l/dv;->a()Lcom/amap/api/col/3l/dv;

    move-result-object v0

    new-instance v12, Lcom/amap/api/col/3l/t$1;

    move-object v1, v12

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/amap/api/col/3l/t$1;-><init>(Lcom/amap/api/col/3l/t;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Lcom/amap/api/col/3l/dv;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :cond_f
    if-eqz v11, :cond_10

    .line 444
    :try_start_a
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_10

    .line 445
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_10

    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 446
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 447
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 448
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;

    move-result-object v0

    iget-object v1, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/autonavi/extra/b;->h()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_5

    :catchall_4
    nop

    :cond_10
    :goto_5
    if-eqz v11, :cond_11

    .line 458
    :try_start_b
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_11

    .line 459
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/amap/api/col/3l/t;->c(Lorg/json/JSONObject;)V

    :cond_11
    if-eqz v11, :cond_12

    .line 463
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_12

    .line 464
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-direct {v10, v0}, Lcom/amap/api/col/3l/t;->d(Lorg/json/JSONObject;)V

    :cond_12
    if-eqz v11, :cond_13

    .line 468
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_13

    .line 469
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/amap/api/col/3l/t;->a(Lorg/json/JSONObject;)V

    :cond_13
    if-eqz v11, :cond_14

    .line 473
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_14

    .line 474
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    invoke-direct {v10, v0}, Lcom/amap/api/col/3l/t;->b(Lorg/json/JSONObject;)V

    .line 477
    :cond_14
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->b:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/gy;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gy;

    .line 478
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3l/t;->interrupt()V

    .line 479
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_15

    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 480
    iget-object v0, v10, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, v13}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setRunLowFrame(Z)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :cond_15
    return-void

    :catchall_5
    move-exception v0

    .line 483
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3l/t;->interrupt()V

    const-string v1, "AMapDelegateImpGLSurfaceView"

    const-string v2, "mVerfy"

    .line 484
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 487
    sget-object v1, Lcom/amap/api/col/3l/dy;->e:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "auth exception "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/dz;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
