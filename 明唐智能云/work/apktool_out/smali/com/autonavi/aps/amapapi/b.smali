.class public final Lcom/autonavi/aps/amapapi/b;
.super Ljava/lang/Object;
.source "Aps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/aps/amapapi/b$a;
    }
.end annotation


# static fields
.field static C:I = -0x1

.field public static F:[Ljava/lang/String; = null

.field public static G:Ljava/lang/String; = null

.field private static M:Z = false

.field private static volatile S:Z


# instance fields
.field A:Lcom/autonavi/aps/amapapi/restruct/b;

.field B:Z

.field D:Lcom/autonavi/aps/amapapi/filters/a;

.field E:Ljava/lang/String;

.field H:Z

.field I:Landroid/content/IntentFilter;

.field J:Landroid/location/LocationManager;

.field private K:I

.field private L:Ljava/lang/String;

.field private N:Ljava/lang/String;

.field private O:Z

.field private P:Landroid/os/Handler;

.field private Q:Lcom/autonavi/aps/amapapi/restruct/g;

.field private R:Ljava/lang/String;

.field private T:Lcom/autonavi/aps/amapapi/c;

.field a:Landroid/content/Context;

.field b:Landroid/net/ConnectivityManager;

.field c:Lcom/autonavi/aps/amapapi/restruct/i;

.field d:Lcom/autonavi/aps/amapapi/restruct/e;

.field e:Lcom/autonavi/aps/amapapi/storage/a;

.field f:Lcom/autonavi/aps/amapapi/trans/e;

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;"
        }
    .end annotation
.end field

.field h:Lcom/autonavi/aps/amapapi/b$a;

.field i:Lcom/amap/api/location/AMapLocationClientOption;

.field j:Lcom/autonavi/aps/amapapi/model/a;

.field k:J

.field l:Lcom/autonavi/aps/amapapi/trans/f;

.field m:Z

.field n:Lcom/autonavi/aps/amapapi/trans/c;

.field o:Ljava/lang/StringBuilder;

.field p:Z

.field q:Z

.field r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

.field s:Z

.field t:Z

.field u:Landroid/net/wifi/WifiInfo;

.field v:Z

.field w:Ljava/lang/StringBuilder;

.field x:Z

.field public y:Z

.field z:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 159
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/autonavi/aps/amapapi/b;->F:[Ljava/lang/String;

    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    .line 163
    sput-object v0, Lcom/autonavi/aps/amapapi/b;->G:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1817
    sput-boolean v0, Lcom/autonavi/aps/amapapi/b;->S:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 4

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 63
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 67
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 71
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 75
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    .line 82
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    .line 86
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 90
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    .line 91
    new-instance v1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 92
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    const-wide/16 v1, 0x0

    .line 97
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    const/4 v1, 0x0

    .line 101
    iput v1, p0, Lcom/autonavi/aps/amapapi/b;->K:I

    .line 102
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    .line 103
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->m:Z

    .line 104
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 105
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    .line 106
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    .line 107
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    .line 108
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    .line 109
    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v3, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 115
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    .line 119
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    .line 120
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->u:Landroid/net/wifi/WifiInfo;

    .line 121
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->v:Z

    .line 123
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    .line 124
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    .line 125
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->x:Z

    .line 132
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->y:Z

    const/16 v3, 0xc

    .line 138
    iput v3, p0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 142
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->O:Z

    .line 147
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    .line 152
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->B:Z

    .line 156
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    .line 157
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->E:Ljava/lang/String;

    .line 167
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->H:Z

    .line 706
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->I:Landroid/content/IntentFilter;

    .line 763
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->J:Landroid/location/LocationManager;

    .line 172
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/b;->H:Z

    return-void
.end method

.method private static a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 2012
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 2013
    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 2014
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    const/16 p1, 0xf

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    const/16 p1, 0x867

    .line 2016
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    :cond_0
    return-object v0
.end method

.method private a(Lcom/autonavi/aps/amapapi/model/a;Lcom/amap/api/col/3l/ie;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    const/4 v0, 0x4

    const-string v1, "#0403"

    if-eqz p2, :cond_4

    .line 1227
    :try_start_0
    iget-object v2, p2, Lcom/amap/api/col/3l/ie;->a:[B

    if-eqz v2, :cond_4

    iget-object v2, p2, Lcom/amap/api/col/3l/ie;->a:[B

    array-length v2, v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1239
    :cond_0
    new-instance v2, Lcom/autonavi/aps/amapapi/trans/e;

    invoke-direct {v2}, Lcom/autonavi/aps/amapapi/trans/e;-><init>()V

    .line 1241
    new-instance v3, Ljava/lang/String;

    iget-object v4, p2, Lcom/amap/api/col/3l/ie;->a:[B

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v4, "\"status\":\"0\""

    .line 1242
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1243
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-virtual {v2, v3, v4, p2, p3}, Lcom/autonavi/aps/amapapi/trans/e;->a(Ljava/lang/String;Landroid/content/Context;Lcom/amap/api/col/3l/ie;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1244
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1

    :cond_1
    const-string p2, "</body></html>"

    .line 1247
    invoke-virtual {v3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    const/4 p2, 0x5

    .line 1248
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 1249
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/ConnectivityManager;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "#0501"

    .line 1250
    invoke-virtual {p3, p2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1251
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u60a8\u8fde\u63a5\u7684\u662f\u4e00\u4e2a\u9700\u8981\u767b\u5f55\u7684\u7f51\u7edc\uff0c\u8bf7\u786e\u8ba4\u5df2\u7ecf\u767b\u5165\u7f51\u7edc#0501"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x803

    .line 1252
    invoke-static {v2, p2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    const-string p2, "#0502"

    .line 1254
    invoke-virtual {p3, p2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1255
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u8bf7\u6c42\u53ef\u80fd\u88ab\u52ab\u6301\u4e86#0502"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x804

    .line 1256
    invoke-static {v2, p2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 1258
    :goto_0
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1

    :cond_3
    return-object v2

    .line 1228
    :cond_4
    :goto_1
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 1229
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u6c42\u5f02\u5e38#0403"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1230
    invoke-virtual {p3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1231
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    .line 1232
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    if-eqz p2, :cond_5

    .line 1234
    iget-object p2, p2, Lcom/amap/api/col/3l/ie;->d:Ljava/lang/String;

    const/16 v2, 0x7f9

    invoke-static {p2, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-object p1

    :catchall_0
    move-exception p2

    .line 1262
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string v0, "Aps"

    const-string v2, "checkResponseEntity"

    .line 1263
    invoke-static {p2, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1264
    invoke-virtual {p3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1265
    iget-object p3, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "check response exception ex is"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1266
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1
.end method

.method private a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 2

    if-nez p1, :cond_0

    .line 1116
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0x2bc

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1118
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1120
    :goto_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1121
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->o()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method private a(J)Z
    .locals 5

    .line 737
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->O:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 738
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->O:Z

    return v2

    .line 742
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    sub-long/2addr v3, p1

    const-wide/16 p1, 0x320

    cmp-long v0, v3, p1

    if-gez v0, :cond_2

    const-wide/16 p1, 0x0

    .line 746
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 747
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide p1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v3

    sub-long/2addr p1, v3

    :cond_1
    const-wide/16 v3, 0x2710

    cmp-long v0, p1, v3

    if-gtz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 11

    const-string v0, "FAIL"

    .line 1306
    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->R:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1307
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fm;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fm;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/fv;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->R:Ljava/lang/String;

    .line 1309
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "#id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->R:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1314
    :catchall_0
    new-instance v1, Lcom/autonavi/aps/amapapi/model/a;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 1321
    :try_start_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->m()[B

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1332
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    .line 1333
    invoke-virtual {p2, v4, v5}, Lcom/autonavi/aps/amapapi/a;->a(J)V

    const/4 v10, 0x0

    .line 1338
    :try_start_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/b;->c(Landroid/content/Context;)V

    .line 1341
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->a()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->b()Ljava/lang/String;

    move-result-object v8

    move v9, p1

    invoke-virtual/range {v4 .. v9}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;Z)Lcom/autonavi/aps/amapapi/trans/d;

    move-result-object p1

    .line 1347
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getURL()Ljava/lang/String;

    .line 1348
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getIPV6URL()Ljava/lang/String;

    move-result-object v4

    .line 1351
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;)V

    .line 1354
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_1

    const-string v5, "dualstack"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 1370
    :goto_0
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    .line 1371
    invoke-static {}, Lcom/amap/api/col/3l/fk;->a()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-static {}, Lcom/amap/api/col/3l/fk;->c()Z

    move-result v7

    if-eqz v7, :cond_2

    if-eqz v4, :cond_2

    .line 1372
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    .line 1374
    :cond_2
    invoke-static {}, Lcom/amap/api/col/3l/fk;->b()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1376
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v3

    invoke-virtual {v3, p1, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/d;I)Ljava/lang/String;

    move-result-object v3

    .line 1379
    :cond_3
    sget v4, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne v5, v4, :cond_4

    const-string v4, "v6"

    goto :goto_1

    :cond_4
    const-string v4, "v4"

    :goto_1
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->a(Ljava/lang/String;)V

    .line 1380
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    invoke-virtual {v4, p1}, Lcom/autonavi/aps/amapapi/trans/c;->a(Lcom/autonavi/aps/amapapi/trans/d;)Lcom/amap/api/col/3l/ie;

    move-result-object p1

    .line 1381
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v7

    .line 1382
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 1383
    iget-boolean v4, p1, Lcom/amap/api/col/3l/ie;->f:Z

    if-nez v4, :cond_5

    .line 1385
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v6, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    goto :goto_2

    .line 1388
    :cond_5
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v10, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    .line 1389
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    :goto_2
    const-string v4, "SUCCESS"

    if-eqz p1, :cond_8

    .line 1396
    :try_start_3
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 1397
    iget-boolean v5, p1, Lcom/amap/api/col/3l/ie;->f:Z

    if-nez v5, :cond_7

    .line 1399
    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/a;->b(Ljava/lang/String;)V

    .line 1400
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->c(Ljava/lang/String;)V

    goto :goto_3

    .line 1403
    :cond_7
    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/a;->b(Ljava/lang/String;)V

    .line 1404
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->c(Ljava/lang/String;)V

    .line 1409
    :cond_8
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->d(Ljava/lang/String;)V

    .line 1486
    :goto_3
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    if-eqz v3, :cond_9

    .line 1487
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/c;->d()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1525
    :cond_9
    invoke-virtual {p2, v7, v8}, Lcom/autonavi/aps/amapapi/a;->b(J)V

    if-eqz p1, :cond_b

    .line 1535
    iget-object v0, p1, Lcom/amap/api/col/3l/ie;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 1536
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "#csid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lcom/amap/api/col/3l/ie;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1570
    :cond_a
    iget-object v0, p1, Lcom/amap/api/col/3l/ie;->d:Ljava/lang/String;

    .line 1571
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    goto :goto_4

    :cond_b
    move-object v0, v2

    .line 1577
    :goto_4
    invoke-direct {p0, v1, p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;Lcom/amap/api/col/3l/ie;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v3

    if-eqz v3, :cond_c

    return-object v3

    .line 1582
    :cond_c
    iget-object p1, p1, Lcom/amap/api/col/3l/ie;->a:[B

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/security/a;->b([B)[B

    move-result-object p1

    if-nez p1, :cond_d

    const/4 p1, 0x5

    .line 1584
    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string p1, "#0503"

    .line 1585
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1586
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u89e3\u5bc6\u6570\u636e\u5931\u8d25#0503"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1587
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    const/16 p1, 0x805

    .line 1588
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v1

    .line 1592
    :cond_d
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    invoke-virtual {v3, v1, p1, p2}, Lcom/autonavi/aps/amapapi/trans/e;->a(Lcom/autonavi/aps/amapapi/model/a;[BLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1594
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 1598
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 1599
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    const/16 v1, 0x80e

    .line 1600
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    goto :goto_5

    :cond_e
    const/16 v1, 0x80d

    .line 1602
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    :goto_5
    const/4 v0, 0x6

    .line 1605
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string v0, "#0601"

    .line 1606
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1607
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "location faile retype:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1608
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " rdesc:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1609
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_6

    :cond_f
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    :goto_6
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1608
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1610
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    .line 1611
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1

    .line 1622
    :cond_10
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/model/a;)V

    .line 1623
    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setOffset(Z)V

    .line 1624
    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->a(Z)V

    .line 1625
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->f(Ljava/lang/String;)V

    const-string p2, "new"

    .line 1630
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    .line 1631
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    .line 1632
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->a()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/autonavi/aps/amapapi/b;->E:Ljava/lang/String;

    return-object p1

    :catchall_1
    move-exception p1

    .line 1493
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    .line 1494
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->d(Ljava/lang/String;)V

    .line 1495
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v0

    sget v1, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-virtual {v0, v10, v1}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    const-string v0, "Aps"

    const-string v1, "getApsLoc req"

    .line 1497
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "/mobile/binary"

    .line 1498
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1499
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->d(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string p1, "#0401"

    .line 1500
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1501
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u672a\u8fde\u63a5\u5230\u7f51\u7edc\uff0c\u8bf7\u8fde\u63a5\u7f51\u7edc#0401"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 1502
    :cond_11
    instance-of v0, p1, Lcom/amap/api/col/3l/fi;

    const-string v1, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u6c42\u5f02\u5e38#0403"

    const-string v2, "#0403,"

    if-eqz v0, :cond_15

    .line 1503
    move-object v0, p1

    check-cast v0, Lcom/amap/api/col/3l/fi;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u7f51\u7edc\u5f02\u5e38\u72b6\u6001\u7801"

    .line 1504
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    const-string p1, "#0404"

    .line 1505
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1506
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u72b6\u6001\u7801\u9519\u8bef#0404"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->f()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 1508
    :cond_12
    invoke-virtual {v0}, Lcom/amap/api/col/3l/fi;->f()I

    move-result v0

    const/16 v3, 0x17

    if-eq v0, v3, :cond_14

    .line 1509
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    sub-long/2addr v3, v5

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/16 v5, 0x1f4

    cmp-long v0, v3, v5

    if-gez v0, :cond_13

    goto :goto_7

    .line 1513
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1514
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_14
    :goto_7
    const-string p1, "#0402"

    .line 1510
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1511
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u8fde\u63a5\u8d85\u65f6#0402"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 1518
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1519
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_8
    const/4 p1, 0x4

    .line 1521
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1522
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1

    :catchall_2
    move-exception p1

    const-string v0, "#0301"

    .line 1323
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1324
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "get parames error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x7ef

    .line 1325
    invoke-static {v3, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const/4 p1, 0x3

    .line 1326
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1327
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1
.end method

.method private b(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "EYW5kcm9pZC5wZXJtaXNzaW9uLldSSVRFX1NFQ1VSRV9TRVRUSU5HUw=="

    .line 1684
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 1686
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/b;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private c(Lcom/autonavi/aps/amapapi/a;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 777
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->h()I

    move-result v2

    .line 778
    iget-object v3, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v3

    .line 779
    iget-object v4, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/restruct/e;->f()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    .line 789
    iget-object v5, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v5, 0x1

    :goto_1
    const-string v8, ""

    const/4 v9, 0x0

    if-nez v3, :cond_11

    if-nez v4, :cond_11

    if-eqz v5, :cond_11

    .line 796
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    if-nez v2, :cond_2

    .line 797
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v3, "connectivity"

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    iput-object v2, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 800
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v2

    const/16 v3, 0x1f

    const/16 v4, 0x854

    const/16 v5, 0x12

    if-lt v2, v3, :cond_3

    .line 802
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->l()Z

    move-result v2

    if-nez v2, :cond_4

    .line 803
    iput v5, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 804
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u98de\u884c\u6a21\u5f0f\u4e0b\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5173\u95ed\u98de\u884c\u6a21\u5f0f\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1802"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 805
    invoke-static {v9, v4}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const-string v2, "#1802"

    .line 806
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    return-object v8

    .line 811
    :cond_3
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 812
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v2

    if-nez v2, :cond_4

    .line 813
    iput v5, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 814
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u98de\u884c\u6a21\u5f0f\u4e0b\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5173\u95ed\u98de\u884c\u6a21\u5f0f\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1801"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 815
    invoke-static {v9, v4}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const-string v2, "#1801"

    .line 816
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    return-object v8

    .line 825
    :cond_4
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v2

    const-string v3, "#1206"

    const-string v4, "\u5b9a\u4f4d\u670d\u52a1\u6ca1\u6709\u5f00\u542f\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1\u5f00\u5173#1206"

    const/16 v5, 0x1c

    const/16 v6, 0x849

    const/16 v10, 0xc

    if-lt v2, v5, :cond_6

    .line 826
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->J:Landroid/location/LocationManager;

    if-nez v2, :cond_5

    .line 827
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v11, "location"

    invoke-virtual {v2, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    iput-object v2, v0, Lcom/autonavi/aps/amapapi/b;->J:Landroid/location/LocationManager;

    .line 830
    :cond_5
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->J:Landroid/location/LocationManager;

    new-array v11, v7, [Ljava/lang/Object;

    const-string v12, "isLocationEnabled"

    invoke-static {v2, v12, v11}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_6

    .line 832
    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 833
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 835
    invoke-static {v9, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 840
    :cond_6
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->e(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 841
    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 842
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u5b9a\u4f4d\u6743\u9650\u88ab\u7981\u7528,\u8bf7\u6388\u4e88\u5e94\u7528\u5b9a\u4f4d\u6743\u9650#1201"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#1201"

    .line 843
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 844
    invoke-static {v9, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 849
    :cond_7
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v2

    const/16 v11, 0x18

    if-lt v2, v11, :cond_8

    .line 850
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v2

    if-ge v2, v5, :cond_8

    .line 851
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v5, "location_mode"

    invoke-static {v2, v5, v7}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_8

    .line 854
    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 855
    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 856
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    invoke-static {v9, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 867
    :cond_8
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->k()Ljava/lang/String;

    move-result-object v2

    .line 868
    iget-object v3, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/restruct/i;->d()Ljava/lang/String;

    move-result-object v3

    .line 869
    iget-object v4, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v5, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    invoke-virtual {v4, v5}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/ConnectivityManager;)Z

    move-result v4

    if-eqz v4, :cond_9

    if-eqz v3, :cond_9

    .line 871
    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    const-string v2, "#1202"

    .line 872
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 873
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u57fa\u7ad9\u4e0e\u83b7\u53d6WIFI\u7684\u6743\u9650\u90fd\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#1202"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 874
    invoke-static {v9, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    :cond_9
    if-eqz v2, :cond_b

    .line 880
    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 881
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "#1204"

    .line 882
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 883
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "WIFI\u5f00\u5173\u5173\u95ed\uff0c\u5e76\u4e14\u83b7\u53d6\u57fa\u7ad9\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1204"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_a
    const-string v2, "#1205"

    .line 885
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 886
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u7684WIFI\u5217\u8868\u4e3a\u7a7a\uff0c\u5e76\u4e14\u83b7\u53d6\u57fa\u7ad9\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#1205"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 888
    :goto_2
    invoke-static {v9, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 892
    :cond_b
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 893
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->n()Z

    move-result v2

    if-nez v2, :cond_c

    const/16 v2, 0x13

    .line 894
    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    const-string v2, "#1901"

    .line 895
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 896
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u6ca1\u6709\u68c0\u67e5\u5230SIM\u5361\uff0c\u5e76\u4e14WIFI\u5f00\u5173\u5173\u95ed\uff0c\u8bf7\u6253\u5f00WIFI\u5f00\u5173\u6216\u8005\u63d2\u5165SIM\u5361#1901"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x855

    .line 897
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 914
    :cond_c
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "#1301"

    .line 915
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 916
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u4e3a\u7a7a\uff0c\u5e76\u4e14\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u60a8\u6253\u5f00WIFI\u5f00\u5173\u518d\u53d1\u8d77\u5b9a\u4f4d#1301"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_d
    const-string v2, "#1302"

    .line 918
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 919
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/i;->c()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    const-string v3, "\u6216\u540e\u53f0\u8fd0\u884c\u6ca1\u6709\u540e\u53f0\u5b9a\u4f4d\u6743\u9650"

    if-eqz v1, :cond_f

    .line 920
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v4, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u548cWIFI\u4fe1\u606f\u5747\u4e3a\u7a7a\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u6388\u4e88APP\u5b9a\u4f4d\u6743\u9650"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->f(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 923
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 925
    :cond_e
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 927
    :cond_f
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v4, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u548cWIFI\u4fe1\u606f\u5747\u4e3a\u7a7a\uff0c\u8bf7\u79fb\u52a8\u5230\u6709WIFI\u7684\u533a\u57df\uff0c\u82e5\u786e\u5b9a\u5f53\u524d\u533a\u57df\u6709WIFI\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u6388\u4e88APP\u5b9a\u4f4d\u6743\u9650"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 928
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->f(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 929
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 931
    :cond_10
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    const/16 v1, 0xd

    .line 934
    iput v1, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    const/16 v1, 0x853

    .line 935
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 942
    :cond_11
    iget-object v5, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/restruct/i;->m()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    iput-object v5, v0, Lcom/autonavi/aps/amapapi/b;->u:Landroid/net/wifi/WifiInfo;

    .line 943
    invoke-static {v5}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Landroid/net/wifi/WifiInfo;)Z

    move-result v5

    iput-boolean v5, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    const-string v5, "cgi"

    const-string v10, "cgiwifi"

    const/4 v11, 0x2

    const-string v12, "#"

    const-string v13, "network"

    if-eqz v2, :cond_18

    if-eq v2, v6, :cond_15

    if-eq v2, v11, :cond_12

    const/16 v2, 0xb

    .line 1089
    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    const/16 v2, 0x83f

    .line 1090
    invoke-static {v9, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const-string v2, "#1101"

    .line 1094
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1095
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "get cgi failure#1101"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    :cond_12
    if-eqz v3, :cond_24

    .line 969
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 970
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 971
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 972
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 973
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 974
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 975
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 976
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    iget-boolean v2, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    if-eqz v2, :cond_14

    :cond_13
    move-object v5, v10

    .line 981
    :cond_14
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 982
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_8

    :cond_15
    if-eqz v3, :cond_24

    .line 949
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 950
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 951
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 952
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 953
    iget v2, v3, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 954
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_16

    iget-boolean v2, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    if-eqz v2, :cond_17

    :cond_16
    move-object v5, v10

    .line 960
    :cond_17
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 961
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_8

    .line 990
    :cond_18
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-boolean v2, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    if-eqz v2, :cond_19

    goto :goto_4

    :cond_19
    const/4 v2, 0x0

    goto :goto_5

    :cond_1a
    :goto_4
    const/4 v2, 0x1

    :goto_5
    if-eqz v4, :cond_1b

    const/4 v3, 0x1

    goto :goto_6

    :cond_1b
    const/4 v3, 0x0

    :goto_6
    const/16 v14, 0x7e6

    if-nez v3, :cond_1e

    .line 1000
    iget-boolean v15, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    const/16 v7, 0x7e5

    if-eqz v15, :cond_1c

    iget-object v15, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1c

    .line 1008
    iput v11, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    const-string v2, "#0201"

    .line 1009
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1010
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9\uff0c\u5e76\u4e14WIFI\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#0201"

    .line 1011
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1012
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 1014
    :cond_1c
    iget-object v15, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-ne v15, v6, :cond_1e

    .line 1015
    iput v11, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 1016
    iget-boolean v15, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    const-string v11, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9\uff0c\u5e76\u4e14\u641c\u5230\u7684WIFI\u6570\u91cf\u4e0d\u8db3\uff0c\u8bf7\u79fb\u52a8\u5230WIFI\u6bd4\u8f83\u4e30\u5bcc\u7684\u533a\u57df#0202"

    const-string v6, "#0202"

    if-nez v15, :cond_1d

    .line 1024
    invoke-virtual {v1, v6}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1025
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1026
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1027
    invoke-static {v9, v14}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 1033
    :cond_1d
    iget-object v15, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    const/4 v14, 0x0

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/amap/api/col/3l/ks;

    iget-boolean v14, v15, Lcom/amap/api/col/3l/ks;->h:Z

    if-eqz v14, :cond_1e

    .line 1038
    invoke-virtual {v1, v6}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1039
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1041
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-object v8

    .line 1050
    :cond_1e
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v13, v7, v11

    const-string v11, "#%s#"

    invoke-static {v6, v11, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-eqz v3, :cond_21

    .line 1052
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1053
    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/restruct/d;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1054
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-boolean v2, v0, Lcom/autonavi/aps/amapapi/b;->v:Z

    if-eqz v2, :cond_20

    :cond_1f
    move-object v5, v10

    .line 1059
    :cond_20
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1060
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1061
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_8

    :cond_21
    if-eqz v2, :cond_22

    .line 1067
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_8

    :cond_22
    const/4 v2, 0x2

    .line 1073
    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->z:I

    .line 1074
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "#0203"

    .line 1075
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1076
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9,\u5e76\u4e14\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00WIFI\u5f00\u5173#0203"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_23
    const-string v2, "#0204"

    .line 1078
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1079
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9,\u5e76\u4e14\u6ca1\u6709\u641c\u7d22\u5230WIFI\uff0c\u8bf7\u79fb\u52a8\u5230WIFI\u6bd4\u8f83\u4e30\u5bcc\u7684\u533a\u57df#0204"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_7
    const/16 v1, 0x7e6

    .line 1085
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 1099
    :cond_24
    :goto_8
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 1100
    invoke-virtual {v8, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 1101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1103
    :cond_25
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_26
    return-object v8
.end method

.method private static c(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 2

    .line 1277
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    if-nez v0, :cond_2

    .line 1278
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1279
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1280
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1281
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "14"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1282
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "24"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1283
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    .line 1286
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x5

    .line 1284
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private d(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1813
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    :cond_0
    return-void
.end method

.method private i()V
    .locals 6

    .line 255
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    if-eqz v0, :cond_2

    .line 257
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_0

    .line 258
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 260
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->j()I

    move-result v0

    .line 261
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v2

    .line 262
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationProtocol()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    move-result-object v4

    sget-object v5, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->HTTPS:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 261
    :goto_0
    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/autonavi/aps/amapapi/trans/c;->a(JZI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method private j()I
    .locals 5

    .line 275
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 276
    sget-object v0, Lcom/autonavi/aps/amapapi/b$1;->a:[I

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->ordinal()I

    move-result v4

    aget v0, v0, v4

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :cond_2
    :goto_1
    return v1
.end method

.method private k()V
    .locals 6

    .line 377
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    const/4 v1, 0x1

    .line 379
    :try_start_0
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    .line 380
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 381
    :try_start_1
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 382
    :try_start_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 383
    :try_start_3
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocationLatest()Z

    move-result v4

    iput-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    .line 384
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isSensorEnable()Z

    move-result v4

    iput-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->B:Z

    .line 387
    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    if-ne v3, v4, :cond_0

    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    if-ne v2, v4, :cond_0

    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    if-ne v1, v4, :cond_0

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    if-eq v0, v4, :cond_1

    .line 391
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->r()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move v5, v3

    move v3, v1

    move v1, v5

    goto :goto_1

    :catchall_1
    move v1, v3

    goto :goto_0

    :catchall_2
    const/4 v2, 0x1

    :catchall_3
    :goto_0
    const/4 v3, 0x1

    :goto_1
    move v5, v3

    move v3, v1

    move v1, v5

    .line 396
    :cond_1
    :goto_2
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    .line 397
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    .line 398
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    .line 399
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-void
.end method

.method private l()V
    .locals 3

    .line 709
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    if-nez v0, :cond_0

    .line 710
    new-instance v0, Lcom/autonavi/aps/amapapi/b$a;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/b$a;-><init>(Lcom/autonavi/aps/amapapi/b;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    .line 713
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->I:Landroid/content/IntentFilter;

    if-nez v0, :cond_1

    .line 714
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->I:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 715
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 716
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->I:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 718
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->I:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Aps"

    const-string v2, "initBroadcastListener"

    .line 724
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m()[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1147
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    if-nez v0, :cond_0

    .line 1148
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/f;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    .line 1150
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_1

    .line 1151
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1159
    :cond_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v4

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v6, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v7, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    iget-object v8, p0, Lcom/autonavi/aps/amapapi/b;->E:Ljava/lang/String;

    iget-object v9, p0, Lcom/autonavi/aps/amapapi/b;->Q:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-virtual/range {v1 .. v9}, Lcom/autonavi/aps/amapapi/trans/f;->a(Landroid/content/Context;ZZLcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/i;Landroid/net/ConnectivityManager;Ljava/lang/String;Lcom/autonavi/aps/amapapi/restruct/g;)V

    .line 1161
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/trans/f;->a()[B

    move-result-object v0

    return-object v0
.end method

.method private n()Z
    .locals 6

    .line 1666
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-nez v5, :cond_0

    return v2

    .line 1669
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-wide v3, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x4e20

    cmp-long v5, v0, v3

    if-lez v5, :cond_1

    return v2

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private o()V
    .locals 2

    .line 1702
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-nez v0, :cond_0

    return-void

    .line 1705
    :cond_0
    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->m:Z

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Z)V

    return-void
.end method

.method private p()Z
    .locals 1

    .line 1755
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 1757
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method private q()V
    .locals 3

    .line 1767
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1768
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    .line 1770
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1771
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method private r()V
    .locals 3

    .line 1933
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz v0, :cond_0

    .line 1934
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/storage/a;->a()V

    :cond_0
    const/4 v0, 0x0

    .line 1936
    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    const/4 v0, 0x0

    .line 1938
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->O:Z

    .line 1939
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    if-eqz v0, :cond_1

    .line 1940
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/filters/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Aps"

    const-string v2, "cleanCache"

    .line 1944
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(DD)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    .line 1956
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;DD)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\"status\":\"1\""

    .line 1957
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1958
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/trans/e;->a(Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 1959
    invoke-virtual {v0, p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLatitude(D)V

    .line 1960
    invoke-virtual {v0, p3, p4}, Lcom/autonavi/aps/amapapi/model/a;->setLongitude(D)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "Aps"

    .line 417
    invoke-virtual/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->d()V

    const-string v0, "conitue"

    .line 418
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    .line 419
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v4, 0x1

    if-nez v0, :cond_0

    const-string v0, "#0101"

    .line 423
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 424
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "context is null#0101"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    return-object v0

    .line 427
    :cond_0
    iget v0, v1, Lcom/autonavi/aps/amapapi/b;->K:I

    add-int/2addr v0, v4

    iput v0, v1, Lcom/autonavi/aps/amapapi/b;->K:I

    if-ne v0, v4, :cond_1

    .line 429
    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->o()V

    .line 432
    :cond_1
    iget-wide v5, v1, Lcom/autonavi/aps/amapapi/b;->k:J

    invoke-direct {v1, v5, v6}, Lcom/autonavi/aps/amapapi/b;->a(J)Z

    move-result v0

    const/4 v5, 0x2

    if-eqz v0, :cond_3

    .line 433
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 438
    iget-boolean v0, v1, Lcom/autonavi/aps/amapapi/b;->s:Z

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 439
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 440
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 441
    invoke-virtual {v0, v5}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    .line 443
    :cond_2
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    return-object v0

    .line 447
    :cond_3
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v0, :cond_5

    .line 448
    iget-boolean v6, v1, Lcom/autonavi/aps/amapapi/b;->B:Z

    if-eqz v6, :cond_4

    .line 449
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->a()V

    goto :goto_0

    .line 451
    :cond_4
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->b()V

    :cond_5
    :goto_0
    const/4 v6, 0x0

    .line 458
    :try_start_0
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocationLatest()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 459
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    goto :goto_2

    :cond_7
    :goto_1
    const/4 v0, 0x1

    .line 462
    :goto_2
    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/restruct/i;->b(Z)V

    .line 463
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    const-string v7, "getLocation getScanResultsParam"

    .line 465
    invoke-static {v0, v3, v7}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    :goto_3
    :try_start_1
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->p()Z

    move-result v7

    invoke-virtual {v0, v6, v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    const-string v7, "getLocation getCgiListParam"

    .line 471
    invoke-static {v0, v3, v7}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    :goto_4
    invoke-direct/range {p0 .. p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    .line 477
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 487
    iget v0, v1, Lcom/autonavi/aps/amapapi/b;->z:I

    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    return-object v0

    .line 490
    :cond_8
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    .line 491
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->n()Z

    move-result v0

    const/4 v3, 0x4

    if-eqz v0, :cond_9

    const/16 v0, 0xf

    const-string v5, "networkLocation has been mocked!#1502"

    .line 492
    invoke-static {v0, v5}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    const-string v5, "#1502"

    .line 494
    invoke-virtual {v2, v5}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 495
    invoke-virtual {v0, v4}, Lcom/autonavi/aps/amapapi/model/a;->setMock(Z)V

    .line 496
    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    return-object v0

    .line 499
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->n()Z

    move-result v9

    .line 501
    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v10, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v11, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    iget-object v14, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v15, 0x0

    invoke-virtual/range {v7 .. v15}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/e;ZLcom/autonavi/aps/amapapi/model/a;Lcom/autonavi/aps/amapapi/restruct/i;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/Context;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 502
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 503
    invoke-virtual {v0, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    .line 505
    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    goto :goto_5

    .line 508
    :cond_a
    invoke-direct {v1, v4, v2}, Lcom/autonavi/aps/amapapi/b;->b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 509
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v7

    if-eqz v7, :cond_b

    const-string v2, "new"

    .line 510
    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    .line 511
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;)V

    .line 512
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/d;)V

    .line 513
    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    goto :goto_5

    .line 520
    :cond_b
    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v9, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v10, 0x0

    iget-object v11, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v13, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    iget-object v14, v1, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    iget-object v15, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/16 v16, 0x1

    invoke-virtual/range {v8 .. v16}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/e;ZLcom/autonavi/aps/amapapi/model/a;Lcom/autonavi/aps/amapapi/restruct/i;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/Context;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v7

    .line 521
    invoke-static {v7}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v8

    if-eqz v8, :cond_c

    const-string v0, "#0001"

    .line 524
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 525
    invoke-virtual {v7, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    .line 526
    invoke-direct {v1, v7}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    move-object v0, v7

    .line 532
    :cond_c
    :goto_5
    :try_start_2
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-eqz v2, :cond_10

    if-eqz v0, :cond_10

    .line 535
    invoke-static {}, Lcom/autonavi/aps/amapapi/restruct/i;->b()J

    move-result-wide v7

    const-wide/16 v9, 0xf

    cmp-long v2, v7, v9

    if-gtz v2, :cond_d

    .line 538
    invoke-virtual {v0, v4}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_6

    :cond_d
    const-wide/16 v9, 0x78

    cmp-long v2, v7, v9

    if-gtz v2, :cond_e

    .line 540
    invoke-virtual {v0, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_6

    :cond_e
    const-wide/16 v4, 0x258

    cmp-long v2, v7, v4

    if-gtz v2, :cond_f

    const/4 v2, 0x3

    .line 542
    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_6

    .line 544
    :cond_f
    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :catchall_2
    nop

    .line 554
    :cond_10
    :goto_6
    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v9, v1, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    iget-object v10, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v13, 0x1

    move-object v11, v0

    invoke-virtual/range {v8 .. v13}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    .line 556
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    .line 566
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, v6, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_12

    .line 573
    iget-boolean v2, v1, Lcom/autonavi/aps/amapapi/b;->B:Z

    if-eqz v2, :cond_11

    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v2, :cond_11

    .line 574
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/b;->c()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/autonavi/aps/amapapi/model/a;->setAltitude(D)V

    .line 575
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/b;->d()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setBearing(F)V

    .line 576
    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/b;->e()D

    move-result-wide v2

    double-to-float v2, v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setSpeed(F)V

    goto :goto_7

    :cond_11
    const-wide/16 v2, 0x0

    .line 578
    invoke-virtual {v0, v2, v3}, Lcom/autonavi/aps/amapapi/model/a;->setAltitude(D)V

    const/4 v2, 0x0

    .line 579
    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setBearing(F)V

    .line 580
    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setSpeed(F)V

    .line 583
    :cond_12
    :goto_7
    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    .line 584
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    return-object v0
.end method

.method public final varargs a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 596
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Z)V

    .line 598
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1
.end method

.method public final a(Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    .line 1785
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->n()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0xf

    const-string v0, "networkLocation has been mocked!#1502"

    .line 1786
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1791
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1793
    iget p1, p0, Lcom/autonavi/aps/amapapi/b;->z:I

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1796
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    move v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1797
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1799
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    :cond_2
    return-object p1
.end method

.method public final a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "statics"

    .line 1832
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "first"

    .line 1835
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    .line 1838
    :goto_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string p1, "#0101"

    .line 1842
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 1843
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "context is null#0101"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    const/16 p2, 0x7db

    .line 1844
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 1845
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1848
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->n()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "#1502"

    .line 1849
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    const/16 p1, 0xf

    const-string p2, "networkLocation has been mocked!#1502"

    .line 1850
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1853
    :cond_2
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/b;->b()V

    .line 1856
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1857
    iget p1, p0, Lcom/autonavi/aps/amapapi/b;->z:I

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1860
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/autonavi/aps/amapapi/b;->b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1861
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result p2

    if-eqz p2, :cond_4

    sget-boolean p2, Lcom/autonavi/aps/amapapi/b;->S:Z

    if-nez p2, :cond_4

    .line 1863
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;)V

    .line 1864
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/d;)V

    .line 1866
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    .line 1868
    :cond_4
    sput-boolean v1, Lcom/autonavi/aps/amapapi/b;->S:Z

    return-object p1
.end method

.method public final a()V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b()V

    :cond_0
    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .locals 4

    .line 193
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-void

    .line 199
    :cond_0
    new-instance v0, Lcom/autonavi/aps/amapapi/filters/a;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/filters/a;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    .line 200
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 201
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->b(Landroid/content/Context;)Ljava/lang/String;

    .line 202
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-nez v0, :cond_1

    .line 203
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 204
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->P:Landroid/os/Handler;

    invoke-direct {v1, v2, v0, v3}, Lcom/autonavi/aps/amapapi/restruct/i;-><init>(Landroid/content/Context;Landroid/net/wifi/WifiManager;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    .line 206
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-nez v0, :cond_2

    .line 207
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->P:Landroid/os/Handler;

    invoke-direct {v0, v1, v2}, Lcom/autonavi/aps/amapapi/restruct/e;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 209
    :cond_2
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/g;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->P:Landroid/os/Handler;

    invoke-direct {v0, p1, v1}, Lcom/autonavi/aps/amapapi/restruct/g;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->Q:Lcom/autonavi/aps/amapapi/restruct/g;

    .line 213
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-nez p1, :cond_3

    .line 214
    new-instance p1, Lcom/autonavi/aps/amapapi/storage/a;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/storage/a;-><init>()V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    .line 217
    :cond_3
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-nez p1, :cond_4

    .line 218
    new-instance p1, Lcom/autonavi/aps/amapapi/trans/e;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/trans/e;-><init>()V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    .line 221
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "Aps"

    const-string v1, "initBase"

    .line 222
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/os/Handler;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->P:Landroid/os/Handler;

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    .line 1972
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1976
    :cond_0
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/restruct/f;-><init>()V

    .line 1977
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    .line 1978
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    .line 1979
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    .line 1980
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 1981
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    .line 1982
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 1983
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->Q:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/restruct/g;->a(Lcom/autonavi/aps/amapapi/restruct/f;)V

    :cond_1
    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 7

    .line 347
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez p1, :cond_0

    .line 349
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 351
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-eqz v1, :cond_1

    .line 352
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isWifiActiveScan()Z

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isWifiScan()Z

    move-result v2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isMockEnable()Z

    move-result v3

    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->isOpenAlwaysScanWifi()Z

    move-result v4

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getScanWifiInterval()J

    move-result-wide v5

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/restruct/i;->a(ZZZJ)V

    .line 354
    :cond_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->i()V

    .line 355
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz p1, :cond_2

    .line 356
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 359
    :cond_2
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-eqz p1, :cond_3

    .line 360
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/trans/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 362
    :cond_3
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->k()V

    return-void
.end method

.method public final a(Lcom/autonavi/aps/amapapi/model/a;I)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 1992
    :cond_0
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1995
    :cond_1
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/restruct/f;-><init>()V

    .line 1996
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    .line 1997
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    .line 1998
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLatitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 1999
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLongitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    .line 2000
    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    .line 2001
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    .line 2002
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->l()I

    move-result p1

    iput p1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    .line 2003
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->Q:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/restruct/g;->b(Lcom/autonavi/aps/amapapi/restruct/f;)V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/c;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    .line 242
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->i()V

    .line 243
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    if-nez v0, :cond_1

    .line 247
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/f;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    :cond_1
    return-void
.end method

.method public final b(Lcom/autonavi/aps/amapapi/a;)V
    .locals 3

    const/4 v0, 0x1

    .line 1727
    :try_start_0
    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->x:Z

    if-eqz v1, :cond_0

    return-void

    .line 1730
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->q()V

    .line 1732
    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    if-eqz v1, :cond_1

    .line 1733
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->l()V

    .line 1737
    :cond_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/i;->b(Z)V

    .line 1738
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/i;->e()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1740
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->p()Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V

    .line 1742
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/a;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    .line 1743
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 1745
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "Aps"

    const-string v2, "initFirstLocateParam"

    .line 1748
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1751
    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->x:Z

    return-void
.end method

.method public final b(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 7

    .line 1879
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1880
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->N:Ljava/lang/String;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v6, 0x1

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 3

    .line 306
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    if-nez v0, :cond_0

    .line 307
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/b;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    .line 314
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->l()V

    .line 315
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/i;->b(Z)V

    .line 316
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 317
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->p()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V

    .line 318
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;)V

    .line 322
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/b;->b(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 323
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->y:Z

    return-void
.end method

.method public final d()V
    .locals 3

    .line 406
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 407
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 4

    const/4 v0, 0x0

    .line 615
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->E:Ljava/lang/String;

    const/4 v1, 0x0

    .line 616
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->x:Z

    .line 617
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->y:Z

    .line 629
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz v1, :cond_0

    .line 630
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/storage/a;->b(Landroid/content/Context;)V

    .line 632
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->D:Lcom/autonavi/aps/amapapi/filters/a;

    if-eqz v1, :cond_1

    .line 633
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/filters/a;->a()V

    .line 635
    :cond_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-eqz v1, :cond_2

    .line 636
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    .line 638
    :cond_2
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->Q:Lcom/autonavi/aps/amapapi/restruct/g;

    if-eqz v1, :cond_3

    .line 639
    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->H:Z

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/g;->a(Z)V

    .line 643
    :cond_3
    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-eqz v1, :cond_4

    .line 648
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    if-eqz v1, :cond_4

    .line 649
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 658
    :cond_4
    :goto_0
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "Aps"

    const-string v3, "destroy"

    .line 653
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 661
    :goto_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v1, :cond_5

    .line 662
    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->H:Z

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Z)V

    .line 665
    :cond_5
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    if-eqz v1, :cond_6

    .line 666
    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->H:Z

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/i;->c(Z)V

    .line 668
    :cond_6
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    if-eqz v1, :cond_7

    .line 669
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 676
    :cond_7
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->A:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v1, :cond_8

    .line 677
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/b;->f()V

    .line 683
    :cond_8
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 684
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 691
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->w:Ljava/lang/StringBuilder;

    .line 692
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->J:Landroid/location/LocationManager;

    return-void

    :catchall_1
    move-exception v1

    .line 658
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    .line 659
    throw v1
.end method

.method public final f()V
    .locals 1

    .line 1713
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 1714
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->d()V

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 4

    .line 1891
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 1894
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    if-nez v0, :cond_1

    .line 1895
    new-instance v0, Lcom/autonavi/aps/amapapi/c;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    .line 1898
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->P:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/i;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "as"

    const-string v2, "stc"

    .line 1900
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final h()V
    .locals 1

    .line 1915
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->T:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 1916
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->a()V

    :cond_0
    return-void
.end method
