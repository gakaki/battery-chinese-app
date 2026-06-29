.class public final Lcom/autonavi/aps/amapapi/utils/a;
.super Ljava/lang/Object;
.source "AuthUtil.java"


# static fields
.field private static A:D = 0.0

.field private static B:Z = false

.field private static C:I = 0x0

.field private static D:I = 0x0

.field private static E:Z = false

.field private static F:Z = false

.field private static G:Z = false

.field private static H:Z = false

.field private static I:J = 0x0L

.field private static J:Z = false

.field private static K:I = 0x0

.field private static L:Z = false

.field private static M:I = 0x0

.field private static N:Z = false

.field private static O:Ljava/lang/String; = null

.field private static P:J = 0x0L

.field static a:J = 0x0L

.field public static volatile b:J = 0x0L

.field static c:Z = false

.field public static d:Z = false

.field public static e:Z = false

.field public static f:I = 0x0

.field public static g:I = 0x0

.field public static h:Z = false

.field private static volatile i:Z = false

.field private static j:Z = true

.field private static k:I = 0x3e8

.field private static l:I = 0xc8

.field private static m:Z = false

.field private static n:I = 0x14

.field private static o:I = 0x0

.field private static volatile p:I = 0x0

.field private static q:Z = true

.field private static r:Z = false

.field private static s:I = -0x1

.field private static t:J

.field private static u:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static v:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile w:Z

.field private static x:Z

.field private static y:J

.field private static z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 597
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/autonavi/aps/amapapi/utils/a;->u:Ljava/util/ArrayList;

    .line 657
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/autonavi/aps/amapapi/utils/a;->v:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 659
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->w:Z

    const/4 v1, 0x1

    .line 859
    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    const-wide/32 v2, 0x493e0

    .line 864
    sput-wide v2, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    .line 870
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    const-wide v2, 0x3fe3c6a7ef9db22dL    # 0.618

    .line 875
    sput-wide v2, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    .line 964
    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    const/16 v2, 0x50

    .line 969
    sput v2, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    const/4 v2, 0x5

    .line 991
    sput v2, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    const-wide/32 v3, 0x36ee80

    .line 1046
    sput-wide v3, Lcom/autonavi/aps/amapapi/utils/a;->a:J

    .line 1062
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->E:Z

    .line 1076
    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->F:Z

    .line 1091
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->G:Z

    const-wide/16 v3, 0x0

    .line 1242
    sput-wide v3, Lcom/autonavi/aps/amapapi/utils/a;->b:J

    .line 1255
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->c:Z

    .line 1296
    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->H:Z

    const-wide/16 v5, -0x1

    .line 1329
    sput-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    .line 1376
    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->J:Z

    .line 1382
    sput v1, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    .line 1388
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->L:Z

    .line 1390
    sput v2, Lcom/autonavi/aps/amapapi/utils/a;->M:I

    .line 1393
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->N:Z

    const-string v1, "CMjAzLjEwNy4xLjEvMTU0MDgxL2Q"

    .line 1399
    sput-object v1, Lcom/autonavi/aps/amapapi/utils/a;->O:Ljava/lang/String;

    .line 1424
    sput-wide v3, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    .line 1426
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->d:Z

    .line 1427
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->e:Z

    const/16 v1, 0x5000

    .line 1428
    sput v1, Lcom/autonavi/aps/amapapi/utils/a;->f:I

    const v1, 0xa4cb80

    .line 1429
    sput v1, Lcom/autonavi/aps/amapapi/utils/a;->g:I

    .line 1431
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->h:Z

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    .line 36
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->i:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 39
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->i:Z

    .line 40
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->c()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/autonavi/aps/amapapi/utils/a$1;

    invoke-direct {v2, p0}, Lcom/autonavi/aps/amapapi/utils/a$1;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, v1, v2}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/fk$a;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 5

    const-string v0, "asw"

    const-string v1, "AuthUtil"

    :try_start_0
    const-string v2, "13S"

    .line 1124
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz p1, :cond_1

    :try_start_1
    const-string v2, "at"

    const/16 v3, 0x7b

    .line 1136
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    sput-wide v2, Lcom/autonavi/aps/amapapi/utils/a;->a:J

    const-string v4, "13S_at"

    .line 1137
    invoke-static {p2, v4, v2, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    const-string v3, "requestSdkAuthInterval"

    .line 1139
    invoke-static {v2, v1, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1162
    :goto_0
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/a;->e(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "nla"

    .line 1169
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1170
    invoke-static {v2, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/autonavi/aps/amapapi/utils/a;->F:Z

    const-string v3, "13S_nla"

    .line 1171
    invoke-static {p2, v3, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1183
    :catchall_1
    :try_start_4
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1184
    invoke-static {v2, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->H:Z

    .line 1186
    invoke-static {p2, v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :try_start_5
    const-string v0, "mlpl"

    .line 1196
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const-string v0, "13S_mlpl"

    if-eqz p1, :cond_0

    .line 1197
    :try_start_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    if-eqz p0, :cond_0

    .line 1198
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/fv;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1199
    invoke-static {p2, v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 1200
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;Lorg/json/JSONArray;)Z

    move-result p0

    sput-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->G:Z

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 1202
    sput-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->G:Z

    .line 1203
    invoke-static {p2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    :cond_1
    return-void

    :catchall_4
    move-exception p0

    const-string p1, "loadConfigAbleStatus"

    .line 1212
    invoke-static {p0, v1, p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/amap/api/col/3l/fk$b;Landroid/content/SharedPreferences$Editor;)V
    .locals 9

    .line 222
    :try_start_0
    iget-object p0, p0, Lcom/amap/api/col/3l/fk$b;->g:Lcom/amap/api/col/3l/fk$b$a;

    if-eqz p0, :cond_3

    .line 224
    iget-boolean v0, p0, Lcom/amap/api/col/3l/fk$b$a;->a:Z

    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->j:Z

    const-string v1, "exception"

    .line 228
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 236
    iget-object p0, p0, Lcom/amap/api/col/3l/fk$b$a;->c:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "pms"

    const-string v1, "rot"

    const-string v2, "ms"

    const-string v3, "igu"

    const-string v4, "mpn"

    const-string v5, "fn"

    if-eqz p0, :cond_2

    .line 238
    :try_start_1
    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    sput v6, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    .line 239
    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 240
    sput v6, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    const/16 v7, 0x1f4

    if-le v6, v7, :cond_0

    .line 241
    sput v7, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    .line 243
    :cond_0
    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    const/16 v7, 0x1e

    if-ge v6, v7, :cond_1

    .line 244
    sput v7, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    .line 246
    :cond_1
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    .line 252
    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    invoke-virtual {p0, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    sput v6, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    .line 258
    invoke-virtual {p0, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    sput v6, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    .line 260
    invoke-virtual {p0, v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    .line 266
    :cond_2
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    sget-boolean v6, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    sget v7, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    sget v8, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    invoke-static {p0, v6, v7, v8}, Lcom/amap/api/col/3l/ik;->a(IZII)V

    .line 267
    sget-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    sget v6, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    invoke-static {p0, v6}, Lcom/amap/api/col/3l/im;->a(ZI)V

    .line 276
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    invoke-static {p1, v5, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 277
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    invoke-static {p1, v4, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 278
    sget-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    invoke-static {p1, v3, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 279
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    invoke-static {p1, v2, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 284
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    invoke-static {p1, v1, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    .line 285
    sget p0, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    invoke-static {p1, v0, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p0

    const-string p1, "AuthUtil"

    const-string v0, "loadConfigDataUploadException"

    .line 296
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 7

    :try_start_0
    const-string v0, "11G"

    .line 335
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "able"

    .line 341
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 342
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 346
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    if-eqz v0, :cond_0

    const-string v0, "c"

    const/16 v1, 0x12c

    .line 347
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    .line 348
    sput-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    :cond_0
    const-string v0, "fa"

    .line 351
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 352
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const-wide v2, 0x3fc999999999999aL    # 0.2

    const-string v4, "ms"

    const-wide v5, 0x3fe3c6a7ef9db22dL    # 0.618

    .line 354
    invoke-virtual {p0, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    sput-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    const-string p0, "ca"

    .line 356
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string p0, "ct"

    .line 357
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    invoke-static {p1, p0, v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    const-string p0, "11G_fa"

    .line 358
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string p0, "11G_ms"

    .line 359
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    const-string p1, "AuthUtil"

    const-string v0, "loadConfigDataCacheAble"

    .line 369
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a()Z
    .locals 1

    .line 124
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->j:Z

    return v0
.end method

.method public static a(J)Z
    .locals 6

    .line 910
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 913
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v2

    sub-long/2addr v2, p0

    .line 914
    sget-wide p0, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    const-wide/16 v4, 0x0

    cmp-long v0, p0, v4

    if-ltz v0, :cond_2

    cmp-long v0, v2, p0

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static a(Landroid/content/Context;Lcom/amap/api/col/3l/fk$b;)Z
    .locals 2

    :try_start_0
    const-string v0, "pref"

    .line 388
    invoke-static {p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 392
    :try_start_1
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->a(Lcom/amap/api/col/3l/fk$b;Landroid/content/SharedPreferences$Editor;)V

    .line 393
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/a;->c(Landroid/content/Context;)V

    .line 399
    iget-object p1, p1, Lcom/amap/api/col/3l/fk$b;->f:Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/4 v1, 0x1

    if-nez p1, :cond_1

    if-eqz v0, :cond_0

    .line 461
    :try_start_2
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_0
    return v1

    .line 414
    :cond_1
    :try_start_3
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 422
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->a(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 430
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->d(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 438
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->f(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 444
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->h(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 446
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->g(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 449
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->i(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 451
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->b(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V

    .line 453
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/a;->c(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v0, :cond_2

    .line 461
    :try_start_4
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_2
    return v1

    :catchall_2
    const/4 v0, 0x0

    :catchall_3
    if-eqz v0, :cond_3

    :try_start_5
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private static a(Landroid/content/Context;Lorg/json/JSONArray;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 1224
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    if-eqz p0, :cond_1

    const/4 v1, 0x0

    .line 1225
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1226
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/autonavi/aps/amapapi/utils/i;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    return v0
.end method

.method public static b()I
    .locals 1

    .line 164
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    return v0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 8

    const-string v0, ""

    const-string v1, "AuthUtil"

    const-string v2, "pref"

    .line 667
    sget-boolean v3, Lcom/autonavi/aps/amapapi/utils/a;->w:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x1

    .line 670
    sput-boolean v3, Lcom/autonavi/aps/amapapi/utils/a;->w:Z

    :try_start_0
    const-string v3, "exception"

    .line 675
    sget-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->j:Z

    invoke-static {p0, v2, v3, v4}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/autonavi/aps/amapapi/utils/a;->j:Z

    .line 677
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/a;->c(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    const-string v4, "loadLastAbleState p1"

    .line 679
    invoke-static {v3, v1, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const/4 v3, 0x0

    :try_start_1
    const-string v4, "fn"

    .line 687
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    const-string v4, "mpn"

    .line 689
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->l:I

    const-string v4, "igu"

    .line 691
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    const-string v4, "ms"

    .line 693
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    const-string v4, "rot"

    .line 696
    invoke-static {p0, v2, v4, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    const-string v4, "pms"

    .line 697
    invoke-static {p0, v2, v4, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    .line 700
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->k:I

    sget-boolean v6, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    sget v7, Lcom/autonavi/aps/amapapi/utils/a;->n:I

    invoke-static {v5, v6, v7, v4}, Lcom/amap/api/col/3l/ik;->a(IZII)V

    .line 701
    sget-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->m:Z

    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->o:I

    invoke-static {v4, v5}, Lcom/amap/api/col/3l/im;->a(ZI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    const-string v5, "loadLastAbleState p2"

    .line 703
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    :try_start_2
    const-string v4, "ca"

    .line 710
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    const-string v4, "ct"

    .line 711
    sget-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    invoke-static {p0, v2, v4, v5, v6}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    const-string v4, "11G_fa"

    .line 713
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    const-string v4, "11G_ms"

    .line 714
    sget-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    const-wide v6, 0x3fc999999999999aL    # 0.2

    .line 715
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->A:D
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v4

    const-string v5, "loadLastAbleState p3"

    .line 717
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    :try_start_3
    const-string v4, "fr"

    .line 725
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->c:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->c:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v4

    const-string v5, "loadLastAbleState p4"

    .line 728
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    :try_start_4
    const-string v4, "asw"

    .line 736
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->H:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->H:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v4

    const-string v5, "loadLastAbleState p5"

    .line 738
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_4
    :try_start_5
    const-string v4, "awsi"

    .line 746
    sget-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    invoke-static {p0, v2, v4, v5, v6}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->I:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v4

    const-string v5, "loadLastAbleState p6"

    .line 748
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    :try_start_6
    const-string v4, "15ua"

    .line 756
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->J:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->J:Z

    const-string v4, "15un"

    .line 757
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    const-string v4, "15ust"

    .line 758
    sget-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    invoke-static {p0, v2, v4, v5, v6}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->P:J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v4

    const-string v5, "loadLastAbleState p7"

    .line 760
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    :try_start_7
    const-string v4, "ok9"

    .line 767
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->L:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->L:Z

    const-string v4, "ok10"

    .line 768
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->M:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->M:I

    const-string v4, "ok11"

    .line 769
    sget-object v5, Lcom/autonavi/aps/amapapi/utils/a;->O:Ljava/lang/String;

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/autonavi/aps/amapapi/utils/a;->O:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception v4

    const-string v5, "loadLastAbleState p8"

    .line 771
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_7
    :try_start_8
    const-string v4, "17ya"

    .line 777
    invoke-static {p0, v2, v4, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->d:Z

    const-string v4, "17ym"

    .line 778
    invoke-static {p0, v2, v4, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->e:Z

    const-string v4, "17yi"

    const/4 v5, 0x2

    .line 779
    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x3c

    mul-int/lit8 v4, v4, 0x3c

    mul-int/lit16 v4, v4, 0x3e8

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->g:I

    const-string v4, "17yx"

    const/16 v5, 0x64

    .line 780
    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    mul-int/lit16 v4, v4, 0x400

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->f:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v4

    const-string v5, "loadLastAbleState p9"

    .line 783
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 790
    :goto_8
    :try_start_9
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->b:J

    const-string v4, "13S_at"

    .line 792
    sget-wide v5, Lcom/autonavi/aps/amapapi/utils/a;->a:J

    invoke-static {p0, v2, v4, v5, v6}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v4

    sput-wide v4, Lcom/autonavi/aps/amapapi/utils/a;->a:J

    const-string v4, "13S_nla"

    .line 793
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->F:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->F:Z

    const-string v4, "13J_able"

    .line 795
    sget-boolean v5, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    const-string v4, "13J_c"

    .line 796
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    const-string v4, "13J_t"

    .line 797
    sget v5, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    sput v4, Lcom/autonavi/aps/amapapi/utils/a;->D:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_9

    :catchall_9
    move-exception v4

    const-string v5, "loadLastAbleState p10"

    .line 799
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 806
    :goto_9
    invoke-static {p0}, Lcom/amap/api/col/3l/fk;->b(Landroid/content/Context;)V

    :try_start_a
    const-string v4, "13S_mlpl"

    const/4 v5, 0x0

    .line 812
    invoke-static {p0, v2, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 813
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 814
    invoke-static {v4}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 815
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 816
    invoke-static {p0, v5}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;Lorg/json/JSONArray;)Z

    move-result v4

    sput-boolean v4, Lcom/autonavi/aps/amapapi/utils/a;->G:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_a

    :catchall_a
    move-exception v4

    const-string v5, "loadLastAbleState p11"

    .line 819
    invoke-static {v4, v1, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_a
    :try_start_b
    const-string v4, "197a"

    .line 825
    invoke-static {p0, v2, v4, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "197dv"

    .line 826
    invoke-static {p0, v2, v5, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "197tv"

    .line 827
    invoke-static {p0, v2, v6, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v4, :cond_3

    .line 831
    sget-object v4, Lcom/autonavi/aps/amapapi/utils/b;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 832
    sget-object v4, Lcom/autonavi/aps/amapapi/utils/b;->b:[Ljava/lang/String;

    array-length v5, v4

    :goto_b
    if-ge v3, v5, :cond_3

    aget-object v6, v4, v3

    .line 834
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 835
    sput-object v0, Lcom/autonavi/aps/amapapi/utils/b;->a:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :catchall_b
    move-exception v0

    const-string v3, "loadLastAbleState p12"

    .line 841
    invoke-static {v0, v1, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :try_start_c
    const-string v0, "1A6"

    .line 849
    sget-boolean v3, Lcom/autonavi/aps/amapapi/utils/a;->h:Z

    invoke-static {p0, v2, v0, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->h:Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    return-void

    :catchall_c
    move-exception p0

    const-string v0, "loadSdkEnableConfig p13"

    .line 851
    invoke-static {p0, v1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "197"

    .line 482
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "able"

    .line 484
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 485
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "197a"

    .line 486
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "197tv"

    const-string v2, "197dv"

    const-string v3, ""

    if-eqz v0, :cond_1

    :try_start_1
    const-string v0, "sv"

    .line 488
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 489
    invoke-static {p1, v2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "tv"

    .line 490
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 491
    invoke-static {p1, v1, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 493
    :cond_1
    invoke-static {p1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    invoke-static {p1, v1, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static c()I
    .locals 1

    .line 208
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 209
    sput v0, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    .line 211
    :cond_0
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->p:I

    return v0
.end method

.method public static c(Landroid/content/Context;)V
    .locals 2

    .line 949
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->c()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    .line 950
    sget-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->j:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/fu;->a(Z)V

    .line 951
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gy;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gy;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static c(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    const-string v0, "1A6"

    if-nez p0, :cond_0

    return-void

    .line 516
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v1, "ic"

    .line 518
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 519
    invoke-static {p0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p0

    .line 520
    invoke-static {p1, v0, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 521
    sput-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static d()J
    .locals 2

    .line 890
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->y:J

    return-wide v0
.end method

.method private static d(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    :try_start_0
    const-string v0, "13J"

    .line 1009
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "able"

    .line 1015
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 1016
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 1020
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    if-eqz v0, :cond_0

    const-string v0, "c"

    .line 1021
    sget v1, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    const-string v0, "t"

    .line 1022
    sget v1, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    :cond_0
    const-string p0, "13J_able"

    .line 1024
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string p0, "13J_c"

    .line 1025
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string p0, "13J_t"

    .line 1026
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    const-string p1, "AuthUtil"

    const-string v0, "loadConfigDataGpsGeoAble"

    .line 1033
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static e(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "re"

    .line 1283
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 1284
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/autonavi/aps/amapapi/utils/a;->c:Z

    const-string v0, "fr"

    .line 1285
    invoke-static {p1, v0, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "AuthUtil"

    const-string v0, "checkReLocationAble"

    .line 1288
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e()Z
    .locals 1

    .line 899
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->x:Z

    return v0
.end method

.method private static f(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    :try_start_0
    const-string v0, "15O"

    .line 1347
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "able"

    .line 1349
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1350
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "fl"

    .line 1352
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1353
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1354
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "iv"

    const/16 v1, 0x1e

    .line 1360
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    mul-int/lit16 p0, p0, 0x3e8

    int-to-long v0, p0

    sput-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x1

    .line 1363
    sput-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    :goto_0
    const-string p0, "awsi"

    .line 1365
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    invoke-static {p1, p0, v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static f()Z
    .locals 1

    .line 926
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->z:Z

    return v0
.end method

.method public static g()D
    .locals 2

    .line 934
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->A:D

    return-wide v0
.end method

.method private static g(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "17Y"

    .line 1441
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "able"

    .line 1444
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1445
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->d:Z

    const-string v2, "17ya"

    .line 1446
    invoke-static {p1, v2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v0, "mup"

    .line 1447
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1448
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->e:Z

    const-string v1, "17ym"

    .line 1449
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string v0, "max"

    const/16 v1, 0x14

    .line 1450
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_1

    const-string v1, "17yx"

    .line 1452
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    mul-int/lit16 v0, v0, 0x400

    .line 1453
    sput v0, Lcom/autonavi/aps/amapapi/utils/a;->f:I

    :cond_1
    const-string v0, "inv"

    const/4 v1, 0x3

    .line 1455
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_2

    const-string v0, "17yi"

    .line 1457
    invoke-static {p1, v0, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    mul-int/lit8 p0, p0, 0x3c

    mul-int/lit8 p0, p0, 0x3c

    mul-int/lit16 p0, p0, 0x3e8

    .line 1458
    sput p0, Lcom/autonavi/aps/amapapi/utils/a;->g:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method private static h(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 5

    :try_start_0
    const-string v0, "15U"

    .line 1475
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "able"

    .line 1477
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 1478
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "yn"

    .line 1479
    sget v2, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "sysTime"

    .line 1480
    sget-wide v3, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    invoke-virtual {p0, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    sput-wide v2, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    const-string p0, "15ua"

    .line 1481
    invoke-static {p1, p0, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    const-string p0, "15un"

    .line 1482
    invoke-static {p1, p0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V

    const-string p0, "15ust"

    .line 1483
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    invoke-static {p1, p0, v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static h()Z
    .locals 1

    .line 976
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->B:Z

    return v0
.end method

.method public static i()I
    .locals 1

    .line 984
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->C:I

    return v0
.end method

.method private static i(Lorg/json/JSONObject;Landroid/content/SharedPreferences$Editor;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "17J"

    .line 1503
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "able"

    .line 1505
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1506
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 1507
    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->L:Z

    const-string v2, "ok9"

    .line 1508
    invoke-static {p1, v2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    if-eqz v0, :cond_1

    const-string v0, "auth"

    .line 1511
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "ht"

    .line 1512
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1513
    sput-object v2, Lcom/autonavi/aps/amapapi/utils/a;->O:Ljava/lang/String;

    const-string v3, "ok11"

    .line 1514
    invoke-static {p1, v3, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 1516
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    const-string v0, "nr"

    .line 1517
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1518
    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->N:Z

    const-string v0, "tm"

    .line 1519
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1520
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1521
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_1

    const/16 v0, 0x14

    if-ge p0, v0, :cond_1

    .line 1523
    sput p0, Lcom/autonavi/aps/amapapi/utils/a;->M:I

    const-string v0, "ok10"

    .line 1524
    invoke-static {p1, v0, p0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static j()I
    .locals 1

    .line 998
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->D:I

    return v0
.end method

.method public static k()Z
    .locals 1

    .line 1084
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->F:Z

    return v0
.end method

.method public static l()Z
    .locals 1

    .line 1099
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->G:Z

    return v0
.end method

.method public static m()Z
    .locals 1

    .line 1268
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->c:Z

    return v0
.end method

.method public static n()Z
    .locals 1

    .line 1304
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->H:Z

    return v0
.end method

.method public static o()J
    .locals 2

    .line 1337
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->I:J

    return-wide v0
.end method

.method public static p()Z
    .locals 1

    .line 1405
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->N:Z

    return v0
.end method

.method public static q()Z
    .locals 1

    .line 1410
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->L:Z

    return v0
.end method

.method public static r()Ljava/lang/String;
    .locals 1

    .line 1418
    sget-object v0, Lcom/autonavi/aps/amapapi/utils/a;->O:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static s()Z
    .locals 1

    .line 1544
    sget-boolean v0, Lcom/autonavi/aps/amapapi/utils/a;->J:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static t()I
    .locals 1

    .line 1553
    sget v0, Lcom/autonavi/aps/amapapi/utils/a;->K:I

    return v0
.end method

.method public static u()J
    .locals 2

    .line 1562
    sget-wide v0, Lcom/autonavi/aps/amapapi/utils/a;->P:J

    return-wide v0
.end method
