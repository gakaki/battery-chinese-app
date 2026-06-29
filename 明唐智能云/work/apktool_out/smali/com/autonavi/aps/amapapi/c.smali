.class public final Lcom/autonavi/aps/amapapi/c;
.super Ljava/lang/Object;
.source "CollectionManager.java"

# interfaces
.implements Lcom/amap/api/col/3l/ky;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/aps/amapapi/c$b;,
        Lcom/autonavi/aps/amapapi/c$a;
    }
.end annotation


# static fields
.field private static k:J


# instance fields
.field a:Landroid/content/Context;

.field b:Lcom/autonavi/aps/amapapi/restruct/i;

.field c:Lcom/autonavi/aps/amapapi/restruct/e;

.field d:Lcom/amap/api/col/3l/ki;

.field e:Lcom/amap/api/col/3l/ig;

.field private f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/jo;",
            ">;"
        }
    .end annotation
.end field

.field private g:Landroid/os/Handler;

.field private h:Landroid/location/LocationManager;

.field private i:Lcom/autonavi/aps/amapapi/c$a;

.field private volatile j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 10

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 57
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    .line 64
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 69
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    .line 85
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 86
    new-instance v2, Lcom/amap/api/col/3l/ig;

    invoke-direct {v2}, Lcom/amap/api/col/3l/ig;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    .line 87
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    sget-object v3, Lcom/amap/api/col/3l/gw;->k:Ljava/lang/String;

    const/16 v4, 0x64

    const v5, 0xfa000

    const-string v6, "0"

    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/3l/in;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Ljava/lang/String;IILjava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    new-instance v1, Lcom/amap/api/col/3l/iz;

    sget v2, Lcom/autonavi/aps/amapapi/utils/a;->g:I

    new-instance v9, Lcom/amap/api/col/3l/ix;

    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->e:Z

    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->f:I

    mul-int/lit8 v7, v6, 0xa

    const-string v8, "carrierLocKey"

    move-object v3, v9

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3l/ix;-><init>(Landroid/content/Context;ZIILjava/lang/String;)V

    const-string v3, "kKey"

    invoke-direct {v1, p1, v2, v3, v9}, Lcom/amap/api/col/3l/iz;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/amap/api/col/3l/ja;)V

    iput-object v1, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    .line 97
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    new-instance v0, Lcom/amap/api/col/3l/hm;

    invoke-direct {v0}, Lcom/amap/api/col/3l/hm;-><init>()V

    iput-object v0, p1, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    return-void
.end method

.method private static a([B)I
    .locals 2

    const/4 v0, 0x3

    .line 810
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x0

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method static synthetic a(J)J
    .locals 0

    .line 53
    sput-wide p0, Lcom/autonavi/aps/amapapi/c;->k:J

    return-wide p0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/ht;Lcom/amap/api/col/3l/ig;Ljava/util/List;[B)Ljava/util/List;
    .locals 0

    .line 53
    invoke-static {p0, p1, p2, p3}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/amap/api/col/3l/ht;Lcom/amap/api/col/3l/ig;Ljava/util/List;[B)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/ht;Ljava/util/List;)V
    .locals 0

    .line 53
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/amap/api/col/3l/ht;Ljava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/c;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    return p0
.end method

.method private static a(I)[B
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "AES"

    .line 792
    invoke-static {v1}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 796
    :cond_0
    invoke-virtual {v1, p0}, Ljavax/crypto/KeyGenerator;->init(I)V

    .line 798
    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0

    .line 799
    invoke-interface {p0}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method static synthetic b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    return-object p0
.end method

.method private static b(Lcom/amap/api/col/3l/ht;Lcom/amap/api/col/3l/ig;Ljava/util/List;[B)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3l/ht;",
            "Lcom/amap/api/col/3l/ig;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[B)",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/jo;",
            ">;"
        }
    .end annotation

    .line 630
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 632
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3l/ht;->b()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 634
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 636
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v1

    .line 641
    :cond_0
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v2, :cond_f

    aget-object v6, v0, v4

    const-string v7, ".0"

    .line 642
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    if-eqz v7, :cond_c

    const/4 v7, 0x0

    :try_start_1
    const-string v8, "\\."

    .line 648
    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 649
    aget-object v6, v6, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move-object/from16 v8, p0

    .line 650
    :try_start_2
    invoke-virtual {v8, v6}, Lcom/amap/api/col/3l/ht;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/ht$b;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    if-nez v9, :cond_1

    if-eqz v9, :cond_d

    .line 703
    :goto_1
    :try_start_3
    invoke-virtual {v9}, Lcom/amap/api/col/3l/ht$b;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_c

    goto/16 :goto_c

    .line 654
    :cond_1
    :try_start_4
    invoke-virtual {v9}, Lcom/amap/api/col/3l/ht$b;->a()Ljava/io/InputStream;

    move-result-object v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    if-nez v7, :cond_3

    if-eqz v7, :cond_2

    .line 695
    :try_start_5
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :cond_2
    :goto_2
    if-eqz v9, :cond_d

    goto :goto_1

    :cond_3
    const/4 v10, 0x2

    :try_start_6
    new-array v11, v10, [B

    .line 660
    invoke-virtual {v7, v11}, Ljava/io/InputStream;->read([B)I

    .line 661
    invoke-static {v11}, Lcom/autonavi/aps/amapapi/utils/i;->b([B)I

    move-result v11

    if-eqz v11, :cond_9

    const v12, 0xffff

    if-le v11, v12, :cond_4

    goto/16 :goto_8

    .line 666
    :cond_4
    new-array v11, v11, [B

    .line 667
    invoke-virtual {v7, v11}, Ljava/io/InputStream;->read([B)I

    new-array v10, v10, [B

    const/4 v12, 0x0

    .line 670
    :goto_3
    invoke-virtual {v7, v10}, Ljava/io/InputStream;->read([B)I

    move-result v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-ltz v13, :cond_5

    .line 671
    :try_start_7
    invoke-static {v10}, Lcom/autonavi/aps/amapapi/utils/i;->b([B)I

    move-result v13

    .line 673
    new-array v13, v13, [B

    .line 674
    invoke-virtual {v7, v13}, Ljava/io/InputStream;->read([B)I

    .line 675
    invoke-static {}, Lcom/amap/api/col/3l/fv;->c()[B

    move-result-object v14

    invoke-static {v11, v13, v14}, Lcom/amap/api/col/3l/fn;->a([B[B[B)[B

    move-result-object v13

    .line 676
    array-length v14, v13

    add-int/2addr v12, v14

    const/4 v14, 0x4

    new-array v14, v14, [B

    .line 678
    invoke-virtual {v7, v14}, Ljava/io/InputStream;->read([B)I

    .line 679
    invoke-static {v14}, Lcom/autonavi/aps/amapapi/c;->a([B)I

    move-result v14

    .line 681
    new-instance v15, Lcom/amap/api/col/3l/jo;

    .line 682
    invoke-static {v13}, Lcom/amap/api/col/3l/fv;->b([B)[B

    move-result-object v13

    invoke-static {}, Lcom/amap/api/col/3l/fv;->c()[B

    move-result-object v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    :try_start_8
    invoke-static {v0, v13, v3}, Lcom/amap/api/col/3l/fn;->b([B[B[B)[B

    move-result-object v3

    invoke-direct {v15, v14, v3}, Lcom/amap/api/col/3l/jo;-><init>(I[B)V

    .line 683
    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    move-object/from16 v0, v16

    const/4 v3, 0x0

    goto :goto_3

    :catchall_1
    move-object/from16 v16, v0

    move-object/from16 v0, p3

    :catchall_2
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    goto :goto_a

    :cond_5
    move-object/from16 v16, v0

    move-object/from16 v0, p3

    add-int/2addr v5, v12

    move-object/from16 v3, p2

    .line 686
    :try_start_9
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object/from16 v6, p1

    .line 687
    :try_start_a
    iget-object v10, v6, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    invoke-virtual {v10}, Lcom/amap/api/col/3l/ja;->a()I

    move-result v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    if-le v5, v10, :cond_7

    if-eqz v7, :cond_6

    .line 695
    :try_start_b
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_4

    :catchall_3
    nop

    :cond_6
    :goto_4
    if-eqz v9, :cond_f

    .line 703
    :goto_5
    :try_start_c
    invoke-virtual {v9}, Lcom/amap/api/col/3l/ht$b;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_e

    goto :goto_e

    :cond_7
    if-eqz v7, :cond_8

    .line 695
    :try_start_d
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    goto :goto_6

    :catchall_4
    nop

    :cond_8
    :goto_6
    if-eqz v9, :cond_e

    .line 703
    :goto_7
    :try_start_e
    invoke-virtual {v9}, Lcom/amap/api/col/3l/ht$b;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_d

    goto :goto_d

    :catchall_5
    move-object/from16 v6, p1

    goto :goto_a

    :cond_9
    :goto_8
    if-eqz v7, :cond_a

    .line 695
    :try_start_f
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_9

    :catchall_6
    nop

    :cond_a
    :goto_9
    if-eqz v9, :cond_f

    goto :goto_5

    :catchall_7
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    goto :goto_a

    :catchall_8
    move-object/from16 v8, p0

    :catchall_9
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    move-object v9, v7

    :catchall_a
    :goto_a
    if-eqz v7, :cond_b

    :try_start_10
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    goto :goto_b

    :catchall_b
    nop

    :cond_b
    :goto_b
    if-eqz v9, :cond_e

    goto :goto_7

    :cond_c
    move-object/from16 v8, p0

    :catchall_c
    :cond_d
    :goto_c
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    :catchall_d
    :cond_e
    :goto_d
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v16

    const/4 v3, 0x0

    goto/16 :goto_0

    :catchall_e
    :cond_f
    :goto_e
    return-object v1

    :catchall_f
    move-exception v0

    const-string v2, "aps"

    const-string v3, "upc"

    .line 719
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    return-object v1
.end method

.method private static b(Lcom/amap/api/col/3l/ht;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3l/ht;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 589
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 590
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ht;->c(Ljava/lang/String;)Z

    goto :goto_0

    .line 592
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "aps"

    const-string v0, "dlo"

    .line 594
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static b(I)[B
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [B

    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    return-object v0
.end method

.method static synthetic c(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c;->g()V

    return-void
.end method

.method private static c(I)[B
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    const v1, 0xff00

    and-int/2addr p0, v1

    shr-int/lit8 p0, p0, 0x8

    int-to-byte p0, p0

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    return-object v0
.end method

.method static synthetic f()[B
    .locals 1

    const/16 v0, 0x80

    .line 53
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->a(I)[B

    move-result-object v0

    return-object v0
.end method

.method private g()V
    .locals 7

    .line 533
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 540
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 541
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 542
    :try_start_1
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 543
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 544
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 545
    :try_start_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x100

    .line 546
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/c;->a(I)[B

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 550
    :cond_2
    array-length v3, v2

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/c;->c(I)[B

    move-result-object v3

    .line 552
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 553
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 554
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3l/jo;

    .line 555
    invoke-virtual {v3}, Lcom/amap/api/col/3l/jo;->b()[B

    move-result-object v4

    .line 558
    array-length v5, v4

    const/16 v6, 0xa

    if-lt v5, v6, :cond_3

    array-length v5, v4

    const v6, 0xffff

    if-gt v5, v6, :cond_3

    .line 562
    invoke-static {}, Lcom/amap/api/col/3l/fv;->c()[B

    move-result-object v5

    .line 561
    invoke-static {v2, v4, v5}, Lcom/amap/api/col/3l/fn;->b([B[B[B)[B

    move-result-object v4

    .line 563
    array-length v5, v4

    invoke-static {v5}, Lcom/autonavi/aps/amapapi/c;->c(I)[B

    move-result-object v5

    .line 565
    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 566
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 567
    invoke-virtual {v3}, Lcom/amap/api/col/3l/jo;->a()I

    move-result v3

    .line 568
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/c;->b(I)[B

    move-result-object v3

    .line 569
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_0

    .line 571
    :cond_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 572
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/ih;->a(Ljava/lang/String;[BLcom/amap/api/col/3l/ig;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v0

    .line 544
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_5
    :goto_1
    return-void

    :catchall_1
    move-exception v0

    const-string v1, "clm"

    const-string v2, "wtD"

    .line 581
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/kw;)Lcom/amap/api/col/3l/kx;
    .locals 2

    .line 728
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/b;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/b;-><init>()V

    .line 729
    iget-object v1, p1, Lcom/amap/api/col/3l/kw;->b:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/trans/b;->a(Ljava/util/Map;)V

    .line 730
    iget-object v1, p1, Lcom/amap/api/col/3l/kw;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/trans/b;->a(Ljava/lang/String;)V

    .line 731
    iget-object p1, p1, Lcom/amap/api/col/3l/kw;->d:[B

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/trans/b;->a([B)V

    .line 733
    invoke-static {}, Lcom/amap/api/col/3l/hw;->a()Lcom/amap/api/col/3l/hw;

    invoke-static {v0}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p1

    .line 735
    new-instance v0, Lcom/amap/api/col/3l/kx;

    invoke-direct {v0}, Lcom/amap/api/col/3l/kx;-><init>()V

    .line 736
    iget-object v1, p1, Lcom/amap/api/col/3l/ie;->a:[B

    iput-object v1, v0, Lcom/amap/api/col/3l/kx;->c:[B

    .line 737
    iget-object p1, p1, Lcom/amap/api/col/3l/ie;->b:Ljava/util/Map;

    iput-object p1, v0, Lcom/amap/api/col/3l/kx;->b:Ljava/util/Map;

    const/16 p1, 0xc8

    .line 738
    iput p1, v0, Lcom/amap/api/col/3l/kx;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method final a()V
    .locals 3

    .line 152
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 157
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz v0, :cond_2

    .line 161
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c$a;->a()V

    .line 163
    :cond_2
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    if-eqz v0, :cond_3

    .line 164
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c;->g()V

    .line 165
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Lcom/autonavi/aps/amapapi/c;)V

    .line 166
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/c;)V

    .line 167
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 168
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 169
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "clm"

    const-string v2, "stc"

    .line 175
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/location/Location;)V
    .locals 2

    .line 519
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 520
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    new-instance v1, Lcom/autonavi/aps/amapapi/c$b;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;Landroid/location/Location;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "cl"

    const-string v1, "olcc"

    .line 524
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/i;Landroid/os/Handler;)V
    .locals 6

    .line 186
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_7

    if-eqz p2, :cond_7

    if-nez p3, :cond_1

    goto/16 :goto_0

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 198
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    .line 199
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 200
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 201
    invoke-virtual {p2, p0}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Lcom/autonavi/aps/amapapi/c;)V

    .line 202
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {p1, p0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/c;)V

    .line 203
    iput-object p3, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    .line 205
    :try_start_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-nez p1, :cond_3

    if-eqz p3, :cond_3

    .line 206
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    const-string p2, "location"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    .line 208
    :cond_3
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-nez p1, :cond_4

    .line 209
    new-instance p1, Lcom/autonavi/aps/amapapi/c$a;

    invoke-direct {p1, p0}, Lcom/autonavi/aps/amapapi/c$a;-><init>(Lcom/autonavi/aps/amapapi/c;)V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    .line 211
    :cond_4
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    invoke-virtual {p1, p0}, Lcom/autonavi/aps/amapapi/c$a;->a(Lcom/autonavi/aps/amapapi/c;)V

    .line 212
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-eqz p1, :cond_5

    .line 213
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    const-string v1, "passive"

    const-wide/16 v2, 0x3e8

    const/high16 v4, -0x40800000    # -1.0f

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 216
    :cond_5
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3l/ki;

    if-nez p1, :cond_6

    .line 217
    new-instance p1, Lcom/amap/api/col/3l/ki;

    const-string v1, "6.3.0"

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 219
    invoke-static {p2}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "S128DF1572465B890OE3F7A13167KLEI"

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 221
    invoke-static {p2}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p1

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3l/ki;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3l/ky;)V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3l/ki;

    .line 223
    invoke-static {}, Lcom/amap/api/col/3l/fm;->k()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 224
    invoke-static {p2}, Lcom/amap/api/col/3l/fm;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->b(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 225
    invoke-static {p2}, Lcom/amap/api/col/3l/fm;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->c(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 226
    invoke-static {p2}, Lcom/amap/api/col/3l/fm;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->d(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    .line 227
    invoke-static {}, Lcom/amap/api/col/3l/fm;->n()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->e(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    .line 228
    invoke-static {}, Lcom/amap/api/col/3l/fm;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->f(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 229
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->g(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 230
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->h(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 231
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->i(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 232
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->a(I)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    sget-object p2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 233
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->j(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    .line 234
    invoke-static {}, Lcom/amap/api/col/3l/fm;->h()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/amap/api/col/3l/ks;->a(Ljava/lang/String;)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/amap/api/col/3l/ki;->a(J)Lcom/amap/api/col/3l/ki;

    move-result-object p1

    .line 235
    invoke-static {}, Lcom/amap/api/col/3l/fm;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/ki;->k(Ljava/lang/String;)Lcom/amap/api/col/3l/ki;

    .line 236
    invoke-static {}, Lcom/amap/api/col/3l/ki;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "col"

    const-string p3, "init"

    .line 283
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    return-void
.end method

.method public final b()V
    .locals 3

    .line 292
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 293
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    new-instance v1, Lcom/autonavi/aps/amapapi/c$1;

    invoke-direct {v1, p0}, Lcom/autonavi/aps/amapapi/c$1;-><init>(Lcom/autonavi/aps/amapapi/c;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "cl"

    const-string v2, "upw"

    .line 307
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 3

    .line 314
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3l/ki;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_0

    .line 315
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/ki;->a(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "cl"

    const-string v2, "upc"

    .line 318
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 5

    .line 604
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 608
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/c;->k:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    .line 611
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v0

    new-instance v1, Lcom/autonavi/aps/amapapi/c$b;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final e()V
    .locals 3

    .line 621
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v0

    new-instance v1, Lcom/autonavi/aps/amapapi/c$b;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
