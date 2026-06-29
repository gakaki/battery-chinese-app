.class public Lcom/amap/api/location/AMapLocationClientOption;
.super Ljava/lang/Object;
.source "AMapLocationClientOption.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;,
        Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;,
        Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;,
        Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/location/AMapLocationClientOption;",
            ">;"
        }
    .end annotation
.end field

.field public static OPEN_ALWAYS_SCAN_WIFI:Z = false

.field public static SCAN_WIFI_INTERVAL:J = 0x0L

.field static a:Ljava/lang/String; = null

.field private static d:I = 0x0

.field private static e:I = 0x1

.field private static f:I = 0x2

.field private static g:I = 0x4

.field private static p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;


# instance fields
.field private A:Z

.field private B:I

.field private C:I

.field private D:Z

.field private E:Z

.field private F:Z

.field private G:Z

.field private H:F

.field private I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

.field b:Z

.field c:Ljava/lang/String;

.field private h:J

.field private i:J

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:Z

.field private n:Z

.field private o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:Z

.field private w:Z

.field private x:J

.field private y:J

.field private z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 72
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->HTTP:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    sput-object v0, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    const-string v0, ""

    sput-object v0, Lcom/amap/api/location/AMapLocationClientOption;->a:Ljava/lang/String;

    .line 1272
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption$1;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption$1;-><init>()V

    sput-object v0, Lcom/amap/api/location/AMapLocationClientOption;->CREATOR:Landroid/os/Parcelable$Creator;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/amap/api/location/AMapLocationClientOption;->OPEN_ALWAYS_SCAN_WIFI:Z

    const-wide/16 v0, 0x7530

    sput-wide v0, Lcom/amap/api/location/AMapLocationClientOption;->SCAN_WIFI_INTERVAL:J

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 1222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7d0

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 39
    sget v0, Lcom/autonavi/aps/amapapi/utils/b;->i:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    .line 68
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    const-wide/16 v2, 0x7530

    iput-wide v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    iput-wide v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    .line 129
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    const/16 v2, 0x5dc

    iput v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    const v2, 0x1499700

    iput v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->C:I

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->b:Z

    iput-object v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->c:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 7

    .line 1230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7d0

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 39
    sget v0, Lcom/autonavi/aps/amapapi/utils/b;->i:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    .line 68
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    const-wide/16 v2, 0x7530

    iput-wide v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    iput-wide v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    .line 129
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    const/16 v2, 0x5dc

    iput v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    const v2, 0x1499700

    iput v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->C:I

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    const/4 v2, 0x0

    iput v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->b:Z

    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->c:Ljava/lang/String;

    .line 1231
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 1232
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    .line 1233
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    .line 1234
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    .line 1235
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    .line 1236
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    .line 1237
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :goto_4
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    .line 1238
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_5

    .line 1239
    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    goto :goto_5

    :cond_5
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->values()[Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v5

    aget-object v3, v5, v3

    :goto_5
    iput-object v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 1241
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    goto :goto_6

    :cond_6
    const/4 v3, 0x0

    :goto_6
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    .line 1242
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_7

    const/4 v3, 0x1

    goto :goto_7

    :cond_7
    const/4 v3, 0x0

    :goto_7
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    .line 1243
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_8

    const/4 v3, 0x1

    goto :goto_8

    :cond_8
    const/4 v3, 0x0

    :goto_8
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    .line 1244
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_9

    const/4 v3, 0x1

    goto :goto_9

    :cond_9
    const/4 v3, 0x0

    :goto_9
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    .line 1245
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_a

    const/4 v3, 0x1

    goto :goto_a

    :cond_a
    const/4 v3, 0x0

    :goto_a
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    .line 1246
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_b

    const/4 v3, 0x1

    goto :goto_b

    :cond_b
    const/4 v3, 0x0

    :goto_b
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    .line 1247
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_c

    const/4 v3, 0x1

    goto :goto_c

    :cond_c
    const/4 v3, 0x0

    :goto_c
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    .line 1248
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_d

    const/4 v3, 0x1

    goto :goto_d

    :cond_d
    const/4 v3, 0x0

    :goto_d
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    .line 1249
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_e

    const/4 v3, 0x1

    goto :goto_e

    :cond_e
    const/4 v3, 0x0

    :goto_e
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    .line 1250
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_f

    const/4 v3, 0x1

    goto :goto_f

    :cond_f
    const/4 v3, 0x0

    :goto_f
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    .line 1251
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    if-eqz v3, :cond_10

    const/4 v3, 0x1

    goto :goto_10

    :cond_10
    const/4 v3, 0x0

    :goto_10
    iput-boolean v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    .line 1253
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    .line 1255
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v4, :cond_11

    .line 1256
    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->HTTP:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    goto :goto_11

    :cond_11
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->values()[Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    move-result-object v5

    aget-object v3, v5, v3

    :goto_11
    sput-object v3, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    .line 1258
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v4, :cond_12

    .line 1259
    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    goto :goto_12

    :cond_12
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->values()[Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v5

    aget-object v3, v5, v3

    :goto_12
    iput-object v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 1261
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    iput v3, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    .line 1262
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-ne v3, v4, :cond_13

    goto :goto_13

    .line 1263
    :cond_13
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;->values()[Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    move-result-object v2

    aget-object v2, v2, v3

    :goto_13
    iput-object v2, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    .line 1264
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    if-eqz v2, :cond_14

    const/4 v0, 0x1

    :cond_14
    sput-boolean v0, Lcom/amap/api/location/AMapLocationClientOption;->OPEN_ALWAYS_SCAN_WIFI:Z

    .line 1265
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocationClientOption;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 2

    .line 1114
    iget-wide v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 1115
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    .line 1116
    iget-object v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 1117
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    .line 1118
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    .line 1119
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    .line 1120
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    .line 1121
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    .line 1122
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    .line 1123
    iget-wide v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    .line 1124
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    .line 1125
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    .line 1126
    iget-boolean v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    .line 1127
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isSensorEnable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    .line 1128
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isWifiScan()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    .line 1129
    iget-wide v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    .line 1130
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationProtocol()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationProtocol(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;)V

    .line 1131
    iget-object v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 1132
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->isDownloadCoordinateConvertLibrary()Z

    move-result v0

    invoke-static {v0}, Lcom/amap/api/location/AMapLocationClientOption;->setDownloadCoordinateConvertLibrary(Z)V

    .line 1133
    iget v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    iput v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    .line 1134
    iget-object v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    iput-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    .line 1135
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->isOpenAlwaysScanWifi()Z

    move-result v0

    invoke-static {v0}, Lcom/amap/api/location/AMapLocationClientOption;->setOpenAlwaysScanWifi(Z)V

    .line 1136
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getScanWifiInterval()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setScanWifiInterval(J)V

    .line 1137
    iget-wide v0, p1, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    iput-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    .line 1138
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheTimeOut()I

    move-result v0

    iput v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->C:I

    .line 1139
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    .line 1140
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBackTime()I

    move-result v0

    iput v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    .line 1141
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isSelfStartServiceEnable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    .line 1142
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isNoLocReqCgiEnable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    .line 1143
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isSysNetworkLocEnable()Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    return-object p0
.end method

.method public static getAPIKEY()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static isDownloadCoordinateConvertLibrary()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isOpenAlwaysScanWifi()Z
    .locals 1

    sget-boolean v0, Lcom/amap/api/location/AMapLocationClientOption;->OPEN_ALWAYS_SCAN_WIFI:Z

    return v0
.end method

.method public static setDownloadCoordinateConvertLibrary(Z)V
    .locals 0

    return-void
.end method

.method public static setLocationProtocol(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;)V
    .locals 0

    sput-object p0, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    return-void
.end method

.method public static setOpenAlwaysScanWifi(Z)V
    .locals 0

    sput-boolean p0, Lcom/amap/api/location/AMapLocationClientOption;->OPEN_ALWAYS_SCAN_WIFI:Z

    return-void
.end method

.method public static setScanWifiInterval(J)V
    .locals 0

    sput-wide p0, Lcom/amap/api/location/AMapLocationClientOption;->SCAN_WIFI_INTERVAL:J

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/location/AMapLocationClientOption;
    .locals 1

    .line 766
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 768
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 770
    :goto_0
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    invoke-direct {v0, p0}, Lcom/amap/api/location/AMapLocationClientOption;->a(Lcom/amap/api/location/AMapLocationClientOption;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCacheCallBack()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    return v0
.end method

.method public getCacheCallBackTime()I
    .locals 1

    iget v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    return v0
.end method

.method public getCacheTimeOut()I
    .locals 1

    iget v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->C:I

    return v0
.end method

.method public getDeviceModeDistanceFilter()F
    .locals 1

    iget v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    return v0
.end method

.method public getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-object v0
.end method

.method public getGpsFirstTimeout()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    return-wide v0
.end method

.method public getHttpTimeOut()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    return-wide v0
.end method

.method public getInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    return-wide v0
.end method

.method public getLastLocationLifeCycle()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    return-wide v0
.end method

.method public getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    return-object v0
.end method

.method public getLocationProtocol()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;
    .locals 1

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    return-object v0
.end method

.method public getLocationPurpose()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    return-object v0
.end method

.method public getScanWifiInterval()J
    .locals 2

    sget-wide v0, Lcom/amap/api/location/AMapLocationClientOption;->SCAN_WIFI_INTERVAL:J

    return-wide v0
.end method

.method public isBeidouFirst()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    return v0
.end method

.method public isGpsFirst()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    return v0
.end method

.method public isKillProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    return v0
.end method

.method public isLocationCacheEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    return v0
.end method

.method public isMockEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    return v0
.end method

.method public isNeedAddress()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    return v0
.end method

.method public isNoLocReqCgiEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    return v0
.end method

.method public isOffset()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    return v0
.end method

.method public isOnceLocation()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    return v0
.end method

.method public isOnceLocationLatest()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    return v0
.end method

.method public isSelfStartServiceEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    return v0
.end method

.method public isSensorEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    return v0
.end method

.method public isSysNetworkLocEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    return v0
.end method

.method public isWifiActiveScan()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    return v0
.end method

.method public isWifiScan()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    return v0
.end method

.method public setBeidouFirst(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    return-object p0
.end method

.method public setCacheCallBack(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    return-void
.end method

.method public setCacheCallBackTime(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    return-void
.end method

.method public setCacheTimeOut(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->C:I

    return-void
.end method

.method public setDeviceModeDistanceFilter(F)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    const/4 p1, 0x0

    :cond_0
    iput p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    return-object p0
.end method

.method public setGeoLanguage(Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-object p0
.end method

.method public setGpsFirst(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    return-object p0
.end method

.method public setGpsFirstTimeout(J)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 3

    const-wide/16 v0, 0x1388

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    move-wide p1, v0

    :cond_0
    const-wide/16 v0, 0x7530

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    move-wide p1, v0

    :cond_1
    iput-wide p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    return-object p0
.end method

.method public setHttpTimeOut(J)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    return-object p0
.end method

.method public setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 3

    const-wide/16 v0, 0x320

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    move-wide p1, v0

    :cond_0
    iput-wide p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    return-object p0
.end method

.method public setKillProcess(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    return-object p0
.end method

.method public setLastLocationLifeCycle(J)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    return-object p0
.end method

.method public setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    return-object p0
.end method

.method public setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    return-object p0
.end method

.method public setLocationPurpose(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 4

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    if-eqz p1, :cond_5

    .line 1036
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$2;->a:[I

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto/16 :goto_0

    :cond_0
    sget p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    sget v2, Lcom/amap/api/location/AMapLocationClientOption;->g:I

    and-int v3, p1, v2

    if-nez v3, :cond_1

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->b:Z

    or-int/2addr p1, v2

    sput p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    const-string p1, "sport"

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->c:Ljava/lang/String;

    .line 1078
    :cond_1
    sget-object p1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    goto :goto_0

    :cond_2
    sget p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    sget v2, Lcom/amap/api/location/AMapLocationClientOption;->f:I

    and-int v3, p1, v2

    if-nez v3, :cond_3

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->b:Z

    or-int/2addr p1, v2

    sput p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    const-string p1, "transport"

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->c:Ljava/lang/String;

    .line 1061
    :cond_3
    sget-object p1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    goto :goto_0

    .line 1038
    :cond_4
    sget-object p1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    iput-boolean v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    sget p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    sget v0, Lcom/amap/api/location/AMapLocationClientOption;->e:I

    and-int v2, p1, v0

    if-nez v2, :cond_5

    iput-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->b:Z

    or-int/2addr p1, v0

    sput p1, Lcom/amap/api/location/AMapLocationClientOption;->d:I

    const-string p1, "signin"

    iput-object p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->c:Ljava/lang/String;

    :cond_5
    :goto_0
    return-object p0
.end method

.method public setMockEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    return-object p0
.end method

.method public setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    return-object p0
.end method

.method public setNoLocReqCgiEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    return-void
.end method

.method public setOffset(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    return-object p0
.end method

.method public setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    return-object p0
.end method

.method public setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    return-object p0
.end method

.method public setSelfStartServiceEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    return-void
.end method

.method public setSensorEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    return-object p0
.end method

.method public setSysNetworkLocEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    return-void
.end method

.method public setWifiActiveScan(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    return-object p0
.end method

.method public setWifiScan(Z)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    :goto_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "interval:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 1150
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isOnceLocation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    .line 1151
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#locationMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 1152
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#locationProtocol:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    .line 1153
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isMockEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    .line 1154
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isKillProcess:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    .line 1156
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isGpsFirst:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    .line 1157
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isBeidouFirst:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    .line 1158
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isSelfStartServiceEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    .line 1159
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#noLocReqCgiEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    .line 1160
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#sysNetworkLocEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    .line 1161
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isNeedAddress:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    .line 1162
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isWifiActiveScan:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    .line 1163
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#wifiScan:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    .line 1164
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#httpTimeOut:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    .line 1165
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isLocationCacheEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    .line 1166
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#isOnceLocationLatest:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    .line 1167
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#sensorEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    .line 1168
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#geoLanguage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 1169
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#locationPurpose:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    .line 1170
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#callback:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->A:Z

    .line 1171
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#time:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->B:I

    .line 1172
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1174
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->h:J

    .line 1191
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->i:J

    .line 1192
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->j:Z

    .line 1193
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->k:Z

    .line 1194
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->l:Z

    .line 1195
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->m:Z

    .line 1196
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->n:Z

    .line 1197
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-object p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->o:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    const/4 v0, -0x1

    if-nez p2, :cond_0

    const/4 p2, -0x1

    goto :goto_0

    .line 1198
    :cond_0
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->ordinal()I

    move-result p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->q:Z

    .line 1199
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->r:Z

    .line 1200
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->D:Z

    .line 1201
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->E:Z

    .line 1202
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->F:Z

    .line 1203
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->G:Z

    .line 1204
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->s:Z

    .line 1205
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->t:Z

    .line 1206
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->u:Z

    .line 1207
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->v:Z

    .line 1208
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->w:Z

    .line 1209
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-wide v1, p0, Lcom/amap/api/location/AMapLocationClientOption;->x:J

    .line 1210
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    sget-object p2, Lcom/amap/api/location/AMapLocationClientOption;->p:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    if-nez p2, :cond_1

    const/4 p2, -0x1

    goto :goto_1

    .line 1211
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationProtocol()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->ordinal()I

    move-result p2

    :goto_1
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->z:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    if-nez p2, :cond_2

    const/4 p2, -0x1

    goto :goto_2

    .line 1212
    :cond_2
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->ordinal()I

    move-result p2

    :goto_2
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->H:F

    .line 1213
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-object p2, p0, Lcom/amap/api/location/AMapLocationClientOption;->I:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;

    if-nez p2, :cond_3

    goto :goto_3

    .line 1214
    :cond_3
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationPurpose;->ordinal()I

    move-result v0

    :goto_3
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    sget-boolean p2, Lcom/amap/api/location/AMapLocationClientOption;->OPEN_ALWAYS_SCAN_WIFI:Z

    .line 1215
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v0, p0, Lcom/amap/api/location/AMapLocationClientOption;->y:J

    .line 1216
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method
