.class public final Lcom/amap/api/col/3l/fk;
.super Ljava/lang/Object;
.source "AuthConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/fk$a;,
        Lcom/amap/api/col/3l/fk$d;,
        Lcom/amap/api/col/3l/fk$f;,
        Lcom/amap/api/col/3l/fk$e;,
        Lcom/amap/api/col/3l/fk$c;,
        Lcom/amap/api/col/3l/fk$b;,
        Lcom/amap/api/col/3l/fk$g;
    }
.end annotation


# static fields
.field private static A:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static B:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static C:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ia$a;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile D:Z = false

.field private static E:Ljava/util/Queue; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/amap/api/col/3l/ia$c;",
            ">;"
        }
    .end annotation
.end field

.field public static a:I = -0x1

.field public static b:Ljava/lang/String; = ""

.field public static c:Landroid/content/Context; = null

.field public static volatile d:Z = false

.field public static e:I = 0x0

.field public static f:Z = false

.field public static g:Z = false

.field public static h:Z = false

.field public static i:Z = false

.field public static j:Z = false

.field private static k:Ljava/lang/String; = "6"

.field private static l:Ljava/lang/String; = "4"

.field private static m:Ljava/lang/String; = "9"

.field private static n:Ljava/lang/String; = "8"

.field private static volatile o:Z = true

.field private static p:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/amap/api/col/3l/fk$e;",
            ">;"
        }
    .end annotation
.end field

.field private static q:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static r:Ljava/lang/String;

.field private static s:J

.field private static volatile t:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3l/fk$g;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile u:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile v:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3l/fk$d;",
            ">;"
        }
    .end annotation
.end field

.field private static w:Z

.field private static x:Z

.field private static y:I

.field private static z:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1055
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->p:Ljava/util/Vector;

    .line 1097
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    const/4 v0, 0x0

    .line 1099
    sput-object v0, Lcom/amap/api/col/3l/fk;->r:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1101
    sput-wide v0, Lcom/amap/api/col/3l/fk;->s:J

    const/4 v0, 0x0

    .line 1486
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->d:Z

    .line 1530
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1535
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1540
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1890
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->w:Z

    .line 1905
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->x:Z

    const/16 v1, 0x1388

    .line 1921
    sput v1, Lcom/amap/api/col/3l/fk;->e:I

    const/4 v1, 0x1

    .line 1922
    sput-boolean v1, Lcom/amap/api/col/3l/fk;->f:Z

    .line 1923
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->g:Z

    const/4 v2, 0x3

    .line 1924
    sput v2, Lcom/amap/api/col/3l/fk;->y:I

    .line 1925
    sput-boolean v1, Lcom/amap/api/col/3l/fk;->h:Z

    .line 1926
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->i:Z

    .line 1927
    sput v2, Lcom/amap/api/col/3l/fk;->z:I

    .line 1928
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->j:Z

    .line 1930
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->A:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1931
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->B:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1932
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    .line 1934
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/fk;->E:Ljava/util/Queue;

    return-void
.end method

.method public static a(Ljava/util/List;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 513
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 514
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 515
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 516
    invoke-static {p0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception p0

    .line 520
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$b;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3l/fu;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/amap/api/col/3l/fk$b;"
        }
    .end annotation

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 323
    invoke-static/range {v0 .. v6}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$b;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3l/fu;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/amap/api/col/3l/fk$b;"
        }
    .end annotation

    .line 292
    invoke-static {p0, p1, p2, p3}, Lcom/amap/api/col/3l/fk;->b(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$b;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3l/fu;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/amap/api/col/3l/fk$b;"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const-string v11, "infocode"

    const-string v12, "info"

    const-string v13, "result"

    const-string v14, "ver"

    const-string v15, "status"

    const-string v8, "lct"

    const-string v7, "lc"

    const-string v6, "at"

    .line 341
    new-instance v5, Lcom/amap/api/col/3l/fk$b;

    invoke-direct {v5}, Lcom/amap/api/col/3l/fk$b;-><init>()V

    .line 342
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, v5, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;

    if-eqz v9, :cond_0

    .line 347
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    .line 349
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/fk;->e()V

    const/16 v16, 0x0

    const/4 v4, 0x0

    .line 352
    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/amap/api/col/3l/fk;->a(Lcom/amap/api/col/3l/fu;)V

    .line 356
    new-instance v0, Lcom/amap/api/col/3l/hw;

    invoke-direct {v0}, Lcom/amap/api/col/3l/hw;-><init>()V

    .line 357
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-nez v0, :cond_1

    .line 360
    :try_start_1
    invoke-static/range {p2 .. p2}, Lcom/amap/api/col/3l/fk;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Lcom/amap/api/col/3l/fi; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v17, v1

    goto :goto_0

    :catchall_0
    move-object/from16 v17, p2

    :catchall_1
    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    move-object v13, v5

    move-object v14, v6

    move-object v11, v7

    goto/16 :goto_2

    :catch_0
    move-exception v0

    move-object/from16 v17, p2

    goto/16 :goto_3

    :cond_1
    move-object/from16 v17, p2

    .line 362
    :goto_0
    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3l/fk;->d(Landroid/content/Context;)V

    .line 363
    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3l/fk;->e(Landroid/content/Context;)V

    .line 364
    new-instance v18, Lcom/amap/api/col/3l/fk$c;
    :try_end_2
    .catch Lcom/amap/api/col/3l/fi; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v1, v18

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v19, v13

    const/4 v13, 0x0

    move-object/from16 v4, v17

    move-object v13, v5

    move-object/from16 v5, p3

    move-object/from16 v20, v14

    move-object v14, v6

    move-object/from16 v6, p4

    move-object/from16 v21, v11

    move-object v11, v7

    move-object/from16 v7, p5

    move-object/from16 v22, v12

    move-object v12, v8

    move-object/from16 v8, p6

    :try_start_3
    invoke-direct/range {v1 .. v8}, Lcom/amap/api/col/3l/fk$c;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    invoke-static/range {v18 .. v18}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object v1
    :try_end_3
    .catch Lcom/amap/api/col/3l/fi; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    if-eqz v0, :cond_2

    return-object v13

    :cond_2
    if-eqz v1, :cond_3

    .line 376
    :try_start_4
    iget-object v2, v1, Lcom/amap/api/col/3l/ie;->a:[B
    :try_end_4
    .catch Lcom/amap/api/col/3l/fi; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 379
    :try_start_5
    iget-object v0, v1, Lcom/amap/api/col/3l/ie;->b:Ljava/util/Map;

    if-eqz v0, :cond_4

    .line 381
    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 382
    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    const-string v4, "lct-info"

    .line 383
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 384
    invoke-static {v3}, Lcom/amap/api/col/3l/fk;->a(Ljava/util/List;)J

    move-result-wide v3

    iput-wide v3, v13, Lcom/amap/api/col/3l/fk$b;->e:J

    .line 385
    invoke-static {v0}, Lcom/amap/api/col/3l/fk;->b(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 386
    iget-wide v3, v13, Lcom/amap/api/col/3l/fk$b;->e:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_4

    if-eqz v10, :cond_4

    .line 387
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v3

    .line 388
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 389
    iget-wide v4, v13, Lcom/amap/api/col/3l/fk$b;->e:J

    invoke-static {v3, v4, v5, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;JLjava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 394
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 395
    invoke-static {v0, v14, v12}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :catchall_3
    move-exception v0

    move-object/from16 v2, v16

    goto/16 :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v2, v16

    goto/16 :goto_8

    :catch_2
    move-exception v0

    move-object/from16 v2, v16

    goto/16 :goto_a

    :cond_3
    move-object/from16 v2, v16

    :cond_4
    :goto_1
    const/16 v0, 0x10

    new-array v3, v0, [B

    .line 2674
    array-length v4, v2

    sub-int/2addr v4, v0

    new-array v4, v4, [B

    const/4 v5, 0x0

    .line 2675
    invoke-static {v2, v5, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2676
    array-length v6, v2

    sub-int/2addr v6, v0

    invoke-static {v2, v0, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2677
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v5, "EQUVT"

    invoke-static {v5}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v3, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string v3, "CQUVTL0NCQy9QS0NTNVBhZGRpbmc"

    .line 2679
    invoke-static {v3}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 2680
    new-instance v5, Ljavax/crypto/spec/IvParameterSpec;

    invoke-static {}, Lcom/amap/api/col/3l/fv;->c()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v6, 0x2

    .line 2681
    invoke-virtual {v3, v6, v0, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 2682
    invoke-virtual {v3, v4}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    .line 2683
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->a([B)Ljava/lang/String;

    move-result-object v16
    :try_end_6
    .catch Lcom/amap/api/col/3l/fi; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto/16 :goto_b

    :catchall_4
    move-exception v0

    goto :goto_6

    :catch_3
    move-exception v0

    goto :goto_8

    :catch_4
    move-exception v0

    goto/16 :goto_a

    :catch_5
    move-exception v0

    goto :goto_4

    .line 373
    :catchall_5
    :goto_2
    :try_start_7
    new-instance v0, Lcom/amap/api/col/3l/fi;

    const-string v1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_6
    move-exception v0

    :goto_3
    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    move-object v13, v5

    move-object v14, v6

    move-object v11, v7

    .line 371
    :goto_4
    throw v0
    :try_end_7
    .catch Lcom/amap/api/col/3l/fi; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_7 .. :try_end_7} :catch_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_5

    :catch_7
    move-exception v0

    goto :goto_7

    :catch_8
    move-exception v0

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    move-object v13, v5

    move-object v14, v6

    move-object v11, v7

    move-object/from16 v17, p2

    :goto_5
    move-object/from16 v1, v16

    move-object v2, v1

    .line 409
    :goto_6
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-static {v9, v10, v0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/Throwable;)V

    goto :goto_b

    :catch_9
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    move-object v13, v5

    move-object v14, v6

    move-object v11, v7

    move-object/from16 v17, p2

    :goto_7
    move-object/from16 v1, v16

    move-object v2, v1

    .line 407
    :goto_8
    invoke-static {v9, v10, v0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/Throwable;)V

    goto :goto_b

    :catch_a
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object/from16 v20, v14

    move-object v13, v5

    move-object v14, v6

    move-object v11, v7

    move-object/from16 v17, p2

    :goto_9
    move-object/from16 v1, v16

    move-object v2, v1

    .line 402
    :goto_a
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->a()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v13, Lcom/amap/api/col/3l/fk$b;->c:Ljava/lang/String;

    .line 403
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v10, v3}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;)V

    const-string v3, "/v3/iasdkauth"

    .line 404
    invoke-static {v10, v3, v0}, Lcom/amap/api/col/3l/gy;->a(Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/fi;)V

    :goto_b
    move-object/from16 v7, v17

    if-nez v2, :cond_5

    return-object v13

    .line 417
    :cond_5
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 418
    invoke-static {v2}, Lcom/amap/api/col/3l/fv;->a([B)Ljava/lang/String;

    move-result-object v16

    :cond_6
    move-object/from16 v0, v16

    .line 421
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v2, "result is null"

    .line 422
    invoke-static {v9, v10, v2}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;)V

    .line 427
    :cond_7
    :try_start_8
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 428
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 429
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    .line 431
    sput v2, Lcom/amap/api/col/3l/fk;->a:I

    goto :goto_d

    :cond_8
    if-nez v0, :cond_c

    const-string v0, "authcsid"

    const-string v2, "authgsid"

    if-eqz v1, :cond_9

    .line 437
    iget-object v0, v1, Lcom/amap/api/col/3l/ie;->c:Ljava/lang/String;

    .line 438
    iget-object v1, v1, Lcom/amap/api/col/3l/ie;->d:Ljava/lang/String;

    move-object v5, v0

    move-object v4, v1

    goto :goto_c

    :cond_9
    move-object v5, v0

    move-object v4, v2

    .line 440
    :goto_c
    invoke-static {v9, v5, v4, v8}, Lcom/amap/api/col/3l/fv;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v1, 0x0

    .line 442
    sput v1, Lcom/amap/api/col/3l/fk;->a:I

    move-object/from16 v1, v22

    .line 443
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 444
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/fk;->b:Ljava/lang/String;

    :cond_a
    const-string v0, ""

    move-object/from16 v1, v21

    .line 447
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 448
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_b
    move-object v6, v0

    const-string v2, "/v3/iasdkauth"

    .line 450
    sget-object v3, Lcom/amap/api/col/3l/fk;->b:Ljava/lang/String;

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/3l/gy;->a(Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    sget v0, Lcom/amap/api/col/3l/fk;->a:I

    if-nez v0, :cond_c

    .line 452
    sget-object v0, Lcom/amap/api/col/3l/fk;->b:Ljava/lang/String;

    iput-object v0, v13, Lcom/amap/api/col/3l/fk$b;->c:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    return-object v13

    :cond_c
    :goto_d
    move-object/from16 v1, v20

    .line 460
    :try_start_9
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 461
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v13, Lcom/amap/api/col/3l/fk$b;->d:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    .line 465
    :try_start_a
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_e
    move-object/from16 v1, v19

    .line 468
    invoke-static {v8, v1}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 469
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 471
    invoke-static {v9, v10, v7, v13, v0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/fk$b;Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    :try_start_b
    const-string v1, "15K"

    .line 2802
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "isTargetAble"

    .line 2803
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "able"

    .line 2804
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 2807
    invoke-static {}, Lcom/amap/api/col/3l/fo;->a()Lcom/amap/api/col/3l/fo;

    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3l/fo;->b(Landroid/content/Context;)V

    goto :goto_f

    .line 2811
    :cond_e
    invoke-static {}, Lcom/amap/api/col/3l/fo;->a()Lcom/amap/api/col/3l/fo;

    move-result-object v0

    invoke-virtual {v0, v9, v1}, Lcom/amap/api/col/3l/fo;->a(Landroid/content/Context;Z)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto :goto_f

    :catchall_9
    move-exception v0

    .line 478
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :catchall_a
    :cond_f
    :goto_f
    return-object v13
.end method

.method private static declared-synchronized a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;
    .locals 6

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    .line 6336
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x0

    .line 6340
    :goto_0
    sget-object v4, Lcom/amap/api/col/3l/fk;->p:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 6341
    sget-object v4, Lcom/amap/api/col/3l/fk;->p:Ljava/util/Vector;

    invoke-virtual {v4, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/col/3l/fk$e;

    if-eqz v4, :cond_0

    .line 6342
    invoke-static {v4}, Lcom/amap/api/col/3l/fk$e;->c(Lcom/amap/api/col/3l/fk$e;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move-object v4, v2

    :goto_1
    if-eqz v4, :cond_2

    .line 1365
    monitor-exit v0

    return-object v4

    :cond_2
    if-nez p0, :cond_3

    .line 1370
    monitor-exit v0

    return-object v2

    :cond_3
    :try_start_1
    const-string v1, ""

    .line 1376
    invoke-static {p0, p2, p1, v1}, Lcom/amap/api/col/3l/hl;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fk$e;->b(Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object p0

    .line 1378
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string p2, "yyyyMMdd"

    invoke-static {v1, v2, p2}, Lcom/amap/api/col/3l/fv;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p0, :cond_4

    .line 1382
    new-instance p0, Lcom/amap/api/col/3l/fk$e;

    invoke-direct {p0, p1, p2, v3}, Lcom/amap/api/col/3l/fk$e;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1386
    :cond_4
    invoke-static {p0}, Lcom/amap/api/col/3l/fk$e;->a(Lcom/amap/api/col/3l/fk$e;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 1387
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/fk$e;->a(Ljava/lang/String;)V

    .line 1388
    invoke-static {p0}, Lcom/amap/api/col/3l/fk$e;->b(Lcom/amap/api/col/3l/fk$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 1391
    :cond_5
    sget-object p1, Lcom/amap/api/col/3l/fk;->p:Ljava/util/Vector;

    invoke-virtual {p1, p0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1392
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1555
    sget-object v0, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1556
    sget-object v0, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3l/fk$d;

    if-eqz p0, :cond_0

    .line 1558
    iget-object p0, p0, Lcom/amap/api/col/3l/fk$d;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 330
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    :cond_0
    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;)V
    .locals 3

    .line 772
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "amap_sdk_auth_fail"

    const-string v2, "1"

    .line 773
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "amap_sdk_auth_fail_type"

    .line 774
    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 775
    invoke-virtual {p1}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p2

    const-string v1, "amap_sdk_name"

    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 776
    invoke-virtual {p1}, Lcom/amap/api/col/3l/fu;->c()Ljava/lang/String;

    move-result-object p1

    const-string p2, "amap_sdk_version"

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 777
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 778
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 780
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 786
    :cond_0
    :try_start_0
    new-instance p2, Lcom/amap/api/col/3l/il;

    const-string v0, "core"

    const-string v1, "2.0"

    const-string v2, "O001"

    invoke-direct {p2, p0, v0, v1, v2}, Lcom/amap/api/col/3l/il;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    invoke-virtual {p2, p1}, Lcom/amap/api/col/3l/il;->a(Ljava/lang/String;)V

    .line 788
    invoke-static {p2, p0}, Lcom/amap/api/col/3l/im;->a(Lcom/amap/api/col/3l/il;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/fk$a;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 1605
    :cond_0
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v1, :cond_1

    .line 1606
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    .line 1609
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p0

    .line 1611
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 1612
    monitor-exit v0

    return-void

    .line 1615
    :cond_2
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3l/fk;->a(Lcom/amap/api/col/3l/fu;)V

    .line 1617
    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    if-nez v1, :cond_3

    .line 1618
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1621
    :cond_3
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_4

    .line 1622
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1625
    :cond_4
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_5

    .line 1626
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1629
    :cond_5
    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1630
    new-instance v1, Lcom/amap/api/col/3l/fk$d;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/amap/api/col/3l/fk$d;-><init>(B)V

    .line 1631
    iput-object p1, v1, Lcom/amap/api/col/3l/fk$d;->a:Lcom/amap/api/col/3l/fu;

    .line 1632
    iput-object p2, v1, Lcom/amap/api/col/3l/fk$d;->b:Ljava/lang/String;

    .line 1633
    iput-object p3, v1, Lcom/amap/api/col/3l/fk$d;->c:Lcom/amap/api/col/3l/fk$a;

    .line 1634
    sget-object p1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1636
    sget-object p1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string p2, "open_common"

    const-wide/16 v1, 0x0

    invoke-static {p1, p2, p0, v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p1

    .line 1637
    sget-object p3, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v1, "open_common"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "lct-info"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-static {p3, v1, v2, v3}, Lcom/amap/api/col/3l/hl;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1638
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v2, Lcom/amap/api/col/3l/fk$g;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {v2, p1, p3}, Lcom/amap/api/col/3l/fk$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1639
    sget-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {p0}, Lcom/amap/api/col/3l/fk;->d(Landroid/content/Context;)V

    .line 1640
    sget-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {p0}, Lcom/amap/api/col/3l/fk;->e(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1644
    :cond_6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    const-string p1, "at"

    const-string p2, "rglc"

    .line 1643
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1645
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    .line 1602
    :cond_7
    :goto_0
    monitor-exit v0

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/fk$b;Lorg/json/JSONObject;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const-string v4, "ust"

    const-string v5, "umv"

    const-string v6, "usc"

    const-string v7, "fsv2"

    const-string v8, "ucf"

    const-string v9, "off"

    .line 527
    new-instance v10, Lcom/amap/api/col/3l/fk$b$a;

    invoke-direct {v10}, Lcom/amap/api/col/3l/fk$b$a;-><init>()V

    const/4 v11, 0x0

    .line 528
    iput-boolean v11, v10, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    .line 529
    iput-boolean v11, v10, Lcom/amap/api/col/3l/fk$b$a;->b:Z

    .line 530
    iput-object v10, v2, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    :try_start_0
    const-string v0, ";"

    move-object/from16 v12, p2

    .line 533
    invoke-virtual {v12, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 534
    array-length v12, v0

    if-lez v12, :cond_1

    .line 535
    array-length v12, v0

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v12, :cond_1

    aget-object v14, v0, v13

    .line 536
    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_0

    .line 537
    iget-object v15, v2, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v15, v14, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v11, "at"

    const-string v12, "co"

    .line 542
    invoke-static {v0, v11, v12}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "16H"

    .line 547
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v11

    const-string v12, "able"

    const-string v13, "AuthConfigManager"

    if-eqz v11, :cond_2

    .line 549
    :try_start_1
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 550
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x0

    invoke-static {v0, v11}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v2, v0}, Lcom/amap/api/col/3l/fk$b;->a(Lcom/amap/api/col/3l/fk$b;Z)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    const-string v11, "load 16H"

    .line 552
    invoke-static {v0, v13, v11}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    const-string v0, "11K"

    .line 557
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 559
    :try_start_2
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 560
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    .line 562
    invoke-static {v11, v14}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, v10, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    .line 563
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 564
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v10, Lcom/amap/api/col/3l/fk$b$a;->c:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    const-string v9, "load 11K"

    .line 567
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    const-string v0, "145"

    .line 575
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 577
    :try_start_3
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/amap/api/col/3l/fk$b;->a:Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    const-string v9, "load 145"

    .line 579
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_3
    const-string v0, "14D"

    .line 584
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 586
    :try_start_4
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/amap/api/col/3l/fk$b;->b:Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    const-string v9, "load 14D"

    .line 588
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_4
    const-string v0, "151"

    .line 594
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 596
    :try_start_5
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 597
    new-instance v9, Lcom/amap/api/col/3l/fk$b$b;

    invoke-direct {v9}, Lcom/amap/api/col/3l/fk$b$b;-><init>()V

    if-eqz v0, :cond_6

    .line 2835
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x0

    invoke-static {v0, v10}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 2836
    iput-boolean v0, v9, Lcom/amap/api/col/3l/fk$b$b;->a:Z

    .line 599
    :cond_6
    iput-object v9, v2, Lcom/amap/api/col/3l/fk$b;->h:Lcom/amap/api/col/3l/fk$b$b;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    const-string v2, "load 151"

    .line 601
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_5
    const-string v0, "17S"

    .line 605
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    const-string v9, "open_common"

    if-eqz v2, :cond_b

    .line 607
    :try_start_6
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 2843
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x0

    invoke-static {v2, v10}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    .line 2845
    sget-boolean v10, Lcom/amap/api/col/3l/fk;->o:Z

    if-eq v2, v10, :cond_8

    .line 2846
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->o:Z

    if-eqz v1, :cond_8

    .line 3272
    invoke-static {v1, v9}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "a2"

    .line 3273
    invoke-static {v10, v11, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 3274
    invoke-static {v10}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_8
    if-eqz v0, :cond_b

    const-string v2, "static_enable"

    .line 3855
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x1

    invoke-static {v2, v10}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    const-string v11, "static_ip_direct_enable"

    .line 3856
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-static {v11, v12}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v11

    const-string v12, "static_timeout"

    const/4 v14, 0x5

    .line 3857
    invoke-virtual {v0, v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    mul-int/lit16 v12, v12, 0x3e8

    const-string v14, "static_retry"

    const/4 v15, 0x3

    .line 3858
    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const-string v15, "bgp_enable"

    .line 3859
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v10}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v10

    const-string v15, "bgp_ip_direct_enable"

    .line 3860
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move-object/from16 v16, v4

    const/4 v4, 0x0

    :try_start_7
    invoke-static {v15, v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v15

    const-string v4, "bgp_retry"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object/from16 v17, v5

    const/4 v5, 0x3

    .line 3861
    :try_start_8
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "perf_data_upload_enable"

    .line 3862
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 3865
    sget-boolean v5, Lcom/amap/api/col/3l/fk;->f:Z

    if-ne v2, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3l/fk;->g:Z

    if-ne v11, v5, :cond_9

    sget v5, Lcom/amap/api/col/3l/fk;->e:I

    if-ne v12, v5, :cond_9

    sget v5, Lcom/amap/api/col/3l/fk;->y:I

    if-ne v14, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3l/fk;->h:Z

    if-ne v10, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3l/fk;->i:Z

    if-ne v15, v5, :cond_9

    sget v5, Lcom/amap/api/col/3l/fk;->z:I

    if-ne v4, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3l/fk;->j:Z

    if-eq v0, v5, :cond_a

    .line 3874
    :cond_9
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->f:Z

    .line 3875
    sput-boolean v11, Lcom/amap/api/col/3l/fk;->g:Z

    .line 3876
    sput v12, Lcom/amap/api/col/3l/fk;->e:I

    .line 3877
    sput v14, Lcom/amap/api/col/3l/fk;->y:I

    .line 3878
    sput-boolean v10, Lcom/amap/api/col/3l/fk;->h:Z

    .line 3879
    sput-boolean v15, Lcom/amap/api/col/3l/fk;->i:Z

    .line 3880
    sput v4, Lcom/amap/api/col/3l/fk;->z:I

    .line 3881
    sput-boolean v0, Lcom/amap/api/col/3l/fk;->j:Z

    if-eqz v1, :cond_a

    .line 4288
    invoke-static {v1, v9}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v1, "a13"

    .line 4289
    invoke-static {v5, v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a6"

    .line 4290
    invoke-static {v5, v1, v10}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a7"

    .line 4291
    invoke-static {v5, v1, v11}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a8"

    .line 4292
    invoke-static {v5, v1, v12}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a9"

    .line 4293
    invoke-static {v5, v1, v14}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a10"

    .line 4294
    invoke-static {v5, v1, v15}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a11"

    .line 4295
    invoke-static {v5, v1, v4}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a12"

    .line 4296
    invoke-static {v5, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 4297
    invoke-static {v5}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V

    .line 3885
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "static_enable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/amap/api/col/3l/fk;->f:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 3886
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bgp_enable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/amap/api/col/3l/fk;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 3887
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "static_ip_direct_enable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/amap/api/col/3l/fk;->g:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 3888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bgp_ip_direct_enable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/amap/api/col/3l/fk;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 3889
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "perf_data_upload_enable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/amap/api/col/3l/fk;->j:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    goto :goto_7

    :catchall_7
    move-exception v0

    goto :goto_6

    :catchall_8
    move-exception v0

    move-object/from16 v16, v4

    :goto_6
    move-object/from16 v17, v5

    :goto_7
    const-string v1, "load 17S"

    .line 611
    invoke-static {v0, v13, v1}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_b
    move-object/from16 v16, v4

    move-object/from16 v17, v5

    :goto_8
    const-string v0, "15K"

    .line 615
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 617
    :try_start_9
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 4897
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lcom/amap/api/col/3l/fk$f;->a:Z

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    .line 4898
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/amap/api/col/3l/fk$f;->b:Z

    invoke-static {v2, v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    .line 4899
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/amap/api/col/3l/fk$f;->c:Z

    invoke-static {v4, v5}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v4

    .line 4900
    sget v5, Lcom/amap/api/col/3l/fk$f;->d:I

    move-object/from16 v10, v17

    invoke-virtual {v0, v10, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    move-object/from16 v11, v16

    .line 4901
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-boolean v14, Lcom/amap/api/col/3l/fk$f;->e:Z

    invoke-static {v12, v14}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v12

    const-string v14, "ustv"

    .line 4902
    sget v15, Lcom/amap/api/col/3l/fk$f;->f:I

    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 4904
    sget-boolean v14, Lcom/amap/api/col/3l/fk$f;->a:Z

    if-ne v1, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3l/fk$f;->b:Z

    if-ne v2, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3l/fk$f;->c:Z

    if-ne v4, v14, :cond_c

    sget v14, Lcom/amap/api/col/3l/fk$f;->d:I

    if-ne v5, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3l/fk$f;->e:Z

    if-ne v12, v14, :cond_c

    sget v14, Lcom/amap/api/col/3l/fk$f;->d:I

    if-eq v0, v14, :cond_d

    .line 4910
    :cond_c
    sput-boolean v1, Lcom/amap/api/col/3l/fk$f;->a:Z

    .line 4911
    sput-boolean v2, Lcom/amap/api/col/3l/fk$f;->b:Z

    .line 4912
    sput-boolean v4, Lcom/amap/api/col/3l/fk$f;->c:Z

    .line 4913
    sput v5, Lcom/amap/api/col/3l/fk$f;->d:I

    .line 4914
    sput-boolean v12, Lcom/amap/api/col/3l/fk$f;->e:Z

    .line 4915
    sput v0, Lcom/amap/api/col/3l/fk$f;->f:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    move-object/from16 v1, p0

    .line 5472
    :try_start_a
    invoke-static {v1, v9}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 5473
    sget-boolean v2, Lcom/amap/api/col/3l/fk$f;->a:Z

    invoke-static {v0, v8, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5474
    sget-boolean v2, Lcom/amap/api/col/3l/fk$f;->b:Z

    invoke-static {v0, v7, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5475
    sget-boolean v2, Lcom/amap/api/col/3l/fk$f;->c:Z

    invoke-static {v0, v6, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5476
    sget v2, Lcom/amap/api/col/3l/fk$f;->d:I

    invoke-static {v0, v10, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 5477
    sget-boolean v2, Lcom/amap/api/col/3l/fk$f;->e:Z

    invoke-static {v0, v11, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v2, "ustv"

    .line 5478
    sget v4, Lcom/amap/api/col/3l/fk$f;->f:I

    invoke-static {v0, v2, v4}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 5479
    invoke-static {v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    goto :goto_9

    :catchall_9
    nop

    goto :goto_9

    :catchall_a
    move-exception v0

    move-object/from16 v1, p0

    const-string v2, "load 15K"

    .line 620
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_d
    move-object/from16 v1, p0

    :goto_9
    const-string v0, "183"

    .line 625
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 627
    :try_start_b
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v2, p1

    .line 628
    invoke-static {v2, v0}, Lcom/amap/api/col/3l/hz;->a(Lcom/amap/api/col/3l/fu;Lorg/json/JSONObject;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_a

    :catchall_b
    move-exception v0

    const-string v2, "load 183"

    .line 630
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_a
    const-string v0, "17I"

    .line 635
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 637
    :try_start_c
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "na"

    .line 638
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    const-string v5, "aa"

    .line 639
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 640
    sput-boolean v2, Lcom/amap/api/col/3l/gj;->d:Z

    .line 641
    sput-boolean v0, Lcom/amap/api/col/3l/gj;->e:Z

    .line 642
    invoke-static {v1, v9}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "a4"

    .line 643
    invoke-static {v4, v5, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v2, "a5"

    .line 644
    invoke-static {v4, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 645
    invoke-static {v4}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    goto :goto_b

    :catchall_c
    move-exception v0

    const-string v2, "load 17I"

    .line 647
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_b
    const-string v0, "1A4"

    .line 652
    invoke-static {v3, v0}, Lcom/amap/api/col/3l/fv;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 654
    :try_start_d
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "ada"

    .line 655
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 656
    sget-boolean v3, Lcom/amap/api/col/3l/fx;->c:Z

    invoke-static {v2, v3}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "iv"

    .line 657
    sget-wide v5, Lcom/amap/api/col/3l/fx;->a:J

    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 658
    sput-boolean v3, Lcom/amap/api/col/3l/fx;->d:Z

    .line 659
    sput-wide v4, Lcom/amap/api/col/3l/fx;->b:J

    .line 660
    invoke-static {v1, v9}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "a16"

    .line 661
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "a17"

    .line 662
    invoke-static {v0, v1, v4, v5}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 663
    invoke-static {v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    return-void

    :catchall_d
    move-exception v0

    const-string v1, "load 1A4"

    .line 665
    invoke-static {v0, v13, v1}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/Throwable;)V
    .locals 0

    .line 690
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    .line 693
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 119
    invoke-static {p0, p1}, Lcom/amap/api/col/3l/fj;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3l/fk$e;)V
    .locals 1

    if-eqz p3, :cond_3

    .line 1307
    invoke-static {p3}, Lcom/amap/api/col/3l/fk$e;->c(Lcom/amap/api/col/3l/fk$e;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1311
    :cond_0
    invoke-virtual {p3}, Lcom/amap/api/col/3l/fk$e;->b()Ljava/lang/String;

    move-result-object p3

    .line 1313
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-nez p0, :cond_2

    return-void

    .line 1321
    :cond_2
    invoke-static {p0, p2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1322
    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1323
    invoke-static {p0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static a(Lcom/amap/api/col/3l/fu;)V
    .locals 2

    if-eqz p0, :cond_3

    .line 1873
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v0

    .line 1874
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1877
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->c()Ljava/lang/String;

    move-result-object v0

    .line 1878
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1879
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->b()Ljava/lang/String;

    move-result-object v0

    .line 1881
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 1884
    :cond_2
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gj;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    return-void
.end method

.method public static a(Lcom/amap/api/col/3l/ia$c;)V
    .locals 5

    if-eqz p0, :cond_2

    .line 736
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 740
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 741
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->c:Ljava/lang/String;

    const-string v2, "serverip"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 742
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    const-string v2, "hostname"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 743
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->d:Ljava/lang/String;

    const-string v2, "path"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 744
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->a:Ljava/lang/String;

    const-string v2, "csid"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 745
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/id$b;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "degrade"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 746
    iget v1, p0, Lcom/amap/api/col/3l/ia$c;->m:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "errorcode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 747
    iget v1, p0, Lcom/amap/api/col/3l/ia$c;->n:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "errorsubcode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    iget-wide v1, p0, Lcom/amap/api/col/3l/ia$c;->h:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "connecttime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 749
    iget-wide v1, p0, Lcom/amap/api/col/3l/ia$c;->i:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "writetime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 750
    iget-wide v1, p0, Lcom/amap/api/col/3l/ia$c;->j:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "readtime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$c;->l:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "datasize"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    iget-wide v1, p0, Lcom/amap/api/col/3l/ia$c;->f:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const-string v1, "totaltime"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 753
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 754
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    .line 756
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "--\u57cb\u70b9--"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 757
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 763
    :cond_1
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/il;

    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v2, "core"

    const-string v3, "2.0"

    const-string v4, "O008"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/col/3l/il;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 764
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/il;->a(Ljava/lang/String;)V

    .line 765
    sget-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/amap/api/col/3l/im;->a(Lcom/amap/api/col/3l/il;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static declared-synchronized a(Ljava/lang/String;JLjava/lang/String;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    .line 1851
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1852
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1855
    :cond_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_1

    .line 1856
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1858
    :cond_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v2, Lcom/amap/api/col/3l/fk$g;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {v2, v3, p3}, Lcom/amap/api/col/3l/fk$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1859
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-eqz v1, :cond_2

    .line 1860
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v2, "open_common"

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1861
    invoke-static {v1, p0, p1, p2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 1862
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "lct-info"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 1863
    invoke-static {v1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1867
    :cond_2
    monitor-exit v0

    return-void

    .line 1853
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    const-string p1, "at"

    const-string p2, "ucut"

    .line 1866
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1868
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1970
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v0, p0, p1}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object v0

    .line 1972
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "yyyyMMdd"

    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/fv;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1973
    invoke-static {v0}, Lcom/amap/api/col/3l/fk$e;->a(Lcom/amap/api/col/3l/fk$e;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1974
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/fk$e;->a(Ljava/lang/String;)V

    .line 1975
    invoke-static {v0}, Lcom/amap/api/col/3l/fk$e;->b(Lcom/amap/api/col/3l/fk$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 1977
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fk$e;->b(Lcom/amap/api/col/3l/fk$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1978
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v1, p0, p1, v0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3l/fk$e;)V

    return-void
.end method

.method public static declared-synchronized a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    .line 1724
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 1725
    monitor-exit v0

    return-void

    .line 1728
    :cond_0
    :try_start_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_1

    .line 1729
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1733
    :cond_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1735
    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_2

    .line 1736
    monitor-exit v0

    return-void

    .line 1738
    :cond_2
    :try_start_2
    sget-object v1, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_3

    .line 1739
    monitor-exit v0

    return-void

    .line 1742
    :cond_3
    :try_start_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_4

    .line 1743
    monitor-exit v0

    return-void

    :cond_4
    if-eqz p1, :cond_5

    const/4 p1, 0x1

    .line 1748
    :try_start_4
    invoke-static {p1, p0}, Lcom/amap/api/col/3l/hz;->a(ZLjava/lang/String;)V

    .line 1750
    :cond_5
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object p1

    new-instance v1, Lcom/amap/api/col/3l/fk$1;

    invoke-direct {v1, p0, p2, p3, p4}, Lcom/amap/api/col/3l/fk$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1770
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_5
    const-string p1, "at"

    const-string p2, "lca"

    .line 1769
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1771
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static a(Ljava/lang/String;ZZZ)V
    .locals 4

    .line 702
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 706
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "url"

    .line 707
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 708
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    const-string v1, "downLevel"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    sget-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->j(Landroid/content/Context;)I

    move-result p0

    const-string v1, "0"

    const-string v2, "1"

    if-nez p0, :cond_1

    move-object p0, v1

    goto :goto_0

    :cond_1
    move-object p0, v2

    :goto_0
    const-string v3, "ant"

    invoke-virtual {v0, v3, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "type"

    if-eqz p3, :cond_3

    if-eqz p1, :cond_2

    .line 711
    sget-object p1, Lcom/amap/api/col/3l/fk;->m:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/amap/api/col/3l/fk;->n:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    if-eqz p1, :cond_4

    .line 713
    sget-object p1, Lcom/amap/api/col/3l/fk;->k:Ljava/lang/String;

    goto :goto_2

    :cond_4
    sget-object p1, Lcom/amap/api/col/3l/fk;->l:Ljava/lang/String;

    :goto_2
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    if-eqz p2, :cond_5

    goto :goto_4

    :cond_5
    move-object v1, v2

    :goto_4
    const-string p0, "status"

    .line 716
    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 719
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    .line 721
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    return-void

    .line 727
    :cond_6
    :try_start_0
    new-instance p1, Lcom/amap/api/col/3l/il;

    sget-object p2, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string p3, "core"

    const-string v0, "2.0"

    const-string v1, "O002"

    invoke-direct {p1, p2, p3, v0, v1}, Lcom/amap/api/col/3l/il;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3l/il;->a(Ljava/lang/String;)V

    .line 729
    sget-object p0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/amap/api/col/3l/im;->a(Lcom/amap/api/col/3l/il;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    :goto_5
    return-void
.end method

.method public static a(ZLcom/amap/api/col/3l/ia$a;)V
    .locals 4

    .line 2111
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->D:Z

    if-eqz v0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 2114
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    monitor-enter v0

    if-eqz p0, :cond_3

    .line 2116
    :try_start_0
    sget-object p0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 2117
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2118
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3l/ia$a;

    .line 2119
    iget-object v2, v1, Lcom/amap/api/col/3l/ia$a;->b:Ljava/lang/String;

    iget-object v3, p1, Lcom/amap/api/col/3l/ia$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/amap/api/col/3l/ia$a;->e:Ljava/lang/String;

    iget-object v3, p1, Lcom/amap/api/col/3l/ia$a;->e:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, v1, Lcom/amap/api/col/3l/ia$a;->f:I

    iget v3, p1, Lcom/amap/api/col/3l/ia$a;->f:I

    if-ne v2, v3, :cond_1

    .line 2120
    iget-object v2, v1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v3, p1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    if-ne v2, v3, :cond_2

    .line 2121
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 2122
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    goto :goto_0

    .line 2124
    :cond_2
    iget-object v2, v1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget-object v3, p1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 2125
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    .line 2130
    sput-boolean p0, Lcom/amap/api/col/3l/fk;->D:Z

    .line 7137
    sget-object p0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 7138
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 7139
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 7140
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3l/ia$a;

    .line 7141
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "----path="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/amap/api/col/3l/ia$a;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-counts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "-code="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/amap/api/col/3l/ia$a;->f:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "----"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    goto :goto_1

    .line 7143
    :cond_4
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 2132
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_5
    :goto_2
    return-void
.end method

.method public static a(ZLjava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "--markHostNameFailed---hostname="

    .line 1941
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 1942
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->f:Z

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    return-void

    .line 1945
    :cond_0
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->i:Z

    if-nez v0, :cond_1

    if-eqz p0, :cond_1

    return-void

    .line 1948
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const-string v0, "open_common"

    if-nez p0, :cond_4

    .line 1952
    :try_start_1
    sget-object p0, Lcom/amap/api/col/3l/fk;->A:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    return-void

    .line 1955
    :cond_3
    sget-object p0, Lcom/amap/api/col/3l/fk;->A:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "a14"

    .line 1956
    invoke-static {p1, p0}, Lcom/amap/api/col/3l/fk;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1958
    :cond_4
    sget-object p0, Lcom/amap/api/col/3l/fk;->B:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    return-void

    .line 1961
    :cond_5
    sget-object p0, Lcom/amap/api/col/3l/fk;->B:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "a15"

    .line 1962
    invoke-static {p1, p0}, Lcom/amap/api/col/3l/fk;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a()Z
    .locals 5

    .line 1066
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1067
    invoke-static {}, Lcom/amap/api/col/3l/fk;->i()V

    .line 1068
    invoke-static {}, Lcom/amap/api/col/3l/fk;->c()Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    .line 1071
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/fk;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 1077
    :cond_1
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->o:Z

    if-nez v0, :cond_2

    return v2

    .line 1082
    :cond_2
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v3, "IPV6_CONFIG_NAME"

    const-string v4, "open_common"

    invoke-static {v0, v3, v4}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object v0

    if-nez v0, :cond_3

    return v2

    .line 1089
    :cond_3
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fk$e;->a()I

    move-result v0

    const/4 v3, 0x5

    if-ge v0, v3, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method public static declared-synchronized a(Ljava/lang/String;J)Z
    .locals 7

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1682
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 1683
    monitor-exit v0

    return v1

    .line 1687
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/amap/api/col/3l/fk;->f(Ljava/lang/String;)Lcom/amap/api/col/3l/fk$g;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_1

    .line 1689
    iget-wide v5, v2, Lcom/amap/api/col/3l/fk$g;->a:J

    goto :goto_0

    :cond_1
    move-wide v5, v3

    :goto_0
    cmp-long v2, p1, v5

    if-eqz v2, :cond_3

    .line 1693
    sget-object p1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz p1, :cond_2

    sget-object p1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1694
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1695
    sget-object p1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 1698
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr p0, v3

    const-wide/16 v2, 0x7530

    cmp-long p2, p0, v2

    if-lez p2, :cond_3

    const/4 v1, 0x1

    .line 1705
    :catchall_0
    :cond_3
    monitor-exit v0

    return v1
.end method

.method public static a(Ljava/lang/String;Z)Z
    .locals 2

    .line 267
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 270
    :cond_0
    invoke-static {p0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    .line 271
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 272
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 273
    aget-object p0, p0, v0

    const/4 v0, 0x4

    .line 274
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 275
    rem-int/lit8 p0, p0, 0x2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0

    :catchall_0
    return p1
.end method

.method private static a(Ljava/net/InetAddress;)Z
    .locals 1

    .line 1093
    invoke-virtual {p0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static b(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3l/fk$b;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3l/fu;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/amap/api/col/3l/fk$b;"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 306
    invoke-static/range {v0 .. v6}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$b;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Lcom/amap/api/col/3l/fu;
    .locals 1

    .line 1570
    sget-object v0, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3l/fk$d;

    if-eqz p0, :cond_0

    .line 1572
    iget-object p0, p0, Lcom/amap/api/col/3l/fk$d;->a:Lcom/amap/api/col/3l/fu;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2049
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fq;->a([B)Ljava/lang/String;

    move-result-object p0

    .line 2050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 495
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 496
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 497
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    return-object p0

    :catch_0
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-string v1, "open_common"

    const-string v2, "a2"

    .line 1245
    invoke-static {p0, v1, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3l/fk;->o:Z

    return-void
.end method

.method public static b(Lcom/amap/api/col/3l/ia$c;)V
    .locals 10

    .line 2058
    sget-object v0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2060
    :goto_0
    :try_start_0
    sget-object v3, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 2061
    sget-object v3, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3l/ia$a;

    .line 2063
    iget-object v4, p0, Lcom/amap/api/col/3l/ia$c;->c:Ljava/lang/String;

    iget-object v5, v3, Lcom/amap/api/col/3l/ia$a;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/amap/api/col/3l/ia$c;->d:Ljava/lang/String;

    iget-object v6, v3, Lcom/amap/api/col/3l/ia$a;->e:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, p0, Lcom/amap/api/col/3l/ia$c;->m:I

    iget v6, v3, Lcom/amap/api/col/3l/ia$a;->f:I

    if-ne v4, v6, :cond_1

    .line 2065
    iget v2, v3, Lcom/amap/api/col/3l/ia$a;->f:I

    if-ne v2, v5, :cond_0

    .line 2066
    iget-object v2, v3, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    int-to-long v6, v2

    iget-wide v8, v3, Lcom/amap/api/col/3l/ia$a;->i:J

    mul-long v6, v6, v8

    iget-wide v8, p0, Lcom/amap/api/col/3l/ia$c;->f:J

    add-long/2addr v6, v8

    iget-object v2, v3, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    add-int/2addr v2, v5

    int-to-long v8, v2

    div-long/2addr v6, v8

    iput-wide v6, v3, Lcom/amap/api/col/3l/ia$a;->i:J

    .line 2069
    :cond_0
    iget-object v2, v3, Lcom/amap/api/col/3l/ia$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    const/4 v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    .line 2074
    sget-object v1, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    new-instance v2, Lcom/amap/api/col/3l/ia$a;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3l/ia$a;-><init>(Lcom/amap/api/col/3l/ia$c;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2076
    :cond_3
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 2077
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static declared-synchronized b(Ljava/lang/String;Z)V
    .locals 2

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1715
    :try_start_0
    invoke-static {p0, p1, v1, v1, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1716
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static b()Z
    .locals 3

    .line 1169
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1173
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1174
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 1178
    :cond_1
    sget-object v2, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    return v1

    .line 1182
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    return v1
.end method

.method public static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1583
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ";15K;16H;17I;1A4;17S;183"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static c(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-string v1, "open_common"

    const-string v2, "a13"

    .line 1252
    invoke-static {p0, v1, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk;->f:Z

    const-string v2, "a6"

    .line 1253
    invoke-static {p0, v1, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3l/fk;->h:Z

    const/4 v0, 0x0

    const-string v2, "a7"

    .line 1254
    invoke-static {p0, v1, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk;->g:Z

    const/16 v2, 0x1388

    const-string v3, "a8"

    .line 1255
    invoke-static {p0, v1, v3, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/amap/api/col/3l/fk;->e:I

    const/4 v2, 0x3

    const-string v3, "a9"

    .line 1256
    invoke-static {p0, v1, v3, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    sput v3, Lcom/amap/api/col/3l/fk;->y:I

    const-string v3, "a10"

    .line 1257
    invoke-static {p0, v1, v3, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/amap/api/col/3l/fk;->i:Z

    const-string v3, "a11"

    .line 1258
    invoke-static {p0, v1, v3, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/amap/api/col/3l/fk;->z:I

    const-string v2, "a12"

    .line 1259
    invoke-static {p0, v1, v2, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3l/fk;->j:Z

    return-void
.end method

.method public static c(Lcom/amap/api/col/3l/ia$c;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 2155
    :cond_0
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->j:Z

    if-nez v0, :cond_1

    return-void

    .line 2158
    :cond_1
    sget-object v0, Lcom/amap/api/col/3l/fk;->E:Ljava/util/Queue;

    monitor-enter v0

    .line 2159
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->E:Ljava/util/Queue;

    invoke-interface {v1, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 2160
    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 2161
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static c()Z
    .locals 3

    .line 1194
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1198
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1199
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 1203
    :cond_1
    sget-object v2, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    return v1

    .line 1207
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    return v1
.end method

.method public static d()V
    .locals 6

    :try_start_0
    const-string v0, "IPV6_CONFIG_NAME"

    const-string v1, "open_common"

    .line 6228
    sget-object v2, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object v2

    .line 6231
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "yyyyMMdd"

    invoke-static {v3, v4, v5}, Lcom/amap/api/col/3l/fv;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6232
    invoke-static {v2}, Lcom/amap/api/col/3l/fk$e;->a(Lcom/amap/api/col/3l/fk$e;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 6233
    invoke-virtual {v2, v3}, Lcom/amap/api/col/3l/fk$e;->a(Ljava/lang/String;)V

    .line 6234
    invoke-static {v2}, Lcom/amap/api/col/3l/fk$e;->b(Lcom/amap/api/col/3l/fk$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 6237
    :cond_0
    invoke-static {v2}, Lcom/amap/api/col/3l/fk$e;->b(Lcom/amap/api/col/3l/fk$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 6238
    sget-object v3, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v3, v0, v1, v2}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3l/fk$e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static d(Landroid/content/Context;)V
    .locals 3

    const-string v0, "open_common"

    .line 1894
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/fk;->w:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "a4"

    const/4 v2, 0x1

    .line 1897
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/amap/api/col/3l/gj;->d:Z

    const-string v1, "a5"

    .line 1898
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3l/gj;->e:Z

    .line 1899
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->w:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static declared-synchronized d(Ljava/lang/String;)Z
    .locals 5

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1788
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 1789
    monitor-exit v0

    return v1

    .line 1792
    :cond_0
    :try_start_1
    sget-object v2, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 1793
    monitor-exit v0

    return v1

    .line 1796
    :cond_1
    :try_start_2
    sget-object v2, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v2, :cond_2

    .line 1797
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v2, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1800
    :cond_2
    sget-object v2, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1801
    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1802
    sget-object v2, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p0, 0x1

    .line 1803
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    const-string v2, "at"

    const-string v3, "cslct"

    .line 1806
    invoke-static {p0, v2, v3}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1808
    :cond_3
    monitor-exit v0

    return v1

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static e()V
    .locals 4

    const-string v0, "open_common"

    .line 1489
    sget-boolean v1, Lcom/amap/api/col/3l/fk;->d:Z

    if-eqz v1, :cond_0

    return-void

    .line 1493
    :cond_0
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x1

    .line 1497
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->d:Z

    .line 1503
    invoke-static {}, Lcom/amap/api/col/3l/fo;->a()Lcom/amap/api/col/3l/fo;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3l/fo;->a(Landroid/content/Context;)V

    .line 1505
    invoke-static {v1}, Lcom/amap/api/col/3l/fk;->b(Landroid/content/Context;)V

    .line 1507
    invoke-static {v1}, Lcom/amap/api/col/3l/fk;->c(Landroid/content/Context;)V

    const-string v2, "ucf"

    .line 1513
    sget-boolean v3, Lcom/amap/api/col/3l/fk$f;->a:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk$f;->a:Z

    const-string v2, "fsv2"

    .line 1514
    sget-boolean v3, Lcom/amap/api/col/3l/fk$f;->b:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk$f;->b:Z

    const-string v2, "usc"

    .line 1515
    sget-boolean v3, Lcom/amap/api/col/3l/fk$f;->c:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk$f;->c:Z

    const-string v2, "umv"

    .line 1516
    sget v3, Lcom/amap/api/col/3l/fk$f;->d:I

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/amap/api/col/3l/fk$f;->d:I

    const-string v2, "ust"

    .line 1517
    sget-boolean v3, Lcom/amap/api/col/3l/fk$f;->e:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3l/fk$f;->e:Z

    const-string v2, "ustv"

    .line 1519
    sget v3, Lcom/amap/api/col/3l/fk$f;->f:I

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/amap/api/col/3l/fk$f;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static e(Landroid/content/Context;)V
    .locals 5

    const-string v0, "open_common"

    .line 1909
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/fk;->x:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "a16"

    const-string v2, ""

    .line 1912
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3l/hl;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/amap/api/col/3l/fx;->d:Z

    const-string v1, "a17"

    .line 1913
    sget-wide v3, Lcom/amap/api/col/3l/fx;->a:J

    invoke-static {p0, v0, v1, v3, v4}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fx;->b:J

    .line 1914
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->x:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static declared-synchronized e(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    .line 1812
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1813
    monitor-exit v0

    return-void

    .line 1815
    :cond_0
    :try_start_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1816
    sget-object v1, Lcom/amap/api/col/3l/fk;->u:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1818
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized f(Ljava/lang/String;)Lcom/amap/api/col/3l/fk$g;
    .locals 3

    const-class v0, Lcom/amap/api/col/3l/fk;

    monitor-enter v0

    .line 1828
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_0

    .line 1829
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1831
    :cond_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1832
    sget-object v1, Lcom/amap/api/col/3l/fk;->t:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3l/fk$g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    const-string v1, "at"

    const-string v2, "glcut"

    .line 1835
    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1837
    :cond_1
    new-instance p0, Lcom/amap/api/col/3l/fk$g;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/amap/api/col/3l/fk$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static f()Lcom/amap/api/col/3l/ia$a;
    .locals 3

    .line 2086
    sget-boolean v0, Lcom/amap/api/col/3l/fk;->D:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 2089
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2090
    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/3l/fk;->D:Z

    if-eqz v2, :cond_1

    .line 2091
    monitor-exit v0

    return-object v1

    .line 2093
    :cond_1
    sget-object v2, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 2094
    sget-object v2, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 2095
    sget-object v1, Lcom/amap/api/col/3l/fk;->C:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3l/ia$a;

    .line 2096
    invoke-virtual {v1}, Lcom/amap/api/col/3l/ia$a;->a()Lcom/amap/api/col/3l/ia$a;

    move-result-object v1

    const/4 v2, 0x1

    .line 2097
    sput-boolean v2, Lcom/amap/api/col/3l/fk;->D:Z

    .line 2098
    monitor-exit v0

    return-object v1

    .line 2100
    :cond_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 2101
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static g()Lcom/amap/api/col/3l/ia$c;
    .locals 2

    .line 2170
    sget-object v0, Lcom/amap/api/col/3l/fk;->E:Ljava/util/Queue;

    monitor-enter v0

    .line 2171
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/fk;->E:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3l/ia$c;

    if-eqz v1, :cond_0

    .line 2173
    monitor-exit v0

    return-object v1

    :cond_0
    const/4 v1, 0x0

    .line 2175
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 2176
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static g(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    .line 1991
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 1994
    :cond_0
    sget-boolean v1, Lcom/amap/api/col/3l/fk;->f:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 1997
    :cond_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->A:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    return v2

    .line 2001
    :cond_3
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v1, :cond_4

    return v0

    .line 2005
    :cond_4
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v3, "a14"

    invoke-static {p0, v3}, Lcom/amap/api/col/3l/fk;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "open_common"

    invoke-static {v1, p0, v3}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object p0

    if-nez p0, :cond_5

    return v0

    .line 2009
    :cond_5
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fk$e;->a()I

    move-result p0

    sget v1, Lcom/amap/api/col/3l/fk;->y:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge p0, v1, :cond_6

    return v0

    :cond_6
    return v2

    :catchall_0
    return v0
.end method

.method static synthetic h()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 74
    sget-object v0, Lcom/amap/api/col/3l/fk;->v:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static h(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 2023
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 2026
    :cond_0
    sget-boolean v1, Lcom/amap/api/col/3l/fk;->i:Z

    if-nez v1, :cond_1

    return v0

    .line 2029
    :cond_1
    sget-object v1, Lcom/amap/api/col/3l/fk;->B:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    return v0

    .line 2033
    :cond_3
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-nez v1, :cond_4

    return v2

    .line 2038
    :cond_4
    sget-object v1, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    const-string v3, "a15"

    invoke-static {p0, v3}, Lcom/amap/api/col/3l/fk;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "open_common"

    invoke-static {v1, p0, v3}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3l/fk$e;

    move-result-object p0

    if-nez p0, :cond_5

    return v2

    .line 2042
    :cond_5
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fk$e;->a()I

    move-result p0

    sget v1, Lcom/amap/api/col/3l/fk;->z:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge p0, v1, :cond_6

    return v2

    :catchall_0
    :cond_6
    return v0
.end method

.method private static i()V
    .locals 6

    .line 1105
    :try_start_0
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 1106
    sget-object v0, Lcom/amap/api/col/3l/fk;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1107
    sget-object v1, Lcom/amap/api/col/3l/fk;->r:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/amap/api/col/3l/fk;->r:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/amap/api/col/3l/fk;->s:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xea60

    cmp-long v5, v1, v3

    if-gez v5, :cond_0

    return-void

    .line 1113
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1114
    sput-object v0, Lcom/amap/api/col/3l/fk;->r:Ljava/lang/String;

    goto :goto_0

    .line 1118
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/amap/api/col/3l/fk;->s:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    return-void

    .line 1123
    :cond_2
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/fk;->s:J

    .line 1124
    sget-object v0, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1125
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    .line 1126
    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    .line 1128
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v2

    .line 1129
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1130
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 1132
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InterfaceAddress;

    .line 1133
    invoke-virtual {v4}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    .line 1134
    instance-of v5, v4, Ljava/net/Inet6Address;

    if-eqz v5, :cond_5

    .line 1135
    check-cast v4, Ljava/net/Inet6Address;

    .line 1136
    invoke-static {v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/net/InetAddress;)Z

    move-result v4

    if-nez v4, :cond_4

    or-int/lit8 v3, v3, 0x2

    goto :goto_2

    .line 1139
    :cond_5
    instance-of v5, v4, Ljava/net/Inet4Address;

    if-eqz v5, :cond_4

    .line 1140
    check-cast v4, Ljava/net/Inet4Address;

    .line 1141
    invoke-static {v4}, Lcom/amap/api/col/3l/fk;->a(Ljava/net/InetAddress;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 1142
    invoke-virtual {v4}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    const-string v5, "FMTkyLjE2OC40My4"

    invoke-static {v5}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    or-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    if-eqz v3, :cond_3

    if-eqz v2, :cond_7

    const-string v1, "wlan"

    .line 1149
    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1150
    sget-object v1, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    const-string v2, "WIFI"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_7
    if-eqz v2, :cond_3

    const-string v1, "rmnet"

    .line 1151
    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1152
    sget-object v1, Lcom/amap/api/col/3l/fk;->q:Ljava/util/Map;

    const-string v2, "MOBILE"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :cond_8
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "at"

    const-string v2, "ipstack"

    .line 1159
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
