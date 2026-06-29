.class public final Lcom/autonavi/aps/amapapi/restruct/i;
.super Ljava/lang/Object;
.source "WifiManagerWrapper.java"


# static fields
.field public static A:J

.field static d:J

.field static e:J

.field static f:J

.field public static g:J

.field static h:J

.field public static w:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static x:J

.field static y:I


# instance fields
.field volatile B:Z

.field private volatile C:Landroid/net/wifi/WifiInfo;

.field private D:J

.field private E:Lcom/autonavi/aps/amapapi/c;

.field a:Landroid/net/wifi/WifiManager;

.field b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation
.end field

.field i:Landroid/content/Context;

.field j:Z

.field k:Ljava/lang/StringBuilder;

.field l:Z

.field m:Z

.field n:Z

.field o:Ljava/lang/String;

.field p:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation
.end field

.field public q:Z

.field public r:Z

.field public s:Z

.field t:Lcom/autonavi/aps/amapapi/restruct/h;

.field u:Ljava/lang/String;

.field v:J

.field z:Landroid/net/ConnectivityManager;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 115
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x24

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/autonavi/aps/amapapi/restruct/i;->w:Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    .line 116
    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->x:J

    const/4 v2, 0x0

    .line 316
    sput v2, Lcom/autonavi/aps/amapapi/restruct/i;->y:I

    .line 827
    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->A:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/wifi/WifiManager;Landroid/os/Handler;)V
    .locals 4

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->j:Z

    const/4 v1, 0x0

    .line 66
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    .line 74
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->l:Z

    .line 78
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->m:Z

    .line 83
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->n:Z

    .line 87
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    .line 93
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->o:Ljava/lang/String;

    .line 94
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    .line 95
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->q:Z

    .line 99
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->r:Z

    .line 103
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    const-string v2, ""

    .line 106
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 107
    iput-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->v:J

    .line 415
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->z:Landroid/net/ConnectivityManager;

    const-wide/16 v1, 0x7530

    .line 732
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->D:J

    .line 852
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->B:Z

    .line 109
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    .line 110
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    .line 111
    new-instance p2, Lcom/autonavi/aps/amapapi/restruct/h;

    const-string v0, "wifiAgee"

    invoke-direct {p2, p1, v0, p3}, Lcom/autonavi/aps/amapapi/restruct/h;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->t:Lcom/autonavi/aps/amapapi/restruct/h;

    .line 112
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/restruct/h;->a()V

    return-void
.end method

.method private A()V
    .locals 2

    .line 956
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 957
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->r:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private B()Z
    .locals 9

    .line 969
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->v()Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->q:Z

    .line 970
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->A()V

    .line 971
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->q:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    :goto_0
    const/4 v1, 0x0

    goto :goto_1

    .line 973
    :cond_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->l:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 975
    :cond_1
    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->f:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_2

    goto :goto_1

    .line 977
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    sget-wide v5, Lcom/autonavi/aps/amapapi/restruct/i;->f:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1324

    cmp-long v0, v3, v5

    if-gez v0, :cond_3

    goto :goto_0

    .line 983
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    sget-wide v7, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x5dc

    cmp-long v0, v3, v7

    if-gez v0, :cond_4

    goto :goto_0

    .line 991
    :cond_4
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    sget-wide v7, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v2, v7

    cmp-long v0, v2, v5

    :goto_1
    return v1
.end method

.method private static a(I)Z
    .locals 3

    const/16 v0, 0x14

    .line 935
    :try_start_0
    invoke-static {p0, v0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v1, "Aps"

    const-string v2, "wifiSigFine"

    .line 937
    invoke-static {p0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    if-lez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/net/wifi/WifiInfo;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    .line 543
    :cond_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 545
    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static b()J
    .locals 4

    .line 272
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->x:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private d(Z)V
    .locals 5

    .line 572
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_d

    .line 573
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 579
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 580
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->g()V

    .line 585
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    if-nez v0, :cond_2

    .line 586
    new-instance v0, Ljava/util/TreeMap;

    .line 587
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    .line 589
    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->clear()V

    .line 591
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    .line 593
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    :catchall_0
    :cond_3
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x0

    .line 600
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->v:J

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_b

    .line 602
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/ks;

    .line 603
    iget-boolean v3, v2, Lcom/amap/api/col/3l/ks;->h:Z

    if-eqz v3, :cond_4

    .line 604
    iget-wide v3, v2, Lcom/amap/api/col/3l/ks;->f:J

    iput-wide v3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->v:J

    :cond_4
    if-eqz v2, :cond_5

    .line 606
    iget-wide v3, v2, Lcom/amap/api/col/3l/ks;->a:J

    invoke-static {v3, v4}, Lcom/amap/api/col/3l/ks;->a(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_5
    const-string v3, ""

    :goto_1
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/16 v3, 0x14

    if-le v0, v3, :cond_6

    .line 609
    iget v3, v2, Lcom/amap/api/col/3l/ks;->c:I

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/restruct/i;->a(I)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 613
    :cond_6
    iget-boolean v3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    if-eqz v3, :cond_7

    if-eqz p1, :cond_7

    .line 614
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 616
    :cond_7
    iget-object v3, v2, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 617
    iget-object v3, v2, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    const-string v4, "<unknown ssid>"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 618
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    goto :goto_2

    :cond_8
    const-string v3, "unkwn"

    .line 621
    iput-object v3, v2, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    .line 624
    :cond_9
    :goto_2
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    iget v4, v2, Lcom/amap/api/col/3l/ks;->c:I

    mul-int/lit8 v4, v4, 0x19

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 626
    :cond_b
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 627
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3l/ks;

    .line 628
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 630
    :cond_c
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->p:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->clear()V

    :cond_d
    :goto_4
    return-void
.end method

.method public static p()Ljava/lang/String;
    .locals 4

    .line 1077
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private r()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF"

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 200
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "gst_n_aws"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v2, "OPENSDK_WMW"

    const-string v3, "gsr_n_aws"

    invoke-static {v0, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    .line 203
    :goto_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x11

    if-lt v2, v3, :cond_3

    .line 204
    new-instance v2, Ljava/util/HashMap;

    const/16 v4, 0x24

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    if-eqz v0, :cond_1

    .line 206
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 207
    iget-object v6, v5, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iget-wide v7, v5, Landroid/net/wifi/ScanResult;->timestamp:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 210
    :cond_1
    sget-object v4, Lcom/autonavi/aps/amapapi/restruct/i;->w:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    sget-object v4, Lcom/autonavi/aps/amapapi/restruct/i;->w:Ljava/util/HashMap;

    .line 211
    invoke-virtual {v4, v2}, Ljava/util/HashMap;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 212
    :cond_2
    sput-object v2, Lcom/autonavi/aps/amapapi/restruct/i;->w:Ljava/util/HashMap;

    .line 213
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/restruct/i;->x:J

    goto :goto_2

    .line 216
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/restruct/i;->x:J

    .line 218
    :cond_4
    :goto_2
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->o:Ljava/lang/String;

    .line 219
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v4, ""

    .line 220
    iput-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    .line 221
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->m()Landroid/net/wifi/WifiInfo;

    move-result-object v4

    iput-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    .line 223
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 224
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    :cond_5
    if-eqz v0, :cond_8

    .line 226
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_8

    .line 227
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v4, :cond_8

    .line 228
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    .line 229
    iget-object v8, v7, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 231
    iget-object v9, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    iget-object v9, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/4 v8, 0x1

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    .line 234
    :goto_4
    new-instance v9, Lcom/amap/api/col/3l/ks;

    invoke-direct {v9, v8}, Lcom/amap/api/col/3l/ks;-><init>(Z)V

    .line 235
    iget-object v8, v7, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iput-object v8, v9, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    .line 236
    iget v8, v7, Landroid/net/wifi/ScanResult;->frequency:I

    iput v8, v9, Lcom/amap/api/col/3l/ks;->d:I

    .line 237
    iget-wide v10, v7, Landroid/net/wifi/ScanResult;->timestamp:J

    iput-wide v10, v9, Lcom/amap/api/col/3l/ks;->e:J

    .line 238
    iget-object v8, v7, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v8}, Lcom/amap/api/col/3l/ks;->a(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v9, Lcom/amap/api/col/3l/ks;->a:J

    .line 239
    iget v8, v7, Landroid/net/wifi/ScanResult;->level:I

    int-to-short v8, v8

    iput v8, v9, Lcom/amap/api/col/3l/ks;->c:I

    .line 241
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v8, v3, :cond_7

    .line 242
    iget-wide v7, v7, Landroid/net/wifi/ScanResult;->timestamp:J

    const-wide/16 v10, 0x3e8

    div-long/2addr v7, v10

    .line 243
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sub-long/2addr v12, v7

    div-long/2addr v12, v10

    long-to-int v7, v12

    int-to-short v7, v7

    iput-short v7, v9, Lcom/amap/api/col/3l/ks;->g:S

    .line 244
    iget-short v7, v9, Lcom/amap/api/col/3l/ks;->g:S

    if-gez v7, :cond_7

    .line 245
    iput-short v5, v9, Lcom/amap/api/col/3l/ks;->g:S

    .line 248
    :cond_7
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v7

    iput-wide v7, v9, Lcom/amap/api/col/3l/ks;->f:J

    .line 249
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 252
    :cond_8
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->t:Lcom/autonavi/aps/amapapi/restruct/h;

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/restruct/h;->a(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    .line 260
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->o:Ljava/lang/String;

    const-string v2, "WifiManagerWrapper"

    const-string v3, "getScanResults"

    .line 261
    invoke-static {v0, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :catch_0
    move-exception v0

    .line 255
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->o:Ljava/lang/String;

    :cond_9
    :goto_5
    return-object v1
.end method

.method private s()I
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x4

    return v0
.end method

.method private t()Z
    .locals 11

    .line 328
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->d:J

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    const-wide/16 v3, 0x1324

    cmp-long v5, v0, v3

    if-gez v5, :cond_0

    return v2

    .line 337
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->u()Z

    move-result v3

    if-eqz v3, :cond_1

    const-wide/16 v3, 0x26ac

    cmp-long v5, v0, v3

    if-gez v5, :cond_1

    return v2

    .line 342
    :cond_1
    sget v3, Lcom/autonavi/aps/amapapi/restruct/i;->y:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_4

    .line 349
    iget-wide v5, p0, Lcom/autonavi/aps/amapapi/restruct/i;->D:J

    const-wide/16 v7, 0x7530

    cmp-long v3, v5, v7

    if-eqz v3, :cond_2

    goto :goto_0

    .line 353
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->o()J

    move-result-wide v5

    const-wide/16 v9, -0x1

    cmp-long v3, v5, v9

    if-eqz v3, :cond_3

    .line 354
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->o()J

    move-result-wide v5

    goto :goto_0

    :cond_3
    move-wide v5, v7

    .line 363
    :goto_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt v3, v7, :cond_4

    cmp-long v3, v0, v5

    if-gez v3, :cond_4

    return v2

    .line 369
    :cond_4
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_7

    .line 374
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->d:J

    .line 375
    sget v0, Lcom/autonavi/aps/amapapi/restruct/i;->y:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_5

    add-int/2addr v0, v4

    .line 376
    sput v0, Lcom/autonavi/aps/amapapi/restruct/i;->y:I

    .line 379
    :cond_5
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    const-string v1, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 380
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->startScan()Z

    move-result v0

    return v0

    .line 382
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "n_cws"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v1, "OPENSDK_WMW"

    const-string v3, "wfs_n_cws"

    invoke-static {v0, v1, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return v2
.end method

.method private u()Z
    .locals 2

    .line 424
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->z:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 425
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->z:Landroid/net/ConnectivityManager;

    .line 427
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->z:Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/ConnectivityManager;)Z

    move-result v0

    return v0
.end method

.method private v()Z
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 443
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->g(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private w()V
    .locals 8

    .line 698
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->B()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 699
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    const/16 v2, 0x14

    .line 703
    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->e:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x2710

    cmp-long v7, v3, v5

    if-ltz v7, :cond_0

    .line 704
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 705
    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sput-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->h:J

    .line 707
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->x()V

    .line 709
    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->e:J

    sub-long/2addr v0, v3

    cmp-long v3, v0, v5

    if-ltz v3, :cond_1

    :goto_0
    if-lez v2, :cond_1

    .line 711
    sget-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->h:J

    cmp-long v5, v0, v3

    if-nez v5, :cond_1

    const-wide/16 v0, 0x96

    .line 713
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private x()V
    .locals 3

    .line 786
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->B()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 788
    :try_start_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 793
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->f:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "WifiManager"

    const-string v2, "wifiScan"

    .line 796
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private y()V
    .locals 5

    .line 806
    sget-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->h:J

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const/4 v0, 0x0

    .line 809
    :try_start_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->r()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "WifiManager"

    const-string v3, "updateScanResult"

    .line 811
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    :goto_0
    sget-wide v1, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sput-wide v1, Lcom/autonavi/aps/amapapi/restruct/i;->h:J

    if-eqz v0, :cond_0

    .line 815
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 816
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 818
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method private z()V
    .locals 4

    .line 860
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 865
    :try_start_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->s()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "OPENSDK_WMW"

    const-string v3, "cwsc"

    .line 867
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x4

    .line 870
    :goto_0
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    if-nez v2, :cond_1

    .line 871
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    :cond_1
    if-eqz v1, :cond_2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    if-eq v1, v0, :cond_2

    goto :goto_1

    .line 879
    :cond_2
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->g()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation

    .line 118
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    if-nez v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->c:Ljava/util/ArrayList;

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 122
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/restruct/i;->b(Z)V

    .line 147
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final a(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    .line 825
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->E:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method

.method public final a(Z)V
    .locals 8

    .line 457
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    .line 463
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->n()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->n:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    if-nez p1, :cond_1

    goto :goto_0

    .line 488
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result p1

    const/16 v1, 0x11

    if-gt p1, v1, :cond_2

    return-void

    .line 495
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "android.provider.Settings$Global"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "wifi_scan_always_enabled"

    const/4 v5, 0x1

    aput-object v4, v2, v5

    new-array v6, v1, [Ljava/lang/Class;

    .line 502
    const-class v7, Landroid/content/ContentResolver;

    aput-object v7, v6, v3

    .line 503
    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v5

    :try_start_0
    const-string v7, "getInt"

    .line 508
    invoke-static {v0, v7, v2, v6}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    .line 509
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x3

    new-array v6, v2, [Ljava/lang/Object;

    aput-object p1, v6, v3

    aput-object v4, v6, v5

    .line 514
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v6, v1

    new-array p1, v2, [Ljava/lang/Class;

    .line 516
    const-class v2, Landroid/content/ContentResolver;

    aput-object v2, p1, v3

    .line 517
    const-class v2, Ljava/lang/String;

    aput-object v2, p1, v5

    .line 518
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, p1, v1

    const-string v1, "putInt"

    .line 519
    invoke-static {v0, v1, v6, p1}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;[Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "WifiManagerWrapper"

    const-string v1, "enableWifiAlwaysScan"

    .line 525
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public final a(ZZZJ)V
    .locals 0

    .line 761
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->l:Z

    .line 762
    iput-boolean p2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->m:Z

    .line 763
    iput-boolean p3, p0, Lcom/autonavi/aps/amapapi/restruct/i;->n:Z

    const-wide/16 p1, 0x2710

    cmp-long p3, p4, p1

    if-gez p3, :cond_0

    .line 765
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->D:J

    return-void

    .line 767
    :cond_0
    iput-wide p4, p0, Lcom/autonavi/aps/amapapi/restruct/i;->D:J

    return-void
.end method

.method public final a(Landroid/net/ConnectivityManager;)Z
    .locals 3

    const/4 v0, 0x0

    .line 403
    :try_start_0
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    .line 404
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/net/NetworkInfo;)I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 405
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->c()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "WifiManagerWrapper"

    const-string v2, "wifiAccess"

    .line 410
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v0
.end method

.method public final b(Z)V
    .locals 5

    if-eqz p1, :cond_0

    .line 648
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->w()V

    goto :goto_0

    .line 650
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->x()V

    .line 656
    :goto_0
    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->B:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 657
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->B:Z

    .line 658
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->z()V

    .line 661
    :cond_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->y()V

    .line 662
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    sget-wide v3, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x4e20

    cmp-long p1, v1, v3

    if-lez p1, :cond_2

    .line 663
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 665
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    sput-wide v1, Lcom/autonavi/aps/amapapi/restruct/i;->e:J

    .line 667
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 668
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    sput-wide v1, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    .line 669
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->r()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 671
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v0, 0x1

    .line 676
    :cond_3
    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/restruct/i;->d(Z)V

    return-void
.end method

.method public final c()Landroid/net/wifi/WifiInfo;
    .locals 3

    const-string v0, "gci_n_aws"

    .line 283
    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-eqz v1, :cond_1

    .line 284
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->i:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF"

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 285
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    return-object v0

    .line 287
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v2, "OPENSDK_WMW"

    invoke-static {v1, v2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "WifiManagerWrapper"

    const-string v2, "getConnectionInfo"

    .line 291
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c(Z)V
    .locals 1

    .line 1071
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->g()V

    .line 1072
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1073
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->t:Lcom/autonavi/aps/amapapi/restruct/h;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/h;->a(Z)V

    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->o:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 638
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 639
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 640
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_1
    return-object v0
.end method

.method public final f()V
    .locals 3

    const/4 v0, 0x1

    .line 681
    :try_start_0
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    .line 682
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->r()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 684
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 685
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 687
    :cond_0
    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/restruct/i;->d(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final g()V
    .locals 1

    const/4 v0, 0x0

    .line 777
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    .line 778
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final h()V
    .locals 2

    .line 829
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->A:J

    .line 830
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->E:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 831
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->b()V

    :cond_0
    return-void
.end method

.method public final i()V
    .locals 5

    .line 839
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    return-void

    .line 842
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1324

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 843
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    sput-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->g:J

    :cond_1
    return-void
.end method

.method public final j()V
    .locals 1

    .line 901
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->a:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 904
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->B:Z

    return-void
.end method

.method public final k()Z
    .locals 1

    .line 947
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->q:Z

    return v0
.end method

.method public final l()Z
    .locals 1

    .line 951
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->r:Z

    return v0
.end method

.method public final m()Landroid/net/wifi/WifiInfo;
    .locals 1

    .line 1005
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/i;->c()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    .line 1006
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->C:Landroid/net/wifi/WifiInfo;

    return-object v0
.end method

.method public final n()Z
    .locals 1

    .line 1013
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->j:Z

    return v0
.end method

.method public final o()Ljava/lang/String;
    .locals 12

    .line 1023
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1024
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x2bc

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1026
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1031
    :goto_0
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->j:Z

    .line 1035
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x1

    if-ge v2, v0, :cond_3

    .line 1036
    iget-object v6, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/col/3l/ks;

    iget-wide v6, v6, Lcom/amap/api/col/3l/ks;->a:J

    invoke-static {v6, v7}, Lcom/amap/api/col/3l/ks;->a(J)Ljava/lang/String;

    move-result-object v6

    .line 1037
    iget-boolean v7, p0, Lcom/autonavi/aps/amapapi/restruct/i;->m:Z

    if-nez v7, :cond_1

    .line 1038
    iget-object v7, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/amap/api/col/3l/ks;

    iget-object v7, v7, Lcom/amap/api/col/3l/ks;->b:Ljava/lang/String;

    const-string v8, "<unknown ssid>"

    .line 1039
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const/4 v3, 0x1

    .line 1044
    :cond_1
    iget-object v7, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    iget-object v7, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v4, "access"

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    const-string v7, "nb"

    move-object v11, v7

    move v7, v4

    move-object v4, v11

    .line 1048
    :goto_2
    iget-object v8, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v6, v10, v1

    aput-object v4, v10, v5

    const-string v4, "#%s,%s"

    invoke-static {v9, v4, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    move v4, v7

    goto :goto_1

    .line 1053
    :cond_3
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_4

    const/4 v3, 0x1

    .line 1058
    :cond_4
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->m:Z

    if-nez v0, :cond_5

    if-nez v3, :cond_5

    .line 1060
    iput-boolean v5, p0, Lcom/autonavi/aps/amapapi/restruct/i;->j:Z

    :cond_5
    if-nez v4, :cond_6

    .line 1063
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1064
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/i;->u:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1065
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    const-string v1, ",access"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1067
    :cond_6
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->k:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final q()J
    .locals 2

    .line 1081
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/i;->v:J

    return-wide v0
.end method
