.class public Lcom/amap/api/location/CoordinateConverter;
.super Ljava/lang/Object;
.source "CoordinateConverter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/location/CoordinateConverter$CoordType;
    }
.end annotation


# static fields
.field private static b:I = 0x0

.field private static c:I = 0x1

.field private static d:I = 0x2

.field private static e:I = 0x4

.field private static f:I = 0x8

.field private static g:I = 0x10

.field private static h:I = 0x20

.field private static i:I = 0x40


# instance fields
.field a:Lcom/amap/api/location/DPoint;

.field private j:Landroid/content/Context;

.field private k:Lcom/amap/api/location/CoordinateConverter$CoordType;

.field private l:Lcom/amap/api/location/DPoint;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->k:Lcom/amap/api/location/CoordinateConverter$CoordType;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    iput-object p1, p0, Lcom/amap/api/location/CoordinateConverter;->j:Landroid/content/Context;

    return-void
.end method

.method public static calculateLineDistance(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F
    .locals 0

    .line 264
    :try_start_0
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isAMapDataAvailable(DD)Z
    .locals 0

    .line 252
    invoke-static {p0, p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public declared-synchronized convert()Lcom/amap/api/location/DPoint;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->k:Lcom/amap/api/location/CoordinateConverter$CoordType;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    if-eqz v0, :cond_a

    .line 161
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_9

    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 162
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v0

    const-wide v2, -0x3f99800000000000L    # -180.0

    cmpg-double v4, v0, v2

    if-ltz v4, :cond_9

    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 165
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v0

    const-wide v2, 0x4056800000000000L    # 90.0

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_8

    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 166
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v0

    const-wide v2, -0x3fa9800000000000L    # -90.0

    cmpg-double v4, v0, v2

    if-ltz v4, :cond_8

    .line 171
    sget-object v0, Lcom/amap/api/location/CoordinateConverter$1;->a:[I

    iget-object v1, p0, Lcom/amap/api/location/CoordinateConverter;->k:Lcom/amap/api/location/CoordinateConverter$CoordType;

    invoke-virtual {v1}, Lcom/amap/api/location/CoordinateConverter$CoordType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->i:I

    and-int v5, v0, v4

    if-nez v5, :cond_0

    const-string v3, "gps"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->j:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 226
    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/e;->a(Landroid/content/Context;Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    goto/16 :goto_6

    :pswitch_1
    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->h:I

    and-int v5, v0, v4

    if-nez v5, :cond_1

    const-string v3, "google"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    goto/16 :goto_6

    :pswitch_2
    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->g:I

    and-int v5, v0, v4

    if-nez v5, :cond_2

    const-string v3, "aliyun"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    goto :goto_6

    :pswitch_3
    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->f:I

    and-int v5, v0, v4

    if-nez v5, :cond_3

    const-string v3, "sosomap"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    goto :goto_6

    :pswitch_4
    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->e:I

    and-int v5, v0, v4

    if-nez v5, :cond_4

    const-string v3, "mapabc"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    goto :goto_6

    :pswitch_5
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->j:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 181
    invoke-static {v0, v4}, Lcom/autonavi/aps/amapapi/utils/e;->b(Landroid/content/Context;Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->d:I

    and-int v5, v0, v4

    if-nez v5, :cond_5

    const-string v3, "mapbar"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_6

    :pswitch_6
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;

    .line 173
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/e;->a(Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;

    sget v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    sget v4, Lcom/amap/api/location/CoordinateConverter;->c:I

    and-int v5, v0, v4

    if-nez v5, :cond_5

    const-string v3, "baidu"

    or-int/2addr v0, v4

    sput v0, Lcom/amap/api/location/CoordinateConverter;->b:I

    goto :goto_6

    :cond_5
    :goto_5
    const/4 v1, 0x0

    :goto_6
    if-eqz v1, :cond_7

    .line 232
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 233
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "amap_loc_coordinate"

    .line 234
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6
    iget-object v1, p0, Lcom/amap/api/location/CoordinateConverter;->j:Landroid/content/Context;

    const-string v2, "O021"

    .line 236
    invoke-static {v1, v2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_7
    iget-object v0, p0, Lcom/amap/api/location/CoordinateConverter;->a:Lcom/amap/api/location/DPoint;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    monitor-exit p0

    return-object v0

    .line 167
    :cond_8
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u8bf7\u4f20\u5165\u5408\u7406\u7eac\u5ea6"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u8bf7\u4f20\u5165\u5408\u7406\u7ecf\u5ea6"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 159
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u8f6c\u6362\u5750\u6807\u6e90\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\u8f6c\u6362\u5750\u6807\u7c7b\u578b\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public declared-synchronized coord(Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/CoordinateConverter;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_2

    .line 133
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_1

    .line 134
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v0

    const-wide v2, -0x3f99800000000000L    # -180.0

    cmpg-double v4, v0, v2

    if-ltz v4, :cond_1

    .line 137
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v0

    const-wide v2, 0x4056800000000000L    # 90.0

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_0

    .line 138
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v0

    const-wide v2, -0x3fa9800000000000L    # -90.0

    cmpg-double v4, v0, v2

    if-ltz v4, :cond_0

    iput-object p1, p0, Lcom/amap/api/location/CoordinateConverter;->l:Lcom/amap/api/location/DPoint;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    monitor-exit p0

    return-object p0

    .line 139
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u8bf7\u4f20\u5165\u5408\u7406\u7eac\u5ea6"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 135
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u8bf7\u4f20\u5165\u5408\u7406\u7ecf\u5ea6"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 131
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4f20\u5165\u7ecf\u7eac\u5ea6\u5bf9\u8c61\u4e3a\u7a7a"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized from(Lcom/amap/api/location/CoordinateConverter$CoordType;)Lcom/amap/api/location/CoordinateConverter;
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/amap/api/location/CoordinateConverter;->k:Lcom/amap/api/location/CoordinateConverter$CoordType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
