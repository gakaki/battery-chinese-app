.class public final Lcom/autonavi/aps/amapapi/c;
.super Ljava/lang/Object;
.source "CollectionManager.java"

# interfaces
.implements Lcom/amap/api/col/3sl/ny;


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

.field b:Lcom/autonavi/aps/amapapi/restruct/k;

.field c:Lcom/autonavi/aps/amapapi/restruct/e;

.field d:Lcom/amap/api/col/3sl/ni;

.field e:Lcom/amap/api/col/3sl/lg;

.field private f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3sl/mo;",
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

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 87
    new-instance v2, Lcom/amap/api/col/3sl/lg;

    invoke-direct {v2}, Lcom/amap/api/col/3sl/lg;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 88
    sget-object v3, Lcom/amap/api/col/3sl/jv;->k:Ljava/lang/String;

    const/16 v4, 0x64

    const v5, 0xfa000

    const-string v6, "0"

    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/3sl/ln;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/lg;Ljava/lang/String;IILjava/lang/String;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    .line 91
    new-instance v1, Lcom/amap/api/col/3sl/lz;

    sget v2, Lcom/autonavi/aps/amapapi/utils/a;->g:I

    new-instance v9, Lcom/amap/api/col/3sl/lx;

    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->e:Z

    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->f:I

    mul-int/lit8 v7, v6, 0xa

    const-string v8, "carrierLocKey"

    move-object v3, v9

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3sl/lx;-><init>(Landroid/content/Context;ZIILjava/lang/String;)V

    const-string v3, "kKey"

    invoke-direct {v1, p1, v2, v3, v9}, Lcom/amap/api/col/3sl/lz;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/amap/api/col/3sl/ma;)V

    iput-object v1, v0, Lcom/amap/api/col/3sl/lg;->f:Lcom/amap/api/col/3sl/ma;

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    .line 98
    new-instance v0, Lcom/amap/api/col/3sl/kl;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/kl;-><init>()V

    iput-object v0, p1, Lcom/amap/api/col/3sl/lg;->e:Lcom/amap/api/col/3sl/ko;

    return-void
.end method

.method private static a([B)I
    .locals 2

    const/4 v0, 0x3

    .line 811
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

    sput-wide p0, Lcom/autonavi/aps/amapapi/c;->k:J

    return-wide p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/lg;Ljava/util/List;[B)Ljava/util/List;
    .locals 0

    .line 54
    invoke-static {p0, p1, p2, p3}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/lg;Ljava/util/List;[B)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ks;Ljava/util/List;)V
    .locals 0

    .line 54
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/amap/api/col/3sl/ks;Ljava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/c;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    return p0
.end method

.method private static a(I)[B
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "AES"

    .line 793
    invoke-static {v1}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 797
    :cond_0
    invoke-virtual {v1, p0}, Ljavax/crypto/KeyGenerator;->init(I)V

    .line 799
    invoke-virtual {v1}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object p0

    .line 800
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

    .line 54
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    return-object p0
.end method

.method private static b(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/lg;Ljava/util/List;[B)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/ks;",
            "Lcom/amap/api/col/3sl/lg;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[B)",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/mo;",
            ">;"
        }
    .end annotation

    .line 631
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 633
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3sl/ks;->b()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 635
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 637
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v1

    .line 642
    :cond_0
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v2, :cond_f

    aget-object v6, v0, v4

    const-string v7, ".0"

    .line 643
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    if-eqz v7, :cond_c

    const/4 v7, 0x0

    :try_start_1
    const-string v8, "\\."

    .line 649
    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 650
    aget-object v6, v6, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    move-object/from16 v8, p0

    .line 651
    :try_start_2
    invoke-virtual {v8, v6}, Lcom/amap/api/col/3sl/ks;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/ks$b;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    if-nez v9, :cond_1

    if-eqz v9, :cond_d

    .line 704
    :goto_1
    :try_start_3
    invoke-virtual {v9}, Lcom/amap/api/col/3sl/ks$b;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_c

    goto/16 :goto_d

    .line 655
    :cond_1
    :try_start_4
    invoke-virtual {v9}, Lcom/amap/api/col/3sl/ks$b;->a()Ljava/io/InputStream;

    move-result-object v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    if-nez v7, :cond_3

    if-eqz v7, :cond_2

    .line 696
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

    .line 661
    invoke-virtual {v7, v11}, Ljava/io/InputStream;->read([B)I

    .line 662
    invoke-static {v11}, Lcom/autonavi/aps/amapapi/utils/j;->b([B)I

    move-result v11

    if-eqz v11, :cond_9

    const v12, 0xffff

    if-le v11, v12, :cond_4

    goto/16 :goto_8

    .line 667
    :cond_4
    new-array v11, v11, [B

    .line 668
    invoke-virtual {v7, v11}, Ljava/io/InputStream;->read([B)I

    new-array v10, v10, [B

    const/4 v12, 0x0

    .line 671
    :goto_3
    invoke-virtual {v7, v10}, Ljava/io/InputStream;->read([B)I

    move-result v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-ltz v13, :cond_5

    .line 672
    :try_start_7
    invoke-static {v10}, Lcom/autonavi/aps/amapapi/utils/j;->b([B)I

    move-result v13

    .line 674
    new-array v13, v13, [B

    .line 675
    invoke-virtual {v7, v13}, Ljava/io/InputStream;->read([B)I

    .line 676
    invoke-static {}, Lcom/amap/api/col/3sl/iu;->c()[B

    move-result-object v14

    invoke-static {v11, v13, v14}, Lcom/amap/api/col/3sl/im;->a([B[B[B)[B

    move-result-object v13

    .line 677
    array-length v14, v13

    add-int/2addr v12, v14

    const/4 v14, 0x4

    new-array v14, v14, [B

    .line 679
    invoke-virtual {v7, v14}, Ljava/io/InputStream;->read([B)I

    .line 680
    invoke-static {v14}, Lcom/autonavi/aps/amapapi/c;->a([B)I

    move-result v14

    .line 682
    new-instance v15, Lcom/amap/api/col/3sl/mo;

    .line 683
    invoke-static {v13}, Lcom/amap/api/col/3sl/iu;->b([B)[B

    move-result-object v13

    invoke-static {}, Lcom/amap/api/col/3sl/iu;->c()[B

    move-result-object v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    :try_start_8
    invoke-static {v0, v13, v3}, Lcom/amap/api/col/3sl/im;->b([B[B[B)[B

    move-result-object v3

    invoke-direct {v15, v14, v3}, Lcom/amap/api/col/3sl/mo;-><init>(I[B)V

    .line 684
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
    nop

    move-object/from16 v6, p1

    move-object/from16 v3, p2

    goto :goto_b

    :cond_5
    move-object/from16 v16, v0

    move-object/from16 v0, p3

    add-int/2addr v5, v12

    move-object/from16 v3, p2

    .line 687
    :try_start_9
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object/from16 v6, p1

    .line 688
    :try_start_a
    iget-object v10, v6, Lcom/amap/api/col/3sl/lg;->f:Lcom/amap/api/col/3sl/ma;

    invoke-virtual {v10}, Lcom/amap/api/col/3sl/ma;->a()I

    move-result v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-le v5, v10, :cond_7

    if-eqz v7, :cond_6

    .line 696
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

    .line 704
    :goto_5
    :try_start_c
    invoke-virtual {v9}, Lcom/amap/api/col/3sl/ks$b;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_e

    goto :goto_f

    :cond_7
    if-eqz v7, :cond_8

    .line 696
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

    .line 704
    :goto_7
    :try_start_e
    invoke-virtual {v9}, Lcom/amap/api/col/3sl/ks$b;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_d

    goto :goto_e

    :catchall_5
    move-object/from16 v6, p1

    goto :goto_a

    :cond_9
    :goto_8
    if-eqz v7, :cond_a

    .line 696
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

    :catchall_8
    :goto_a
    nop

    goto :goto_b

    :catchall_9
    move-object/from16 v8, p0

    :catchall_a
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    nop

    move-object v9, v7

    :goto_b
    if-eqz v7, :cond_b

    :try_start_10
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    goto :goto_c

    :catchall_b
    nop

    :cond_b
    :goto_c
    if-eqz v9, :cond_e

    goto :goto_7

    :cond_c
    move-object/from16 v8, p0

    :catchall_c
    :cond_d
    :goto_d
    move-object/from16 v6, p1

    move-object/from16 v3, p2

    move-object/from16 v16, v0

    move-object/from16 v0, p3

    :catchall_d
    :cond_e
    :goto_e
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v16

    const/4 v3, 0x0

    goto/16 :goto_0

    :catchall_e
    :cond_f
    :goto_f
    return-object v1

    :catchall_f
    move-exception v0

    const-string v2, "aps"

    const-string v3, "upc"

    .line 720
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    return-object v1
.end method

.method private static b(Lcom/amap/api/col/3sl/ks;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/ks;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 590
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

    .line 591
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/ks;->c(Ljava/lang/String;)Z

    goto :goto_0

    .line 593
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "aps"

    const-string v0, "dlo"

    .line 595
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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

    .line 54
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

    .line 54
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->a(I)[B

    move-result-object v0

    return-object v0
.end method

.method private g()V
    .locals 7

    .line 533
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 534
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 535
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    .line 538
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 541
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    .line 542
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    .line 543
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->f:Ljava/util/ArrayList;

    .line 544
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 545
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 546
    :try_start_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x100

    .line 547
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/c;->a(I)[B

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 551
    :cond_2
    array-length v3, v2

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/c;->c(I)[B

    move-result-object v3

    .line 553
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 554
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 555
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3sl/mo;

    .line 556
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/mo;->b()[B

    move-result-object v4

    .line 559
    array-length v5, v4

    const/16 v6, 0xa

    if-lt v5, v6, :cond_3

    array-length v5, v4

    const v6, 0xffff

    if-gt v5, v6, :cond_3

    .line 563
    invoke-static {}, Lcom/amap/api/col/3sl/iu;->c()[B

    move-result-object v5

    .line 562
    invoke-static {v2, v4, v5}, Lcom/amap/api/col/3sl/im;->b([B[B[B)[B

    move-result-object v4

    .line 564
    array-length v5, v4

    invoke-static {v5}, Lcom/autonavi/aps/amapapi/c;->c(I)[B

    move-result-object v5

    .line 566
    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 567
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 568
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/mo;->a()I

    move-result v3

    .line 569
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/c;->b(I)[B

    move-result-object v3

    .line 570
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_0

    .line 572
    :cond_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 573
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3sl/lh;->a(Ljava/lang/String;[BLcom/amap/api/col/3sl/lg;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v0

    .line 545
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

    .line 582
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/nw;)Lcom/amap/api/col/3sl/nx;
    .locals 2

    .line 729
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/b;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/b;-><init>()V

    .line 730
    iget-object v1, p1, Lcom/amap/api/col/3sl/nw;->b:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/trans/b;->a(Ljava/util/Map;)V

    .line 731
    iget-object v1, p1, Lcom/amap/api/col/3sl/nw;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/trans/b;->a(Ljava/lang/String;)V

    .line 732
    iget-object p1, p1, Lcom/amap/api/col/3sl/nw;->d:[B

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/trans/b;->a([B)V

    .line 734
    invoke-static {}, Lcom/amap/api/col/3sl/kv;->a()Lcom/amap/api/col/3sl/kv;

    invoke-static {v0}, Lcom/amap/api/col/3sl/kv;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    .line 736
    new-instance v0, Lcom/amap/api/col/3sl/nx;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/nx;-><init>()V

    .line 737
    iget-object v1, p1, Lcom/amap/api/col/3sl/ld;->a:[B

    iput-object v1, v0, Lcom/amap/api/col/3sl/nx;->c:[B

    .line 738
    iget-object p1, p1, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    iput-object p1, v0, Lcom/amap/api/col/3sl/nx;->b:Ljava/util/Map;

    const/16 p1, 0xc8

    .line 739
    iput p1, v0, Lcom/amap/api/col/3sl/nx;->a:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method final a()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 153
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-eqz v1, :cond_1

    .line 159
    invoke-virtual {v1, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz v0, :cond_2

    .line 162
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c$a;->a()V

    :cond_2
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    if-eqz v0, :cond_3

    .line 165
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c;->g()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    const/4 v1, 0x0

    .line 166
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Lcom/autonavi/aps/amapapi/c;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 167
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/c;)V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "clm"

    const-string v2, "stc"

    .line 176
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/location/Location;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 521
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

    .line 525
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/k;Landroid/os/Handler;)V
    .locals 6

    .line 186
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_7

    if-eqz p2, :cond_7

    if-nez p3, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 194
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 195
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/c;->j:Z

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    iput-object p2, p0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 202
    invoke-virtual {p2, p0}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Lcom/autonavi/aps/amapapi/c;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 203
    invoke-virtual {p1, p0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/c;)V

    iput-object p3, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    :try_start_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-nez p1, :cond_3

    if-eqz p3, :cond_3

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    const-string p2, "location"

    .line 207
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    :cond_3
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-nez p1, :cond_4

    .line 210
    new-instance p1, Lcom/autonavi/aps/amapapi/c$a;

    invoke-direct {p1, p0}, Lcom/autonavi/aps/amapapi/c$a;-><init>(Lcom/autonavi/aps/amapapi/c;)V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    :cond_4
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    .line 212
    invoke-virtual {p1, p0}, Lcom/autonavi/aps/amapapi/c$a;->a(Lcom/autonavi/aps/amapapi/c;)V

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c;->i:Lcom/autonavi/aps/amapapi/c$a;

    if-eqz v5, :cond_5

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->h:Landroid/location/LocationManager;

    if-eqz v0, :cond_5

    const-string v1, "passive"

    const-wide/16 v2, 0x3e8

    const/high16 v4, -0x40800000    # -1.0f

    .line 214
    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    :cond_5
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3sl/ni;

    if-nez p1, :cond_6

    .line 218
    new-instance p1, Lcom/amap/api/col/3sl/ni;

    const-string v1, "6.4.5"

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 220
    invoke-static {p2}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "S128DF1572465B890OE3F7A13167KLEI"

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 222
    invoke-static {p2}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p1

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3sl/ni;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/ny;)V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3sl/ni;

    .line 224
    invoke-static {}, Lcom/amap/api/col/3sl/il;->k()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 225
    invoke-static {p2}, Lcom/amap/api/col/3sl/il;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->b(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 226
    invoke-static {p2}, Lcom/amap/api/col/3sl/il;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->c(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 227
    invoke-static {p2}, Lcom/amap/api/col/3sl/il;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->d(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    .line 228
    invoke-static {}, Lcom/amap/api/col/3sl/il;->n()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->e(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    .line 229
    invoke-static {}, Lcom/amap/api/col/3sl/il;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->f(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 230
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->g(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 231
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->h(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    sget-object p2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 232
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->i(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 233
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->a(I)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    sget-object p2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 234
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->j(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    .line 235
    invoke-static {}, Lcom/amap/api/col/3sl/il;->h()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/amap/api/col/3sl/ns;->a(Ljava/lang/String;)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/amap/api/col/3sl/ni;->a(J)Lcom/amap/api/col/3sl/ni;

    move-result-object p1

    .line 236
    invoke-static {}, Lcom/amap/api/col/3sl/il;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/ni;->k(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;

    .line 237
    invoke-static {}, Lcom/amap/api/col/3sl/ni;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "col"

    const-string p3, "init"

    .line 284
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    return-void
.end method

.method public final b()V
    .locals 3

    .line 292
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->g:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 294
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

    .line 308
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 3

    .line 314
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->d:Lcom/amap/api/col/3sl/ni;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_0

    .line 316
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/ni;->a(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "cl"

    const-string v2, "upc"

    .line 319
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    .line 605
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 606
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    .line 609
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/autonavi/aps/amapapi/c;->k:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    .line 612
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v0

    new-instance v1, Lcom/autonavi/aps/amapapi/c$b;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final e()V
    .locals 3

    .line 622
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v0

    new-instance v1, Lcom/autonavi/aps/amapapi/c$b;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
