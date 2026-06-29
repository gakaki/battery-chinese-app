.class public final Lcom/amap/api/col/3sl/ii;
.super Ljava/lang/Object;
.source "AuthConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ii$a;,
        Lcom/amap/api/col/3sl/ii$d;,
        Lcom/amap/api/col/3sl/ii$f;,
        Lcom/amap/api/col/3sl/ii$e;,
        Lcom/amap/api/col/3sl/ii$c;,
        Lcom/amap/api/col/3sl/ii$b;,
        Lcom/amap/api/col/3sl/ii$g;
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
            "Lcom/amap/api/col/3sl/kz$a;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile D:Z = false

.field private static E:Ljava/util/Queue; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/amap/api/col/3sl/kz$c;",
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
            "Lcom/amap/api/col/3sl/ii$e;",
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
            "Lcom/amap/api/col/3sl/ii$g;",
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
            "Lcom/amap/api/col/3sl/ii$d;",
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

    .line 1056
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->p:Ljava/util/Vector;

    .line 1098
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    const/4 v0, 0x0

    sput-object v0, Lcom/amap/api/col/3sl/ii;->r:Ljava/lang/String;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/amap/api/col/3sl/ii;->s:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->d:Z

    .line 1541
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1546
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1551
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->w:Z

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->x:Z

    const/16 v1, 0x1388

    sput v1, Lcom/amap/api/col/3sl/ii;->e:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/amap/api/col/3sl/ii;->f:Z

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->g:Z

    const/4 v2, 0x3

    sput v2, Lcom/amap/api/col/3sl/ii;->y:I

    sput-boolean v1, Lcom/amap/api/col/3sl/ii;->h:Z

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->i:Z

    sput v2, Lcom/amap/api/col/3sl/ii;->z:I

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->j:Z

    .line 1941
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->A:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1942
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->B:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1943
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 1945
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ii;->E:Ljava/util/Queue;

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

    .line 514
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 515
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 516
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 517
    invoke-static {p0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception p0

    .line 521
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$b;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3sl/it;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/amap/api/col/3sl/ii$b;"
        }
    .end annotation

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 324
    invoke-static/range {v0 .. v6}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$b;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3sl/ii$b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3sl/it;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/amap/api/col/3sl/ii$b;"
        }
    .end annotation

    .line 293
    invoke-static {p0, p1, p2, p3}, Lcom/amap/api/col/3sl/ii;->b(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3sl/ii$b;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$b;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3sl/it;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/amap/api/col/3sl/ii$b;"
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

    .line 342
    new-instance v5, Lcom/amap/api/col/3sl/ii$b;

    invoke-direct {v5}, Lcom/amap/api/col/3sl/ii$b;-><init>()V

    .line 343
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, v5, Lcom/amap/api/col/3sl/ii$b;->f:Lorg/json/JSONObject;

    if-eqz v9, :cond_0

    .line 348
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 350
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->e()V

    const/4 v4, 0x0

    const/16 v16, 0x0

    .line 353
    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/amap/api/col/3sl/ii;->a(Lcom/amap/api/col/3sl/it;)V

    .line 357
    new-instance v0, Lcom/amap/api/col/3sl/kv;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/kv;-><init>()V

    .line 358
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    if-nez v0, :cond_1

    .line 361
    :try_start_1
    invoke-static/range {p2 .. p2}, Lcom/amap/api/col/3sl/ii;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_0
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

    .line 363
    :goto_0
    :try_start_2
    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3sl/ii;->d(Landroid/content/Context;)V

    .line 364
    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3sl/ii;->e(Landroid/content/Context;)V

    .line 365
    new-instance v18, Lcom/amap/api/col/3sl/ii$c;
    :try_end_2
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_2 .. :try_end_2} :catch_6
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
    invoke-direct/range {v1 .. v8}, Lcom/amap/api/col/3sl/ii$c;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    invoke-static/range {v18 .. v18}, Lcom/amap/api/col/3sl/kv;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object v1
    :try_end_3
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    if-eqz v0, :cond_2

    return-object v13

    :cond_2
    if-eqz v1, :cond_3

    .line 377
    :try_start_4
    iget-object v2, v1, Lcom/amap/api/col/3sl/ld;->a:[B
    :try_end_4
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 380
    :try_start_5
    iget-object v0, v1, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    if-eqz v0, :cond_4

    .line 382
    invoke-interface {v0, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 383
    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    const-string v4, "lct-info"

    .line 384
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 385
    invoke-static {v3}, Lcom/amap/api/col/3sl/ii;->a(Ljava/util/List;)J

    move-result-wide v3

    iput-wide v3, v13, Lcom/amap/api/col/3sl/ii$b;->e:J

    .line 386
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii;->b(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 387
    iget-wide v3, v13, Lcom/amap/api/col/3sl/ii$b;->e:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_4

    if-eqz v10, :cond_4

    .line 388
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v3

    .line 389
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 390
    iget-wide v4, v13, Lcom/amap/api/col/3sl/ii$b;->e:J

    invoke-static {v3, v4, v5, v0}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;JLjava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 395
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 396
    invoke-static {v0, v14, v12}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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

    .line 2675
    array-length v4, v2

    sub-int/2addr v4, v0

    new-array v4, v4, [B

    const/4 v5, 0x0

    .line 2676
    invoke-static {v2, v5, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2677
    array-length v6, v2

    sub-int/2addr v6, v0

    invoke-static {v2, v0, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2678
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v5, "EQUVT"

    invoke-static {v5}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v3, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string v3, "CQUVTL0NCQy9QS0NTNVBhZGRpbmc"

    .line 2680
    invoke-static {v3}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 2681
    new-instance v5, Ljavax/crypto/spec/IvParameterSpec;

    invoke-static {}, Lcom/amap/api/col/3sl/iu;->c()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v6, 0x2

    .line 2682
    invoke-virtual {v3, v6, v0, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 2683
    invoke-virtual {v3, v4}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    .line 2684
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object v16
    :try_end_6
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_6 .. :try_end_6} :catch_4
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

    .line 374
    :catchall_5
    :goto_2
    :try_start_7
    new-instance v0, Lcom/amap/api/col/3sl/ig;

    const-string v1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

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

    .line 372
    :goto_4
    throw v0
    :try_end_7
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_7 .. :try_end_7} :catch_8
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

    .line 410
    :goto_6
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    invoke-static {v9, v10, v0}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/Throwable;)V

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

    .line 408
    :goto_8
    invoke-static {v9, v10, v0}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/Throwable;)V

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

    .line 403
    :goto_a
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v13, Lcom/amap/api/col/3sl/ii$b;->c:Ljava/lang/String;

    .line 404
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v10, v3}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)V

    const-string v3, "/v3/iasdkauth"

    .line 405
    invoke-static {v10, v3, v0}, Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ig;)V

    :goto_b
    move-object/from16 v7, v17

    if-nez v2, :cond_5

    return-object v13

    .line 418
    :cond_5
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 419
    invoke-static {v2}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object v16

    :cond_6
    move-object/from16 v0, v16

    .line 422
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v2, "result is null"

    .line 423
    invoke-static {v9, v10, v2}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)V

    .line 428
    :cond_7
    :try_start_8
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 429
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 430
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    sput v2, Lcom/amap/api/col/3sl/ii;->a:I

    goto :goto_d

    :cond_8
    if-nez v0, :cond_c

    const-string v0, "authcsid"

    const-string v2, "authgsid"

    if-eqz v1, :cond_9

    .line 438
    iget-object v0, v1, Lcom/amap/api/col/3sl/ld;->c:Ljava/lang/String;

    .line 439
    iget-object v1, v1, Lcom/amap/api/col/3sl/ld;->d:Ljava/lang/String;

    move-object v5, v0

    move-object v4, v1

    goto :goto_c

    :cond_9
    move-object v5, v0

    move-object v4, v2

    .line 441
    :goto_c
    invoke-static {v9, v5, v4, v8}, Lcom/amap/api/col/3sl/iu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v1, 0x0

    sput v1, Lcom/amap/api/col/3sl/ii;->a:I

    move-object/from16 v1, v22

    .line 444
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 445
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/ii;->b:Ljava/lang/String;

    :cond_a
    const-string v0, ""

    move-object/from16 v1, v21

    .line 448
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 449
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_b
    move-object v6, v0

    const-string v2, "/v3/iasdkauth"

    sget-object v3, Lcom/amap/api/col/3sl/ii;->b:Ljava/lang/String;

    move-object/from16 v1, p1

    .line 451
    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Lcom/amap/api/col/3sl/ii;->a:I

    if-nez v0, :cond_c

    sget-object v0, Lcom/amap/api/col/3sl/ii;->b:Ljava/lang/String;

    .line 453
    iput-object v0, v13, Lcom/amap/api/col/3sl/ii$b;->c:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    return-object v13

    :cond_c
    :goto_d
    move-object/from16 v1, v20

    .line 461
    :try_start_9
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 462
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v13, Lcom/amap/api/col/3sl/ii$b;->d:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :cond_d
    :goto_e
    move-object/from16 v1, v19

    goto :goto_f

    :catchall_8
    move-exception v0

    .line 466
    :try_start_a
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e

    .line 469
    :goto_f
    invoke-static {v8, v1}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 470
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 472
    invoke-static {v9, v10, v7, v13, v0}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$b;Lorg/json/JSONObject;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    :try_start_b
    const-string v1, "15K"

    .line 2803
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "isTargetAble"

    .line 2804
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "able"

    .line 2805
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 2808
    invoke-static {}, Lcom/amap/api/col/3sl/in;->a()Lcom/amap/api/col/3sl/in;

    invoke-static/range {p0 .. p0}, Lcom/amap/api/col/3sl/in;->b(Landroid/content/Context;)V

    goto :goto_10

    .line 2812
    :cond_e
    invoke-static {}, Lcom/amap/api/col/3sl/in;->a()Lcom/amap/api/col/3sl/in;

    move-result-object v0

    invoke-virtual {v0, v9, v1}, Lcom/amap/api/col/3sl/in;->a(Landroid/content/Context;Z)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto :goto_10

    :catchall_9
    move-exception v0

    .line 479
    invoke-static {v0, v14, v11}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :catchall_a
    :cond_f
    :goto_10
    return-object v13
.end method

.method private static declared-synchronized a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;
    .locals 6

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    .line 6347
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    sget-object v4, Lcom/amap/api/col/3sl/ii;->p:Ljava/util/Vector;

    .line 6351
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    sget-object v4, Lcom/amap/api/col/3sl/ii;->p:Ljava/util/Vector;

    .line 6352
    invoke-virtual {v4, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/col/3sl/ii$e;

    if-eqz v4, :cond_0

    .line 6353
    invoke-static {v4}, Lcom/amap/api/col/3sl/ii$e;->c(Lcom/amap/api/col/3sl/ii$e;)Ljava/lang/String;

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

    .line 1376
    monitor-exit v0

    return-object v4

    :cond_2
    if-nez p0, :cond_3

    .line 1381
    monitor-exit v0

    return-object v2

    :cond_3
    :try_start_1
    const-string v1, ""

    .line 1387
    invoke-static {p0, p2, p1, v1}, Lcom/amap/api/col/3sl/kk;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/ii$e;->b(Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object p0

    .line 1389
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string p2, "yyyyMMdd"

    invoke-static {v1, v2, p2}, Lcom/amap/api/col/3sl/iu;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p0, :cond_4

    .line 1393
    new-instance p0, Lcom/amap/api/col/3sl/ii$e;

    invoke-direct {p0, p1, p2, v3}, Lcom/amap/api/col/3sl/ii$e;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1397
    :cond_4
    invoke-static {p0}, Lcom/amap/api/col/3sl/ii$e;->a(Lcom/amap/api/col/3sl/ii$e;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 1398
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/ii$e;->a(Ljava/lang/String;)V

    .line 1399
    invoke-static {p0}, Lcom/amap/api/col/3sl/ii$e;->b(Lcom/amap/api/col/3sl/ii$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_5
    sget-object p1, Lcom/amap/api/col/3sl/ii;->p:Ljava/util/Vector;

    .line 1402
    invoke-virtual {p1, p0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1403
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1566
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1567
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/ii$d;

    if-eqz p0, :cond_0

    .line 1569
    iget-object p0, p0, Lcom/amap/api/col/3sl/ii$d;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 331
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    :cond_0
    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)V
    .locals 3

    .line 773
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "amap_sdk_auth_fail"

    const-string v2, "1"

    .line 774
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "amap_sdk_auth_fail_type"

    .line 775
    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "amap_sdk_name"

    .line 776
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "amap_sdk_version"

    .line 777
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/it;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 778
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 779
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 781
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 787
    :cond_0
    :try_start_0
    new-instance p2, Lcom/amap/api/col/3sl/ll;

    const-string v0, "core"

    const-string v1, "2.0"

    const-string v2, "O001"

    invoke-direct {p2, p0, v0, v1, v2}, Lcom/amap/api/col/3sl/ll;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 788
    invoke-virtual {p2, p1}, Lcom/amap/api/col/3sl/ll;->a(Ljava/lang/String;)V

    .line 789
    invoke-static {p2, p0}, Lcom/amap/api/col/3sl/lm;->a(Lcom/amap/api/col/3sl/ll;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$a;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    if-eqz p0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-nez v1, :cond_1

    .line 1617
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 1620
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p0

    .line 1622
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 1623
    monitor-exit v0

    return-void

    .line 1626
    :cond_2
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/ii;->a(Lcom/amap/api/col/3sl/it;)V

    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    if-nez v1, :cond_3

    .line 1629
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_3
    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_4

    .line 1633
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_4
    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_5

    .line 1637
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_5
    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1640
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 1641
    new-instance v1, Lcom/amap/api/col/3sl/ii$d;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/amap/api/col/3sl/ii$d;-><init>(B)V

    .line 1642
    iput-object p1, v1, Lcom/amap/api/col/3sl/ii$d;->a:Lcom/amap/api/col/3sl/it;

    .line 1643
    iput-object p2, v1, Lcom/amap/api/col/3sl/ii$d;->b:Ljava/lang/String;

    .line 1644
    iput-object p3, v1, Lcom/amap/api/col/3sl/ii$d;->c:Lcom/amap/api/col/3sl/ii$a;

    sget-object p1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1645
    invoke-virtual {p1, p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const-string p2, "open_common"

    const-wide/16 v1, 0x0

    .line 1647
    invoke-static {p1, p2, p0, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide p1

    sget-object p3, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const-string v1, "open_common"

    .line 1648
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "lct-info"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-static {p3, v1, v2, v3}, Lcom/amap/api/col/3sl/kk;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1649
    new-instance v2, Lcom/amap/api/col/3sl/ii$g;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {v2, p1, p3}, Lcom/amap/api/col/3sl/ii$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 1650
    invoke-static {p0}, Lcom/amap/api/col/3sl/ii;->d(Landroid/content/Context;)V

    sget-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 1651
    invoke-static {p0}, Lcom/amap/api/col/3sl/ii;->e(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1655
    :cond_6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    const-string p1, "at"

    const-string p2, "rglc"

    .line 1654
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1656
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    .line 1613
    :cond_7
    :goto_0
    monitor-exit v0

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$b;Lorg/json/JSONObject;)V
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

    .line 528
    new-instance v10, Lcom/amap/api/col/3sl/ii$b$a;

    invoke-direct {v10}, Lcom/amap/api/col/3sl/ii$b$a;-><init>()V

    const/4 v11, 0x0

    .line 529
    iput-boolean v11, v10, Lcom/amap/api/col/3sl/ii$b$a;->a:Z

    .line 530
    iput-boolean v11, v10, Lcom/amap/api/col/3sl/ii$b$a;->b:Z

    .line 531
    iput-object v10, v2, Lcom/amap/api/col/3sl/ii$b;->g:Lcom/amap/api/col/3sl/ii$b$a;

    :try_start_0
    const-string v0, ";"

    move-object/from16 v12, p2

    .line 534
    invoke-virtual {v12, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 535
    array-length v12, v0

    if-lez v12, :cond_1

    .line 536
    array-length v12, v0

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v12, :cond_1

    aget-object v14, v0, v13

    .line 537
    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_0

    .line 538
    iget-object v15, v2, Lcom/amap/api/col/3sl/ii$b;->f:Lorg/json/JSONObject;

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

    .line 543
    invoke-static {v0, v11, v12}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "16H"

    .line 548
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v11

    const-string v12, "able"

    const-string v13, "AuthConfigManager"

    if-eqz v11, :cond_2

    .line 550
    :try_start_1
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 551
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x0

    invoke-static {v0, v11}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v2, v0}, Lcom/amap/api/col/3sl/ii$b;->a(Lcom/amap/api/col/3sl/ii$b;Z)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    const-string v11, "load 16H"

    .line 553
    invoke-static {v0, v13, v11}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    const-string v0, "11K"

    .line 558
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 560
    :try_start_2
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 561
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    .line 563
    invoke-static {v11, v14}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, v10, Lcom/amap/api/col/3sl/ii$b$a;->a:Z

    .line 564
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 565
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v10, Lcom/amap/api/col/3sl/ii$b$a;->c:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    const-string v9, "load 11K"

    .line 568
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    const-string v0, "145"

    .line 576
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 578
    :try_start_3
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/amap/api/col/3sl/ii$b;->a:Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    const-string v9, "load 145"

    .line 580
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_3
    const-string v0, "14D"

    .line 585
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 587
    :try_start_4
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/amap/api/col/3sl/ii$b;->b:Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    const-string v9, "load 14D"

    .line 589
    invoke-static {v0, v13, v9}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_4
    const-string v0, "151"

    .line 595
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 597
    :try_start_5
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 598
    new-instance v9, Lcom/amap/api/col/3sl/ii$b$b;

    invoke-direct {v9}, Lcom/amap/api/col/3sl/ii$b$b;-><init>()V

    if-eqz v0, :cond_6

    .line 2836
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x0

    invoke-static {v0, v10}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 2837
    iput-boolean v0, v9, Lcom/amap/api/col/3sl/ii$b$b;->a:Z

    .line 600
    :cond_6
    iput-object v9, v2, Lcom/amap/api/col/3sl/ii$b;->h:Lcom/amap/api/col/3sl/ii$b$b;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    const-string v2, "load 151"

    .line 602
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_5
    const-string v0, "17S"

    .line 606
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    const-string v9, "open_common"

    if-eqz v2, :cond_b

    .line 608
    :try_start_6
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 2844
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x0

    invoke-static {v2, v10}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v2

    sget-boolean v10, Lcom/amap/api/col/3sl/ii;->o:Z

    if-eq v2, v10, :cond_8

    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->o:Z

    if-eqz v1, :cond_8

    .line 3283
    invoke-static {v1, v9}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "a2"

    .line 3284
    invoke-static {v10, v11, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 3285
    invoke-static {v10}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_8
    if-eqz v0, :cond_b

    const-string v2, "static_enable"

    .line 3856
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x1

    invoke-static {v2, v10}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v2

    const-string v11, "static_ip_direct_enable"

    .line 3857
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-static {v11, v12}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v11

    const-string v12, "static_timeout"

    const/4 v14, 0x5

    .line 3858
    invoke-virtual {v0, v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    mul-int/lit16 v12, v12, 0x3e8

    const-string v14, "static_retry"

    const/4 v15, 0x3

    .line 3859
    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const-string v15, "bgp_enable"

    .line 3860
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v10}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v10

    const-string v15, "bgp_ip_direct_enable"

    .line 3861
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move-object/from16 v16, v4

    const/4 v4, 0x0

    :try_start_7
    invoke-static {v15, v4}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v15

    const-string v4, "bgp_retry"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object/from16 v17, v5

    const/4 v5, 0x3

    .line 3862
    :try_start_8
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "perf_data_upload_enable"

    .line 3863
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v0

    sget-boolean v5, Lcom/amap/api/col/3sl/ii;->f:Z

    if-ne v2, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3sl/ii;->g:Z

    if-ne v11, v5, :cond_9

    sget v5, Lcom/amap/api/col/3sl/ii;->e:I

    if-ne v12, v5, :cond_9

    sget v5, Lcom/amap/api/col/3sl/ii;->y:I

    if-ne v14, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3sl/ii;->h:Z

    if-ne v10, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3sl/ii;->i:Z

    if-ne v15, v5, :cond_9

    sget v5, Lcom/amap/api/col/3sl/ii;->z:I

    if-ne v4, v5, :cond_9

    sget-boolean v5, Lcom/amap/api/col/3sl/ii;->j:Z

    if-eq v0, v5, :cond_a

    :cond_9
    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->f:Z

    sput-boolean v11, Lcom/amap/api/col/3sl/ii;->g:Z

    sput v12, Lcom/amap/api/col/3sl/ii;->e:I

    sput v14, Lcom/amap/api/col/3sl/ii;->y:I

    sput-boolean v10, Lcom/amap/api/col/3sl/ii;->h:Z

    sput-boolean v15, Lcom/amap/api/col/3sl/ii;->i:Z

    sput v4, Lcom/amap/api/col/3sl/ii;->z:I

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->j:Z

    if-eqz v1, :cond_a

    .line 4299
    invoke-static {v1, v9}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v1, "a13"

    .line 4300
    invoke-static {v5, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a6"

    .line 4301
    invoke-static {v5, v1, v10}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a7"

    .line 4302
    invoke-static {v5, v1, v11}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a8"

    .line 4303
    invoke-static {v5, v1, v12}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a9"

    .line 4304
    invoke-static {v5, v1, v14}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a10"

    .line 4305
    invoke-static {v5, v1, v15}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v1, "a11"

    .line 4306
    invoke-static {v5, v1, v4}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string v1, "a12"

    .line 4307
    invoke-static {v5, v1, v0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 4308
    invoke-static {v5}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V

    .line 3886
    :cond_a
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 3887
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 3888
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 3889
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 3890
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V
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

    .line 612
    invoke-static {v0, v13, v1}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_b
    move-object/from16 v16, v4

    move-object/from16 v17, v5

    :goto_8
    const-string v0, "15K"

    .line 616
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 618
    :try_start_9
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 4898
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lcom/amap/api/col/3sl/ii$f;->a:Z

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v1

    .line 4899
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-boolean v4, Lcom/amap/api/col/3sl/ii$f;->b:Z

    invoke-static {v2, v4}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v2

    .line 4900
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-boolean v5, Lcom/amap/api/col/3sl/ii$f;->c:Z

    invoke-static {v4, v5}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v4

    .line 4901
    sget v5, Lcom/amap/api/col/3sl/ii$f;->d:I

    move-object/from16 v10, v17

    invoke-virtual {v0, v10, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    move-object/from16 v11, v16

    .line 4902
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-boolean v14, Lcom/amap/api/col/3sl/ii$f;->e:Z

    invoke-static {v12, v14}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v12

    const-string v14, "ustv"

    .line 4903
    sget v15, Lcom/amap/api/col/3sl/ii$f;->f:I

    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 4905
    sget-boolean v14, Lcom/amap/api/col/3sl/ii$f;->a:Z

    if-ne v1, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3sl/ii$f;->b:Z

    if-ne v2, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3sl/ii$f;->c:Z

    if-ne v4, v14, :cond_c

    sget v14, Lcom/amap/api/col/3sl/ii$f;->d:I

    if-ne v5, v14, :cond_c

    sget-boolean v14, Lcom/amap/api/col/3sl/ii$f;->e:Z

    if-ne v12, v14, :cond_c

    sget v14, Lcom/amap/api/col/3sl/ii$f;->d:I

    if-eq v0, v14, :cond_d

    .line 4911
    :cond_c
    sput-boolean v1, Lcom/amap/api/col/3sl/ii$f;->a:Z

    .line 4912
    sput-boolean v2, Lcom/amap/api/col/3sl/ii$f;->b:Z

    .line 4913
    sput-boolean v4, Lcom/amap/api/col/3sl/ii$f;->c:Z

    .line 4914
    sput v5, Lcom/amap/api/col/3sl/ii$f;->d:I

    .line 4915
    sput-boolean v12, Lcom/amap/api/col/3sl/ii$f;->e:Z

    .line 4916
    sput v0, Lcom/amap/api/col/3sl/ii$f;->f:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    move-object/from16 v1, p0

    .line 5483
    :try_start_a
    invoke-static {v1, v9}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 5484
    sget-boolean v2, Lcom/amap/api/col/3sl/ii$f;->a:Z

    invoke-static {v0, v8, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5485
    sget-boolean v2, Lcom/amap/api/col/3sl/ii$f;->b:Z

    invoke-static {v0, v7, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5486
    sget-boolean v2, Lcom/amap/api/col/3sl/ii$f;->c:Z

    invoke-static {v0, v6, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 5487
    sget v2, Lcom/amap/api/col/3sl/ii$f;->d:I

    invoke-static {v0, v10, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 5488
    sget-boolean v2, Lcom/amap/api/col/3sl/ii$f;->e:Z

    invoke-static {v0, v11, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v2, "ustv"

    .line 5489
    sget v4, Lcom/amap/api/col/3sl/ii$f;->f:I

    invoke-static {v0, v2, v4}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 5490
    invoke-static {v0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V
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

    .line 621
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_d
    move-object/from16 v1, p0

    :goto_9
    const-string v0, "183"

    .line 626
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 628
    :try_start_b
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v2, p1

    .line 629
    invoke-static {v2, v0}, Lcom/amap/api/col/3sl/ky;->a(Lcom/amap/api/col/3sl/it;Lorg/json/JSONObject;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_a

    :catchall_b
    move-exception v0

    const-string v2, "load 183"

    .line 631
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_a
    const-string v0, "17I"

    .line 636
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 638
    :try_start_c
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "na"

    .line 639
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v2

    const-string v5, "aa"

    .line 640
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 641
    sput-boolean v2, Lcom/amap/api/col/3sl/ji;->d:Z

    .line 642
    sput-boolean v0, Lcom/amap/api/col/3sl/ji;->e:Z

    .line 643
    invoke-static {v1, v9}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "a4"

    .line 644
    invoke-static {v4, v5, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v2, "a5"

    .line 645
    invoke-static {v4, v2, v0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 646
    invoke-static {v4}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    goto :goto_b

    :catchall_c
    move-exception v0

    const-string v2, "load 17I"

    .line 648
    invoke-static {v0, v13, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_b
    const-string v0, "1A4"

    .line 653
    invoke-static {v3, v0}, Lcom/amap/api/col/3sl/iu;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 655
    :try_start_d
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "ada"

    .line 656
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 657
    sget-boolean v3, Lcom/amap/api/col/3sl/iw;->c:Z

    invoke-static {v2, v3}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "iv"

    .line 658
    sget-wide v5, Lcom/amap/api/col/3sl/iw;->a:J

    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 659
    sput-boolean v3, Lcom/amap/api/col/3sl/iw;->d:Z

    .line 660
    sput-wide v4, Lcom/amap/api/col/3sl/iw;->b:J

    .line 661
    invoke-static {v1, v9}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "a16"

    .line 662
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "a17"

    .line 663
    invoke-static {v0, v1, v4, v5}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 664
    invoke-static {v0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    return-void

    :catchall_d
    move-exception v0

    const-string v1, "load 1A4"

    .line 666
    invoke-static {v0, v13, v1}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/Throwable;)V
    .locals 0

    .line 691
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    .line 694
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 120
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/ih;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$e;)V
    .locals 1

    if-eqz p3, :cond_3

    .line 1318
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii$e;->c(Lcom/amap/api/col/3sl/ii$e;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1322
    :cond_0
    invoke-virtual {p3}, Lcom/amap/api/col/3sl/ii$e;->b()Ljava/lang/String;

    move-result-object p3

    .line 1324
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-nez p0, :cond_2

    return-void

    .line 1332
    :cond_2
    invoke-static {p0, p2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1333
    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1334
    invoke-static {p0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private static a(Lcom/amap/api/col/3sl/it;)V
    .locals 2

    if-eqz p0, :cond_3

    .line 1884
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v0

    .line 1885
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1888
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->c()Ljava/lang/String;

    move-result-object v0

    .line 1889
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1890
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->b()Ljava/lang/String;

    move-result-object v0

    .line 1892
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 1895
    :cond_2
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/ji;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_3
    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/kz$c;)V
    .locals 5

    if-eqz p0, :cond_2

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 741
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "serverip"

    .line 742
    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "hostname"

    .line 743
    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "path"

    .line 744
    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "csid"

    .line 745
    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 746
    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/lc$b;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "degrade"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 747
    iget v1, p0, Lcom/amap/api/col/3sl/kz$c;->m:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "errorcode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    iget v1, p0, Lcom/amap/api/col/3sl/kz$c;->n:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "errorsubcode"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 749
    iget-wide v1, p0, Lcom/amap/api/col/3sl/kz$c;->h:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "connecttime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 750
    iget-wide v1, p0, Lcom/amap/api/col/3sl/kz$c;->i:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "writetime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    iget-wide v1, p0, Lcom/amap/api/col/3sl/kz$c;->j:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "readtime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 752
    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$c;->l:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "datasize"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 753
    iget-wide v1, p0, Lcom/amap/api/col/3sl/kz$c;->f:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const-string v1, "totaltime"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 754
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 755
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "--\u57cb\u70b9--"

    .line 757
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 758
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 764
    :cond_1
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3sl/ll;

    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const-string v2, "core"

    const-string v3, "2.0"

    const-string v4, "O008"

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/col/3sl/ll;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/ll;->a(Ljava/lang/String;)V

    sget-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 766
    invoke-static {v0, p0}, Lcom/amap/api/col/3sl/lm;->a(Lcom/amap/api/col/3sl/ll;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static declared-synchronized a(Ljava/lang/String;JLjava/lang/String;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1863
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_1

    .line 1867
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1869
    new-instance v2, Lcom/amap/api/col/3sl/ii$g;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {v2, v3, p3}, Lcom/amap/api/col/3sl/ii$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-eqz v1, :cond_2

    const-string v2, "open_common"

    .line 1871
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1872
    invoke-static {v1, p0, p1, p2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 1873
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "lct-info"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 1874
    invoke-static {v1}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1878
    :cond_2
    monitor-exit v0

    return-void

    .line 1864
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    const-string p1, "at"

    const-string p2, "ucut"

    .line 1877
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1879
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 1981
    invoke-static {v0, p0, p1}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object v0

    .line 1983
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "yyyyMMdd"

    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/iu;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1984
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii$e;->a(Lcom/amap/api/col/3sl/ii$e;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1985
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ii$e;->a(Ljava/lang/String;)V

    .line 1986
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii$e;->b(Lcom/amap/api/col/3sl/ii$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 1988
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii$e;->b(Lcom/amap/api/col/3sl/ii$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 1989
    invoke-static {v1, p0, p1, v0}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$e;)V

    return-void
.end method

.method public static declared-synchronized a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    .line 1735
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 1736
    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_1

    .line 1740
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1744
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_2

    .line 1747
    monitor-exit v0

    return-void

    :cond_2
    :try_start_2
    sget-object v1, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1749
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_3

    .line 1750
    monitor-exit v0

    return-void

    .line 1753
    :cond_3
    :try_start_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_4

    .line 1754
    monitor-exit v0

    return-void

    :cond_4
    if-eqz p1, :cond_5

    const/4 p1, 0x1

    .line 1759
    :try_start_4
    invoke-static {p1, p0}, Lcom/amap/api/col/3sl/ky;->a(ZLjava/lang/String;)V

    .line 1761
    :cond_5
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object p1

    new-instance v1, Lcom/amap/api/col/3sl/ii$1;

    invoke-direct {v1, p0, p2, p3, p4}, Lcom/amap/api/col/3sl/ii$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1781
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_5
    const-string p1, "at"

    const-string p2, "lca"

    .line 1780
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1782
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static a(Ljava/lang/String;ZZZ)V
    .locals 4

    .line 703
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 707
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "url"

    .line 708
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "downLevel"

    .line 709
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 710
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->j(Landroid/content/Context;)I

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

    sget-object p1, Lcom/amap/api/col/3sl/ii;->m:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/amap/api/col/3sl/ii;->n:Ljava/lang/String;

    .line 712
    :goto_1
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    if-eqz p1, :cond_4

    sget-object p1, Lcom/amap/api/col/3sl/ii;->k:Ljava/lang/String;

    goto :goto_2

    :cond_4
    sget-object p1, Lcom/amap/api/col/3sl/ii;->l:Ljava/lang/String;

    .line 714
    :goto_2
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    if-eqz p2, :cond_5

    goto :goto_4

    :cond_5
    move-object v1, v2

    :goto_4
    const-string p0, "status"

    .line 717
    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 720
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    .line 722
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    return-void

    .line 728
    :cond_6
    :try_start_0
    new-instance p1, Lcom/amap/api/col/3sl/ll;

    sget-object p2, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const-string p3, "core"

    const-string v0, "2.0"

    const-string v1, "O002"

    invoke-direct {p1, p2, p3, v0, v1}, Lcom/amap/api/col/3sl/ll;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 729
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3sl/ll;->a(Ljava/lang/String;)V

    sget-object p0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 730
    invoke-static {p1, p0}, Lcom/amap/api/col/3sl/lm;->a(Lcom/amap/api/col/3sl/ll;Landroid/content/Context;)V
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    :goto_5
    return-void
.end method

.method public static a(ZLcom/amap/api/col/3sl/kz$a;)V
    .locals 4

    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->D:Z

    if-eqz v0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2125
    monitor-enter v0

    if-eqz p0, :cond_3

    :try_start_0
    sget-object p0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2127
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 2128
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2129
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/kz$a;

    .line 2130
    iget-object v2, v1, Lcom/amap/api/col/3sl/kz$a;->b:Ljava/lang/String;

    iget-object v3, p1, Lcom/amap/api/col/3sl/kz$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/amap/api/col/3sl/kz$a;->e:Ljava/lang/String;

    iget-object v3, p1, Lcom/amap/api/col/3sl/kz$a;->e:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, v1, Lcom/amap/api/col/3sl/kz$a;->f:I

    iget v3, p1, Lcom/amap/api/col/3sl/kz$a;->f:I

    if-ne v2, v3, :cond_1

    .line 2131
    iget-object v2, v1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v3, p1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    if-ne v2, v3, :cond_2

    .line 2132
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 2133
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    goto :goto_0

    .line 2135
    :cond_2
    iget-object v2, v1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget-object v3, p1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 2136
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    sput-boolean p0, Lcom/amap/api/col/3sl/ii;->D:Z

    sget-object p0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 7148
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 7149
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 7150
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 7151
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/kz$a;

    .line 7152
    iget-object v1, p1, Lcom/amap/api/col/3sl/kz$a;->e:Ljava/lang/String;

    iget-object v1, p1, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    iget p1, p1, Lcom/amap/api/col/3sl/kz$a;->f:I

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    goto :goto_1

    .line 7154
    :cond_4
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 2143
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

    .line 1952
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->f:Z

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->i:Z

    if-nez v0, :cond_1

    if-eqz p0, :cond_1

    return-void

    .line 1959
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

    :try_start_1
    sget-object p0, Lcom/amap/api/col/3sl/ii;->A:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1963
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    return-void

    :cond_3
    sget-object p0, Lcom/amap/api/col/3sl/ii;->A:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1966
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "a14"

    .line 1967
    invoke-static {p1, p0}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    sget-object p0, Lcom/amap/api/col/3sl/ii;->B:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1969
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_5

    return-void

    :cond_5
    sget-object p0, Lcom/amap/api/col/3sl/ii;->B:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1972
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "a15"

    .line 1973
    invoke-static {p1, p0}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a()Z
    .locals 5

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1068
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->i()V

    .line 1069
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->c()Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    .line 1072
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->o:Z

    if-nez v0, :cond_2

    return v2

    :cond_2
    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const-string v3, "IPV6_CONFIG_NAME"

    const-string v4, "open_common"

    .line 1083
    invoke-static {v0, v3, v4}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object v0

    if-nez v0, :cond_3

    return v2

    .line 1090
    :cond_3
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ii$e;->a()I

    move-result v0

    const/4 v3, 0x5

    if-ge v0, v3, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method public static declared-synchronized a(Ljava/lang/String;J)Z
    .locals 7

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1693
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 1694
    monitor-exit v0

    return v1

    .line 1698
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/amap/api/col/3sl/ii;->f(Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$g;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_1

    .line 1700
    iget-wide v5, v2, Lcom/amap/api/col/3sl/ii$g;->a:J

    goto :goto_0

    :cond_1
    move-wide v5, v3

    :goto_0
    cmp-long v2, p1, v5

    if-eqz v2, :cond_3

    sget-object p1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz p1, :cond_2

    sget-object p1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1705
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1706
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 1709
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

    .line 1716
    :catchall_0
    :cond_3
    monitor-exit v0

    return v1
.end method

.method public static a(Ljava/lang/String;Z)Z
    .locals 2

    .line 268
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 271
    :cond_0
    invoke-static {p0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    .line 272
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 273
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 274
    aget-object p0, p0, v0

    const/4 v0, 0x4

    .line 275
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 276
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

    .line 1094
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

.method private static b(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;)Lcom/amap/api/col/3sl/ii$b;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3sl/it;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/amap/api/col/3sl/ii$b;"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 307
    invoke-static/range {v0 .. v6}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$b;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Lcom/amap/api/col/3sl/it;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1581
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/ii$d;

    if-eqz p0, :cond_0

    .line 1583
    iget-object p0, p0, Lcom/amap/api/col/3sl/ii$d;->a:Lcom/amap/api/col/3sl/it;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2060
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/ip;->a([B)Ljava/lang/String;

    move-result-object p0

    .line 2061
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

    .line 496
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 497
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 498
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
    const-string v0, "a2"

    const/4 v1, 0x1

    const-string v2, "open_common"

    .line 1256
    invoke-static {p0, v2, v0, v1}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3sl/ii;->o:Z

    return-void
.end method

.method public static b(Lcom/amap/api/col/3sl/kz$c;)V
    .locals 9

    sget-object v0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2069
    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    sget-object v3, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2071
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2

    sget-object v3, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2072
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3sl/kz$a;

    .line 2074
    iget-object v4, p0, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    iget-object v5, v3, Lcom/amap/api/col/3sl/kz$a;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/amap/api/col/3sl/kz$c;->d:Ljava/lang/String;

    iget-object v5, v3, Lcom/amap/api/col/3sl/kz$a;->e:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, p0, Lcom/amap/api/col/3sl/kz$c;->m:I

    iget v5, v3, Lcom/amap/api/col/3sl/kz$a;->f:I

    if-ne v4, v5, :cond_1

    .line 2076
    iget v2, v3, Lcom/amap/api/col/3sl/kz$a;->f:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 2077
    iget-object v2, v3, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    int-to-long v5, v2

    iget-wide v7, v3, Lcom/amap/api/col/3sl/kz$a;->i:J

    mul-long v5, v5, v7

    iget-wide v7, p0, Lcom/amap/api/col/3sl/kz$c;->f:J

    add-long/2addr v5, v7

    iget-object v2, v3, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    add-int/2addr v2, v4

    int-to-long v7, v2

    div-long/2addr v5, v7

    iput-wide v5, v3, Lcom/amap/api/col/3sl/kz$a;->i:J

    .line 2080
    :cond_0
    iget-object v2, v3, Lcom/amap/api/col/3sl/kz$a;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    const/4 v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    sget-object v1, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2085
    new-instance v2, Lcom/amap/api/col/3sl/kz$a;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/kz$a;-><init>(Lcom/amap/api/col/3sl/kz$c;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2087
    :cond_3
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 2088
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static declared-synchronized b(Ljava/lang/String;Z)V
    .locals 2

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1726
    :try_start_0
    invoke-static {p0, p1, v1, v1, v1}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1727
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static b()Z
    .locals 3

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1184
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1185
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    sget-object v2, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1189
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    return v1

    .line 1193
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

    .line 1594
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1595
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
    const-string v0, "a13"

    const-string v1, "open_common"

    const/4 v2, 0x1

    .line 1263
    invoke-static {p0, v1, v0, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->f:Z

    const-string v0, "a6"

    .line 1264
    invoke-static {p0, v1, v0, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->h:Z

    const-string v0, "a7"

    const/4 v2, 0x0

    .line 1265
    invoke-static {p0, v1, v0, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->g:Z

    const-string v0, "a8"

    const/16 v3, 0x1388

    .line 1266
    invoke-static {p0, v1, v0, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/amap/api/col/3sl/ii;->e:I

    const-string v0, "a9"

    const/4 v3, 0x3

    .line 1267
    invoke-static {p0, v1, v0, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/amap/api/col/3sl/ii;->y:I

    const-string v0, "a10"

    .line 1268
    invoke-static {p0, v1, v0, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3sl/ii;->i:Z

    const-string v0, "a11"

    .line 1269
    invoke-static {p0, v1, v0, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/amap/api/col/3sl/ii;->z:I

    const-string v0, "a12"

    .line 1270
    invoke-static {p0, v1, v0, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3sl/ii;->j:Z

    return-void
.end method

.method public static c(Lcom/amap/api/col/3sl/kz$c;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->j:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/amap/api/col/3sl/ii;->E:Ljava/util/Queue;

    .line 2169
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->E:Ljava/util/Queue;

    .line 2170
    invoke-interface {v1, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 2171
    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    .line 2172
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

    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1209
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 1210
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    sget-object v2, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1214
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    return v1

    .line 1218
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

    sget-object v2, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 6239
    invoke-static {v2, v0, v1}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object v2

    .line 6242
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "yyyyMMdd"

    invoke-static {v3, v4, v5}, Lcom/amap/api/col/3sl/iu;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6243
    invoke-static {v2}, Lcom/amap/api/col/3sl/ii$e;->a(Lcom/amap/api/col/3sl/ii$e;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 6244
    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/ii$e;->a(Ljava/lang/String;)V

    .line 6245
    invoke-static {v2}, Lcom/amap/api/col/3sl/ii$e;->b(Lcom/amap/api/col/3sl/ii$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 6248
    :cond_0
    invoke-static {v2}, Lcom/amap/api/col/3sl/ii$e;->b(Lcom/amap/api/col/3sl/ii$e;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v3, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    .line 6249
    invoke-static {v3, v0, v1, v2}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static d(Landroid/content/Context;)V
    .locals 3

    const-string v0, "open_common"

    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3sl/ii;->w:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "a4"

    const/4 v2, 0x1

    .line 1908
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/amap/api/col/3sl/ji;->d:Z

    const-string v1, "a5"

    .line 1909
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3sl/ji;->e:Z

    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->w:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static declared-synchronized d(Ljava/lang/String;)Z
    .locals 5

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1799
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 1800
    monitor-exit v0

    return v1

    :cond_0
    :try_start_1
    sget-object v2, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 1804
    monitor-exit v0

    return v1

    :cond_1
    :try_start_2
    sget-object v2, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v2, :cond_2

    .line 1808
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v2, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_2
    sget-object v2, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1811
    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1812
    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    sget-object v2, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1813
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1814
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    const-string v2, "at"

    const-string v3, "cslct"

    .line 1817
    invoke-static {p0, v2, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1819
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

    sget-boolean v1, Lcom/amap/api/col/3sl/ii;->d:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->d:Z

    .line 1514
    invoke-static {}, Lcom/amap/api/col/3sl/in;->a()Lcom/amap/api/col/3sl/in;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3sl/in;->a(Landroid/content/Context;)V

    .line 1516
    invoke-static {v1}, Lcom/amap/api/col/3sl/ii;->b(Landroid/content/Context;)V

    .line 1518
    invoke-static {v1}, Lcom/amap/api/col/3sl/ii;->c(Landroid/content/Context;)V

    const-string v2, "ucf"

    .line 1524
    sget-boolean v3, Lcom/amap/api/col/3sl/ii$f;->a:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3sl/ii$f;->a:Z

    const-string v2, "fsv2"

    .line 1525
    sget-boolean v3, Lcom/amap/api/col/3sl/ii$f;->b:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3sl/ii$f;->b:Z

    const-string v2, "usc"

    .line 1526
    sget-boolean v3, Lcom/amap/api/col/3sl/ii$f;->c:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3sl/ii$f;->c:Z

    const-string v2, "umv"

    .line 1527
    sget v3, Lcom/amap/api/col/3sl/ii$f;->d:I

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    sput v2, Lcom/amap/api/col/3sl/ii$f;->d:I

    const-string v2, "ust"

    .line 1528
    sget-boolean v3, Lcom/amap/api/col/3sl/ii$f;->e:Z

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/amap/api/col/3sl/ii$f;->e:Z

    const-string v2, "ustv"

    .line 1530
    sget v3, Lcom/amap/api/col/3sl/ii$f;->f:I

    invoke-static {v1, v0, v2, v3}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/amap/api/col/3sl/ii$f;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static e(Landroid/content/Context;)V
    .locals 5

    const-string v0, "open_common"

    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3sl/ii;->x:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "a16"

    const-string v2, ""

    .line 1923
    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3sl/kk;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/amap/api/col/3sl/iw;->d:Z

    const-string v1, "a17"

    .line 1924
    sget-wide v3, Lcom/amap/api/col/3sl/iw;->a:J

    invoke-static {p0, v0, v1, v3, v4}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3sl/iw;->b:J

    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->x:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static declared-synchronized e(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1824
    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1826
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/amap/api/col/3sl/ii;->u:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1827
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1829
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized f(Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$g;
    .locals 3

    const-class v0, Lcom/amap/api/col/3sl/ii;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_0

    .line 1840
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    :cond_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1842
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/amap/api/col/3sl/ii;->t:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1843
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/ii$g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    const-string v1, "at"

    const-string v2, "glcut"

    .line 1846
    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1848
    :cond_1
    new-instance p0, Lcom/amap/api/col/3sl/ii$g;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Lcom/amap/api/col/3sl/ii$g;-><init>(Ljava/lang/Long;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static f()Lcom/amap/api/col/3sl/kz$a;
    .locals 3

    sget-boolean v0, Lcom/amap/api/col/3sl/ii;->D:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2100
    monitor-enter v0

    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/3sl/ii;->D:Z

    if-eqz v2, :cond_1

    .line 2102
    monitor-exit v0

    return-object v1

    :cond_1
    sget-object v2, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2104
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    sget-object v2, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    .line 2105
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2

    sget-object v1, Lcom/amap/api/col/3sl/ii;->C:Ljava/util/ArrayList;

    const/4 v2, 0x0

    .line 2106
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/kz$a;

    .line 2107
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kz$a;->a()Lcom/amap/api/col/3sl/kz$a;

    move-result-object v1

    const/4 v2, 0x1

    sput-boolean v2, Lcom/amap/api/col/3sl/ii;->D:Z

    .line 2109
    monitor-exit v0

    return-object v1

    .line 2111
    :cond_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 2112
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static g()Lcom/amap/api/col/3sl/kz$c;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/ii;->E:Ljava/util/Queue;

    .line 2181
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ii;->E:Ljava/util/Queue;

    .line 2182
    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/kz$c;

    if-eqz v1, :cond_0

    .line 2184
    monitor-exit v0

    return-object v1

    .line 2186
    :cond_0
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v1

    .line 2187
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static g(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    .line 2002
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    sget-boolean v1, Lcom/amap/api/col/3sl/ii;->f:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->A:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2008
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-nez v1, :cond_2

    return v0

    :cond_2
    const-string v3, "a14"

    .line 2016
    invoke-static {p0, v3}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "open_common"

    invoke-static {v1, p0, v3}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object p0

    if-nez p0, :cond_3

    return v0

    .line 2020
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ii$e;->a()I

    move-result p0

    sget v1, Lcom/amap/api/col/3sl/ii;->y:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge p0, v1, :cond_4

    return v0

    :cond_4
    return v2

    :catchall_0
    return v0
.end method

.method static synthetic h()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/ii;->v:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static h(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 2034
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    sget-boolean v1, Lcom/amap/api/col/3sl/ii;->i:Z

    if-nez v1, :cond_1

    return v0

    :cond_1
    sget-object v1, Lcom/amap/api/col/3sl/ii;->B:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2040
    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    const/4 v2, 0x1

    if-nez v1, :cond_2

    return v2

    :cond_2
    const-string v3, "a15"

    .line 2049
    invoke-static {p0, v3}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "open_common"

    invoke-static {v1, p0, v3}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$e;

    move-result-object p0

    if-nez p0, :cond_3

    return v2

    .line 2053
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ii$e;->a()I

    move-result p0

    sget v1, Lcom/amap/api/col/3sl/ii;->z:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge p0, v1, :cond_4

    return v2

    :catchall_0
    :cond_4
    return v0
.end method

.method private static i()V
    .locals 8

    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 1107
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/amap/api/col/3sl/ii;->r:Ljava/lang/String;

    .line 1108
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/amap/api/col/3sl/ii;->r:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/amap/api/col/3sl/ii;->s:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xea60

    cmp-long v5, v1, v3

    if-gez v5, :cond_0

    return-void

    .line 1114
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    sput-object v0, Lcom/amap/api/col/3sl/ii;->r:Ljava/lang/String;

    goto :goto_0

    .line 1119
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/amap/api/col/3sl/ii;->s:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    return-void

    .line 1124
    :cond_2
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3sl/ii;->s:J

    sget-object v0, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1125
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1127
    invoke-static {}, Lcom/amap/apis/utils/core/api/AMapUtilCoreApi;->getCollectIPEnable()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "MOBILE"

    const-string v2, "WIFI"

    if-eqz v0, :cond_9

    .line 1128
    :try_start_1
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    .line 1129
    invoke-static {v0}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/NetworkInterface;

    .line 1131
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v4

    .line 1132
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1133
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    .line 1135
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/InterfaceAddress;

    .line 1136
    invoke-virtual {v6}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    .line 1137
    instance-of v7, v6, Ljava/net/Inet6Address;

    if-eqz v7, :cond_5

    .line 1138
    check-cast v6, Ljava/net/Inet6Address;

    .line 1139
    invoke-static {v6}, Lcom/amap/api/col/3sl/ii;->a(Ljava/net/InetAddress;)Z

    move-result v6

    if-nez v6, :cond_4

    or-int/lit8 v5, v5, 0x2

    goto :goto_2

    .line 1142
    :cond_5
    instance-of v7, v6, Ljava/net/Inet4Address;

    if-eqz v7, :cond_4

    .line 1143
    check-cast v6, Ljava/net/Inet4Address;

    .line 1144
    invoke-static {v6}, Lcom/amap/api/col/3sl/ii;->a(Ljava/net/InetAddress;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 1145
    invoke-virtual {v6}, Ljava/net/Inet4Address;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    const-string v7, "FMTkyLjE2OC40My4"

    invoke-static {v7}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    or-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    if-eqz v5, :cond_3

    if-eqz v4, :cond_7

    const-string v3, "wlan"

    .line 1152
    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1153
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_7
    if-eqz v4, :cond_3

    const-string v3, "rmnet"

    .line 1154
    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1155
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    :cond_8
    return-void

    :cond_9
    sget-object v0, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    const/4 v3, 0x3

    .line 1165
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/amap/api/col/3sl/ii;->q:Ljava/util/Map;

    .line 1166
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "at"

    const-string v2, "ipstack"

    .line 1170
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
