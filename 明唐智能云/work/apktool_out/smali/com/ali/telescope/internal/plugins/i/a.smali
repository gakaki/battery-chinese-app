.class public Lcom/ali/telescope/internal/plugins/i/a;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "UploadPlugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/i/a$a;
    }
.end annotation


# instance fields
.field private W:J

.field private X:J

.field private Y:J

.field private Z:J

.field private volatile Z:Z

.field private a:Lcom/ali/telescope/internal/plugins/i/a$a;

.field private aO:I

.field private aa:J

.field private volatile aa:Z

.field private ab:J

.field private volatile ab:Z

.field private ac:J

.field private ad:J

.field private b:Landroid/content/SharedPreferences;

.field private mApplication:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:Z

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    .line 54
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:Z

    const/16 v0, 0x7530

    .line 58
    iput v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aO:I

    const-wide/32 v0, 0x100000

    .line 60
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->X:J

    const-wide/32 v0, 0x240c8400

    .line 62
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Y:J

    const-wide/32 v0, 0x493e0

    .line 64
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:J

    const-wide/16 v0, 0x2710

    .line 66
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:J

    const-wide/16 v0, 0xbb8

    .line 68
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:J

    const-wide/32 v0, 0x3e800

    .line 70
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ac:J

    const-wide/32 v0, 0x3200000

    .line 72
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ad:J

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;)J
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:J

    return-wide v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;Ljava/io/File;Ljava/lang/String;)J
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/io/File;Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;Ljava/lang/String;)J
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method private a(Ljava/io/File;Ljava/lang/String;)J
    .locals 1

    .line 500
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 501
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 502
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1

    .line 504
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_1

    const/4 v0, 0x0

    .line 506
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1

    :cond_1
    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method private a(Ljava/lang/String;)J
    .locals 2

    .line 532
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception p1

    .line 534
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private a(Ljava/util/List;)J
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)J"
        }
    .end annotation

    .line 401
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v0, 0x0

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 402
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 410
    new-instance v3, Lcom/ali/telescope/internal/plugins/i/a$5;

    invoke-direct {v3, p0}, Lcom/ali/telescope/internal/plugins/i/a$5;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 417
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 418
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 419
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v0, v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-wide v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;)Lcom/ali/telescope/internal/plugins/i/a$a;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    return-object p0
.end method

.method private a()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    invoke-static {v0}, Lcom/ali/telescope/internal/report/ReportManager;->getPathPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 434
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 435
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 436
    new-instance v0, Lcom/ali/telescope/internal/plugins/i/a$6;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/i/a$6;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 446
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    .line 448
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 449
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v2, :cond_0

    .line 450
    new-instance v1, Lcom/ali/telescope/internal/plugins/i/a$7;

    invoke-direct {v1, p0}, Lcom/ali/telescope/internal/plugins/i/a$7;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 463
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v0, 0x0

    .line 464
    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/i/a;->y()V

    return-void
.end method

.method private a(Ljava/util/List;J)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;J)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    .line 357
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    .line 358
    iget-wide v4, v0, Lcom/ali/telescope/internal/plugins/i/a;->ad:J

    sub-long v4, v1, v4

    .line 359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x1

    sub-int/2addr v3, v8

    :goto_0
    const/4 v9, -0x1

    if-le v3, v9, :cond_4

    move-object/from16 v9, p1

    .line 362
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 363
    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_3

    .line 364
    new-instance v11, Lcom/ali/telescope/internal/plugins/i/a$4;

    invoke-direct {v11, v0}, Lcom/ali/telescope/internal/plugins/i/a$4;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-virtual {v10, v11}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_3

    .line 371
    array-length v11, v10

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_3

    aget-object v14, v10, v13

    .line 372
    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_0

    const-wide/16 v15, 0x0

    const-string v12, "UploadPlugin"

    cmp-long v17, v4, v15

    if-lez v17, :cond_1

    new-array v15, v8, [Ljava/lang/String;

    .line 374
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "total size large than MAX_CACHE_SIZE! "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " remove="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " outSize="

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v15, v2

    invoke-static {v12, v15}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 375
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v1

    sub-long/2addr v4, v1

    .line 376
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_0
    :goto_2
    const/4 v1, 0x1

    const/4 v9, 0x0

    goto :goto_3

    .line 380
    :cond_1
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v1

    iget-wide v8, v0, Lcom/ali/telescope/internal/plugins/i/a;->ac:J

    cmp-long v18, v1, v8

    if-ltz v18, :cond_2

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "file size is to large! "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x0

    aput-object v1, v2, v8

    invoke-static {v12, v2}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 382
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    goto :goto_2

    :cond_2
    const-string v1, ".trace"

    .line 386
    invoke-direct {v0, v14, v1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/io/File;Ljava/lang/String;)J

    move-result-wide v1

    cmp-long v8, v1, v15

    if-lez v8, :cond_0

    sub-long v1, v6, v1

    .line 387
    iget-wide v8, v0, Lcom/ali/telescope/internal/plugins/i/a;->Y:J

    cmp-long v15, v1, v8

    if-lez v15, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    .line 388
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "file date is expired! "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v2, v9

    invoke-static {v12, v2}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 389
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :goto_3
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v9, p1

    move-wide/from16 v1, p2

    const/4 v8, 0x1

    goto/16 :goto_1

    :cond_3
    const/4 v1, 0x1

    add-int/lit8 v3, v3, -0x1

    move-wide/from16 v1, p2

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 11

    .line 128
    invoke-static {}, Lcom/ali/telescope/util/j;->a()Lcom/ali/telescope/util/j;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    const-string v2, "com.ali.telescope"

    invoke-virtual {v0, v1, v2}, Lcom/ali/telescope/util/j;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    const-string v1, "date"

    const-wide/16 v2, 0x0

    .line 129
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 130
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    const-string v6, "size"

    invoke-interface {v0, v6, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    .line 131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 0x5265c00

    div-long/2addr v7, v9

    cmp-long v0, v7, v4

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 134
    invoke-interface {v0, v6, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    :cond_0
    const/16 v0, 0x7530

    const-string v1, "boot_delay_check"

    .line 139
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aO:I

    const-wide/32 v0, 0x100000

    const-string v2, "max_mobile_traffic"

    .line 140
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->X:J

    const-wide/32 v0, 0x240c8400

    const-string v2, "max_cache_day"

    .line 141
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Y:J

    const-wide/32 v0, 0x493e0

    const-string v2, "max_check_interval"

    .line 142
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:J

    const-wide/16 v0, 0x2710

    const-string v2, "bg_to_fg_check_delay"

    .line 143
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:J

    const-wide/16 v0, 0xbb8

    const-string v2, "fg_to_bg_check_delay"

    .line 144
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:J

    const-wide/32 v0, 0x3e800

    const-string v2, "max_load_file_size"

    .line 145
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ac:J

    const-wide/32 v0, 0x3200000

    const-string v2, "max_cache_size"

    .line 146
    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ad:J

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;Ljava/util/List;)Z
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/i/a;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    return p1
.end method

.method private a(Ljava/io/File;)Z
    .locals 11

    const-string v0, " "

    const-string v1, "UploadPlugin"

    .line 281
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    cmp-long v7, v2, v4

    if-nez v7, :cond_0

    return v6

    :cond_0
    const/4 v2, 0x0

    .line 286
    :try_start_0
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/i/a;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 290
    iget-wide v4, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v7

    long-to-double v7, v7

    const-wide v9, 0x3fd999999999999aL    # 0.4

    mul-double v7, v7, v9

    double-to-long v7, v7

    add-long/2addr v4, v7

    .line 291
    iget-wide v7, p0, Lcom/ali/telescope/internal/plugins/i/a;->X:J

    cmp-long v9, v4, v7

    if-ltz v9, :cond_1

    new-array v3, v6, [Ljava/lang/String;

    .line 292
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "upload size larger than MAX_MOBILE_TRAFFIC! "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {v1, v3}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 298
    :cond_1
    invoke-static {p1}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;)[B

    move-result-object v7

    if-nez v7, :cond_2

    new-array v3, v6, [Ljava/lang/String;

    .line 301
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "read file failed! "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {v1, v3}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    return v6

    :cond_2
    const/4 v8, 0x0

    .line 311
    :try_start_1
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 312
    :try_start_2
    new-instance v10, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v10, v9}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 314
    :try_start_3
    invoke-virtual {v10, v7}, Ljava/util/zip/GZIPOutputStream;->write([B)V

    .line 315
    invoke-virtual {v10}, Ljava/util/zip/GZIPOutputStream;->flush()V

    .line 316
    invoke-virtual {v10}, Ljava/util/zip/GZIPOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 318
    :try_start_4
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    if-eqz v7, :cond_6

    .line 319
    array-length v10, v7

    if-nez v10, :cond_3

    goto :goto_1

    :cond_3
    const/4 v10, 0x2

    .line 325
    invoke-static {v7, v10}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v7, :cond_5

    .line 326
    :try_start_5
    array-length v10, v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v10, :cond_4

    goto :goto_0

    .line 333
    :cond_4
    :try_start_6
    invoke-static {v9}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 334
    invoke-static {v8}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_4

    :catchall_0
    move-object v10, v8

    goto :goto_2

    :cond_5
    :goto_0
    :try_start_7
    const-string v10, "base64 failed!"

    .line 327
    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 333
    :try_start_8
    invoke-static {v9}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 334
    invoke-static {v8}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    return v6

    :cond_6
    :goto_1
    :try_start_9
    const-string v7, "gzip failed!"

    .line 320
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 333
    :try_start_a
    invoke-static {v9}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 334
    invoke-static {v8}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    return v6

    :catchall_1
    move-object v7, v8

    goto :goto_2

    :catchall_2
    move-object v7, v8

    move-object v10, v7

    :goto_2
    move-object v8, v9

    goto :goto_3

    :catchall_3
    move-object v7, v8

    move-object v10, v7

    :goto_3
    :try_start_b
    const-string v9, "gzip and base64 error!"

    .line 331
    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 333
    :try_start_c
    invoke-static {v8}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 334
    invoke-static {v10}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 337
    :goto_4
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([B)V

    invoke-static {v8}, Lcom/ali/telescope/internal/report/SendManager;->sendReport(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    if-eqz v3, :cond_7

    .line 340
    iput-wide v4, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    .line 341
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "size"

    iget-wide v8, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    invoke-interface {v3, v4, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_7
    return v7

    :catchall_4
    move-exception v3

    .line 333
    invoke-static {v8}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    .line 334
    invoke-static {v10}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    throw v3
    :try_end_c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5

    .line 345
    :catch_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    new-array v3, v6, [Ljava/lang/String;

    .line 346
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "read file oom! "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {v1, v3}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_5
    return v2
.end method

.method private a(Ljava/util/List;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)Z"
        }
    .end annotation

    .line 223
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 224
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 225
    new-instance v2, Lcom/ali/telescope/internal/plugins/i/a$2;

    invoke-direct {v2, p0}, Lcom/ali/telescope/internal/plugins/i/a$2;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-virtual {v0, v2}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v2

    const-string v3, "UploadPlugin"

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 234
    array-length v5, v2

    if-lez v5, :cond_5

    .line 236
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 237
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v1, :cond_1

    .line 238
    new-instance v5, Lcom/ali/telescope/internal/plugins/i/a$3;

    invoke-direct {v5, p0}, Lcom/ali/telescope/internal/plugins/i/a$3;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-static {v2, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 252
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 253
    invoke-direct {p0, v5}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/io/File;)Z

    move-result v6

    new-array v7, v1, [Ljava/lang/String;

    .line 254
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "upload file="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-static {v3, v7}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v6, :cond_2

    .line 256
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move v5, v6

    goto :goto_1

    :cond_2
    move v5, v6

    :cond_3
    if-eqz v5, :cond_4

    .line 264
    invoke-static {v0}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;)V

    goto/16 :goto_0

    :cond_4
    return v4

    :cond_5
    new-array v1, v1, [Ljava/lang/String;

    .line 270
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upload dir is empty="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {v3, v1}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 272
    invoke-static {v0}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;)V

    goto/16 :goto_0

    :cond_6
    return v1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/i/a;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/i/a;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:Z

    return p1
.end method

.method private x()V
    .locals 11

    .line 105
    invoke-static {}, Lcom/ali/telescope/util/j;->a()Lcom/ali/telescope/util/j;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    const-string v2, "com.ali.telescope"

    invoke-virtual {v0, v1, v2}, Lcom/ali/telescope/util/j;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    const-string v1, "date"

    const-wide/16 v2, 0x0

    .line 106
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 107
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    const-string v6, "size"

    invoke-interface {v0, v6, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 0x5265c00

    div-long/2addr v7, v9

    cmp-long v0, v7, v4

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 111
    invoke-interface {v0, v6, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/i/a;->W:J

    :cond_0
    const/16 v0, 0x7530

    .line 116
    iput v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aO:I

    const-wide/32 v0, 0x100000

    .line 117
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->X:J

    const-wide/32 v0, 0x240c8400

    .line 118
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Y:J

    const-wide/32 v0, 0x493e0

    .line 119
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:J

    const-wide/16 v0, 0x2710

    .line 120
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:J

    const-wide/16 v0, 0xbb8

    .line 121
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:J

    const-wide/32 v0, 0x3e800

    .line 122
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ac:J

    const-wide/32 v0, 0x3200000

    .line 123
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ad:J

    return-void
.end method

.method private y()V
    .locals 4

    .line 187
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:Z

    .line 190
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/i/a;->z()V

    .line 191
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/i/a;->a()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 192
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 193
    invoke-direct {p0, v1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/util/List;)J

    move-result-wide v2

    .line 195
    invoke-direct {p0, v1, v2, v3}, Lcom/ali/telescope/internal/plugins/i/a;->a(Ljava/util/List;J)V

    .line 197
    new-instance v0, Lcom/ali/telescope/internal/plugins/i/a$1;

    const-string v2, "telescope upload"

    invoke-direct {v0, p0, v2, v1}, Lcom/ali/telescope/internal/plugins/i/a$1;-><init>(Lcom/ali/telescope/internal/plugins/i/a;Ljava/lang/String;Ljava/util/List;)V

    .line 210
    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/i/a$1;->start()V

    goto :goto_0

    :cond_0
    const-string v1, "upload dir is empty !"

    .line 212
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "UploadPlugin"

    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 213
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private z()V
    .locals 8

    .line 473
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    invoke-static {v0}, Lcom/ali/telescope/internal/report/ReportManager;->getPathCachPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 474
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    invoke-static {v1}, Lcom/ali/telescope/internal/report/ReportManager;->getPathPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 475
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 476
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 477
    new-instance v0, Lcom/ali/telescope/internal/plugins/i/a$8;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/i/a$8;-><init>(Lcom/ali/telescope/internal/plugins/i/a;)V

    invoke-virtual {v2, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 485
    array-length v2, v0

    if-lez v2, :cond_1

    .line 486
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 487
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "hotdata"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 488
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 489
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 490
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7, v6}, Lcom/ali/telescope/internal/report/ReportManager;->trimHotdataBeforeUpload(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    :cond_0
    invoke-static {v4}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public d()Z
    .locals 2

    .line 516
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 518
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 520
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    if-nez v1, :cond_0

    .line 521
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 524
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 2

    .line 85
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 86
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->mApplication:Landroid/app/Application;

    if-nez p3, :cond_0

    .line 89
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/i/a;->x()V

    goto :goto_0

    .line 91
    :cond_0
    invoke-direct {p0, p3}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lorg/json/JSONObject;)V

    .line 93
    :goto_0
    new-instance p1, Lcom/ali/telescope/internal/plugins/i/a$a;

    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p1, p3, p0}, Lcom/ali/telescope/internal/plugins/i/a$a;-><init>(Landroid/os/Looper;Lcom/ali/telescope/internal/plugins/i/a;)V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    const/4 p1, 0x2

    .line 94
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/i/a;->pluginID:Ljava/lang/String;

    invoke-interface {p2, p1, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 95
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    const/4 p2, 0x1

    iget p3, p0, Lcom/ali/telescope/internal/plugins/i/a;->aO:I

    int-to-long v0, p3

    invoke-virtual {p1, p2, v0, v1}, Lcom/ali/telescope/internal/plugins/i/a$a;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 101
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 4

    .line 151
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    .line 152
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:Z

    if-nez v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 153
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    .line 154
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 p1, 0x0

    .line 155
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:Z

    .line 156
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    invoke-virtual {p1, v1}, Lcom/ali/telescope/internal/plugins/i/a$a;->removeMessages(I)V

    .line 158
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/i/a;->ab:J

    invoke-virtual {p1, v1, v2, v3}, Lcom/ali/telescope/internal/plugins/i/a$a;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 159
    :cond_0
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_1

    .line 160
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/i/a;->Z:Z

    .line 161
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    invoke-virtual {p1, v1}, Lcom/ali/telescope/internal/plugins/i/a$a;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 162
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a;->a:Lcom/ali/telescope/internal/plugins/i/a$a;

    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/i/a;->aa:J

    invoke-virtual {p1, v1, v2, v3}, Lcom/ali/telescope/internal/plugins/i/a$a;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    :goto_0
    return-void
.end method
