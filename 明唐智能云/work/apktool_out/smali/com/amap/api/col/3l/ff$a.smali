.class final Lcom/amap/api/col/3l/ff$a;
.super Lcom/amap/api/col/3l/je;
.source "TraceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ff;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/trace/TraceLocation;",
            ">;"
        }
    .end annotation
.end field

.field private c:I

.field private d:I

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/trace/TraceLocation;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/lang/String;

.field private h:Lcom/amap/api/trace/TraceListener;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/ff;ILjava/util/List;ILcom/amap/api/trace/TraceListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/amap/api/trace/TraceLocation;",
            ">;I",
            "Lcom/amap/api/trace/TraceListener;",
            ")V"
        }
    .end annotation

    .line 528
    iput-object p1, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    .line 521
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/ff$a;->b:Ljava/util/List;

    .line 529
    iput p4, p0, Lcom/amap/api/col/3l/ff$a;->c:I

    .line 530
    iput p2, p0, Lcom/amap/api/col/3l/ff$a;->d:I

    .line 531
    iput-object p3, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    .line 532
    invoke-static {}, Lcom/amap/api/col/3l/dp;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ff$a;->g:Ljava/lang/String;

    .line 533
    iput-object p5, p0, Lcom/amap/api/col/3l/ff$a;->h:Lcom/amap/api/trace/TraceListener;

    return-void
.end method

.method private a()I
    .locals 9

    .line 620
    iget-object v0, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 623
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 624
    iget-object v2, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/trace/TraceLocation;

    if-eqz v3, :cond_1

    .line 628
    invoke-virtual {v3}, Lcom/amap/api/trace/TraceLocation;->getSpeed()F

    move-result v4

    float-to-double v4, v4

    const-wide v6, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v8, v4, v6

    if-gez v8, :cond_2

    .line 629
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 632
    :cond_2
    invoke-static {v0}, Lcom/amap/api/col/3l/ff$a;->a(Ljava/util/List;)I

    move-result v3

    add-int/2addr v1, v3

    .line 633
    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method private static a(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/trace/TraceLocation;",
            ">;)I"
        }
    .end annotation

    .line 641
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_0

    return v2

    .line 645
    :cond_0
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/trace/TraceLocation;

    sub-int/2addr v0, v1

    .line 646
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/trace/TraceLocation;

    if-eqz v3, :cond_2

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    if-eqz p0, :cond_2

    .line 651
    invoke-virtual {p0}, Lcom/amap/api/trace/TraceLocation;->getTime()J

    move-result-wide v0

    invoke-virtual {v3}, Lcom/amap/api/trace/TraceLocation;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v2, v0

    :cond_2
    :goto_0
    return v2
.end method


# virtual methods
.method public final runTask()V
    .locals 15

    .line 539
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v0}, Lcom/amap/api/col/3l/ff;->g(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/col/3l/ff$c;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ff$a;->h:Lcom/amap/api/trace/TraceListener;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ff$c;->a(Lcom/amap/api/trace/TraceListener;)V

    .line 541
    invoke-direct {p0}, Lcom/amap/api/col/3l/ff$a;->a()I

    move-result v0

    .line 542
    iget-object v1, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_5

    .line 548
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/ff$a;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/trace/TraceLocation;

    .line 549
    invoke-virtual {v3}, Lcom/amap/api/trace/TraceLocation;->copy()Lcom/amap/api/trace/TraceLocation;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 550
    invoke-virtual {v3}, Lcom/amap/api/trace/TraceLocation;->getLatitude()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double v8, v4, v6

    if-lez v8, :cond_1

    .line 551
    invoke-virtual {v3}, Lcom/amap/api/trace/TraceLocation;->getLongitude()D

    move-result-wide v4

    cmpl-double v8, v4, v6

    if-lez v8, :cond_1

    .line 552
    iget-object v4, p0, Lcom/amap/api/col/3l/ff$a;->b:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 556
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3l/ff$a;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    const/16 v3, 0x1f4

    .line 558
    div-int/2addr v1, v3

    .line 559
    invoke-static {}, Lcom/amap/api/col/3l/fg;->a()Lcom/amap/api/col/3l/fg;

    move-result-object v4

    iget-object v5, p0, Lcom/amap/api/col/3l/ff$a;->g:Ljava/lang/String;

    iget v6, p0, Lcom/amap/api/col/3l/ff$a;->d:I

    invoke-virtual {v4, v5, v6, v1, v0}, Lcom/amap/api/col/3l/fg;->a(Ljava/lang/String;III)V

    const/4 v0, 0x0

    const/16 v4, 0x1f4

    const/4 v11, 0x0

    :goto_1
    if-gt v11, v1, :cond_a

    if-ne v11, v1, :cond_3

    .line 564
    iget-object v4, p0, Lcom/amap/api/col/3l/ff$a;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    :cond_3
    move v12, v4

    .line 567
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v12, :cond_8

    .line 569
    iget-object v5, p0, Lcom/amap/api/col/3l/ff$a;->b:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/trace/TraceLocation;

    if-eqz v5, :cond_7

    .line 573
    iget v6, p0, Lcom/amap/api/col/3l/ff$a;->c:I

    const/4 v8, 0x1

    if-eq v6, v8, :cond_6

    .line 574
    iget v6, p0, Lcom/amap/api/col/3l/ff$a;->c:I

    const/4 v8, 0x3

    if-ne v6, v8, :cond_4

    .line 575
    iget-object v6, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v6}, Lcom/amap/api/col/3l/ff;->h(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/maps/CoordinateConverter;

    move-result-object v6

    sget-object v8, Lcom/amap/api/maps/CoordinateConverter$CoordType;->BAIDU:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {v6, v8}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    goto :goto_3

    .line 576
    :cond_4
    iget v6, p0, Lcom/amap/api/col/3l/ff$a;->c:I

    if-ne v6, v2, :cond_5

    .line 577
    iget-object v6, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v6}, Lcom/amap/api/col/3l/ff;->h(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/maps/CoordinateConverter;

    move-result-object v6

    sget-object v8, Lcom/amap/api/maps/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {v6, v8}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    .line 579
    :cond_5
    :goto_3
    new-instance v6, Lcom/amap/api/maps/model/LatLng;

    .line 580
    invoke-virtual {v5}, Lcom/amap/api/trace/TraceLocation;->getLatitude()D

    move-result-wide v8

    .line 581
    invoke-virtual {v5}, Lcom/amap/api/trace/TraceLocation;->getLongitude()D

    move-result-wide v13

    invoke-direct {v6, v8, v9, v13, v14}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 582
    iget-object v8, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v8}, Lcom/amap/api/col/3l/ff;->h(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/maps/CoordinateConverter;

    move-result-object v8

    invoke-virtual {v8, v6}, Lcom/amap/api/maps/CoordinateConverter;->coord(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CoordinateConverter;

    .line 583
    iget-object v6, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v6}, Lcom/amap/api/col/3l/ff;->h(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/maps/CoordinateConverter;

    move-result-object v6

    .line 584
    invoke-virtual {v6}, Lcom/amap/api/maps/CoordinateConverter;->convert()Lcom/amap/api/maps/model/LatLng;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 586
    iget-wide v8, v6, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-virtual {v5, v8, v9}, Lcom/amap/api/trace/TraceLocation;->setLatitude(D)V

    .line 587
    iget-wide v8, v6, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v5, v8, v9}, Lcom/amap/api/trace/TraceLocation;->setLongitude(D)V

    .line 590
    :cond_6
    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 592
    :cond_8
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, v2, :cond_9

    .line 593
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    if-gt v4, v3, :cond_9

    .line 597
    new-instance v13, Lcom/amap/api/col/3l/fe;

    iget-object v4, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v4}, Lcom/amap/api/col/3l/ff;->i(Lcom/amap/api/col/3l/ff;)Landroid/content/Context;

    move-result-object v5

    iget-object v4, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v4}, Lcom/amap/api/col/3l/ff;->g(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/col/3l/ff$c;

    move-result-object v6

    iget-object v8, p0, Lcom/amap/api/col/3l/ff$a;->g:Ljava/lang/String;

    iget v9, p0, Lcom/amap/api/col/3l/ff$a;->d:I

    move-object v4, v13

    move v10, v11

    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3l/fe;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/util/List;Ljava/lang/String;II)V

    .line 599
    iget-object v4, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v4}, Lcom/amap/api/col/3l/ff;->j(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/col/3l/jd;

    move-result-object v4

    new-instance v5, Lcom/amap/api/col/3l/ff$a$1;

    invoke-direct {v5, p0, v13}, Lcom/amap/api/col/3l/ff$a$1;-><init>(Lcom/amap/api/col/3l/ff$a;Lcom/amap/api/col/3l/fe;)V

    invoke-virtual {v4, v5}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v11, v11, 0x1

    const-wide/16 v4, 0x32

    .line 607
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catch_0
    move-exception v4

    .line 609
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_9
    :goto_4
    move v4, v12

    goto/16 :goto_1

    :cond_a
    return-void

    .line 543
    :cond_b
    :goto_5
    invoke-static {}, Lcom/amap/api/col/3l/fg;->a()Lcom/amap/api/col/3l/fg;

    iget-object v0, p0, Lcom/amap/api/col/3l/ff$a;->a:Lcom/amap/api/col/3l/ff;

    invoke-static {v0}, Lcom/amap/api/col/3l/ff;->g(Lcom/amap/api/col/3l/ff;)Lcom/amap/api/col/3l/ff$c;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/ff$a;->d:I

    const-string v2, "\u8f68\u8ff9\u70b9\u592a\u5c11\u6216\u8ddd\u79bb\u592a\u8fd1,\u8f68\u8ff9\u7ea0\u504f\u5931\u8d25"

    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/fg;->a(Landroid/os/Handler;ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 614
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
