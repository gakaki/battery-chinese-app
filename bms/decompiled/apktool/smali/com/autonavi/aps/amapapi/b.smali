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
.field static A:I = -0x1

.field public static D:[Ljava/lang/String; = null

.field public static E:Ljava/lang/String; = null

.field private static K:Z = false

.field private static volatile Q:Z


# instance fields
.field B:Lcom/autonavi/aps/amapapi/filters/a;

.field C:Ljava/lang/String;

.field F:Z

.field G:Landroid/content/IntentFilter;

.field H:Landroid/location/LocationManager;

.field private I:I

.field private J:Ljava/lang/String;

.field private L:Ljava/lang/String;

.field private M:Z

.field private N:Landroid/os/Handler;

.field private O:Lcom/autonavi/aps/amapapi/restruct/g;

.field private P:Ljava/lang/String;

.field private R:Lcom/autonavi/aps/amapapi/c;

.field a:Landroid/content/Context;

.field b:Landroid/net/ConnectivityManager;

.field c:Lcom/autonavi/aps/amapapi/restruct/k;

.field d:Lcom/autonavi/aps/amapapi/restruct/e;

.field e:Lcom/autonavi/aps/amapapi/storage/a;

.field f:Lcom/autonavi/aps/amapapi/trans/e;

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3sl/ns;",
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

.field u:Ljava/lang/StringBuilder;

.field v:Z

.field public w:Z

.field x:I

.field y:Lcom/autonavi/aps/amapapi/restruct/b;

.field z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 154
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/autonavi/aps/amapapi/b;->D:[Ljava/lang/String;

    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    sput-object v0, Lcom/autonavi/aps/amapapi/b;->E:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/autonavi/aps/amapapi/b;->Q:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 4

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    .line 83
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    .line 88
    new-instance v1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    const/4 v1, 0x0

    iput v1, p0, Lcom/autonavi/aps/amapapi/b;->I:I

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->m:Z

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->J:Ljava/lang/String;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    .line 106
    sget-object v3, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v3, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->v:Z

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->w:Z

    const/16 v3, 0xc

    iput v3, p0, Lcom/autonavi/aps/amapapi/b;->x:I

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->M:Z

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->z:Z

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->C:Ljava/lang/String;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->H:Landroid/location/LocationManager;

    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/b;->F:Z

    return-void
.end method

.method private static a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 2065
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 2066
    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 2067
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    const/16 p1, 0xf

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    const/16 p1, 0x867

    .line 2069
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :cond_0
    return-object v0
.end method

.method private a(Lcom/autonavi/aps/amapapi/model/a;Lcom/amap/api/col/3sl/ld;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    const/4 v0, 0x4

    const-string v1, "#0403"

    if-eqz p2, :cond_4

    .line 1267
    :try_start_0
    iget-object v2, p2, Lcom/amap/api/col/3sl/ld;->a:[B

    if-eqz v2, :cond_4

    iget-object v2, p2, Lcom/amap/api/col/3sl/ld;->a:[B

    array-length v2, v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1279
    :cond_0
    new-instance v2, Lcom/autonavi/aps/amapapi/trans/e;

    invoke-direct {v2}, Lcom/autonavi/aps/amapapi/trans/e;-><init>()V

    .line 1281
    new-instance v3, Ljava/lang/String;

    iget-object v4, p2, Lcom/amap/api/col/3sl/ld;->a:[B

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v4, "\"status\":\"0\""

    .line 1282
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1283
    invoke-virtual {v2, v3, v4, p2, p3}, Lcom/autonavi/aps/amapapi/trans/e;->a(Ljava/lang/String;Landroid/content/Context;Lcom/amap/api/col/3sl/ld;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1284
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1

    :cond_1
    const-string p2, "</body></html>"

    .line 1287
    invoke-virtual {v3, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    const/4 p2, 0x5

    .line 1288
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz p2, :cond_2

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 1289
    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Landroid/net/ConnectivityManager;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "#0501"

    .line 1290
    invoke-virtual {p3, p2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u60a8\u8fde\u63a5\u7684\u662f\u4e00\u4e2a\u9700\u8981\u767b\u5f55\u7684\u7f51\u7edc\uff0c\u8bf7\u786e\u8ba4\u5df2\u7ecf\u767b\u5165\u7f51\u7edc#0501"

    .line 1291
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x803

    .line 1292
    invoke-static {v2, p2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    const-string p2, "#0502"

    .line 1294
    invoke-virtual {p3, p2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u8bf7\u6c42\u53ef\u80fd\u88ab\u52ab\u6301\u4e86#0502"

    .line 1295
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x804

    .line 1296
    invoke-static {v2, p2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :goto_0
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1298
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1

    :cond_3
    return-object v2

    .line 1268
    :cond_4
    :goto_1
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v3, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u6c42\u5f02\u5e38#0403"

    .line 1269
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1270
    invoke-virtual {p3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1271
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1272
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    if-eqz p2, :cond_5

    .line 1274
    iget-object p2, p2, Lcom/amap/api/col/3sl/ld;->d:Ljava/lang/String;

    const/16 v2, 0x7f9

    invoke-static {p2, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-object p1

    :catchall_0
    move-exception p2

    .line 1302
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string v0, "Aps"

    const-string v2, "checkResponseEntity"

    .line 1303
    invoke-static {p2, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1304
    invoke-virtual {p3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1305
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

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1306
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1
.end method

.method private a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 2

    if-nez p1, :cond_0

    .line 1146
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0x2bc

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1148
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v1, :cond_1

    .line 1152
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 1153
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->p()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-object p1
.end method

.method private a(J)Z
    .locals 5

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->M:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->M:Z

    return v2

    .line 770
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v3

    sub-long/2addr v3, p1

    const-wide/16 p1, 0x320

    cmp-long v0, v3, p1

    if-gez v0, :cond_2

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 774
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 775
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide p1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v3

    sub-long/2addr p1, v3

    goto :goto_0

    :cond_1
    const-wide/16 p1, 0x0

    :goto_0
    const-wide/16 v3, 0x2710

    cmp-long v0, p1, v3

    if-gtz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 11

    const-string v0, "FAIL"

    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->P:Ljava/lang/String;

    .line 1346
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3sl/il;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3sl/il;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/iu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->P:Ljava/lang/String;

    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "#id:"

    .line 1349
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->P:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1354
    :catchall_0
    new-instance v1, Lcom/autonavi/aps/amapapi/model/a;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 1361
    :try_start_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->n()[B

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1372
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    .line 1373
    invoke-virtual {p2, v4, v5}, Lcom/autonavi/aps/amapapi/a;->a(J)V

    const/4 v10, 0x0

    :try_start_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1378
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/b;->c(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1381
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->a()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->b()Ljava/lang/String;

    move-result-object v8

    move v9, p1

    invoke-virtual/range {v4 .. v9}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;Z)Lcom/autonavi/aps/amapapi/trans/d;

    move-result-object p1

    .line 1387
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getURL()Ljava/lang/String;

    .line 1388
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getIPV6URL()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1391
    invoke-static {v5}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;)V

    .line 1394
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

    .line 1410
    :goto_0
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    .line 1411
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->a()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-static {}, Lcom/amap/api/col/3sl/ii;->c()Z

    move-result v7

    if-eqz v7, :cond_2

    if-eqz v4, :cond_2

    .line 1412
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    .line 1414
    :cond_2
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->b()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1416
    invoke-static {v3}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v3

    invoke-virtual {v3, p1, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/d;I)Ljava/lang/String;

    move-result-object v3

    .line 1419
    :cond_3
    sget v4, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne v5, v4, :cond_4

    const-string v4, "v6"

    goto :goto_1

    :cond_4
    const-string v4, "v4"

    :goto_1
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->a(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    .line 1420
    invoke-virtual {v4, p1}, Lcom/autonavi/aps/amapapi/trans/c;->a(Lcom/autonavi/aps/amapapi/trans/d;)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    .line 1421
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v7

    .line 1422
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 1423
    iget-boolean v4, p1, Lcom/amap/api/col/3sl/ld;->f:Z

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1425
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v6, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    goto :goto_2

    :cond_5
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1428
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v10, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1429
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    :goto_2
    const-string v4, "SUCCESS"

    if-eqz p1, :cond_8

    .line 1436
    :try_start_3
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 1437
    iget-boolean v5, p1, Lcom/amap/api/col/3sl/ld;->f:Z

    if-nez v5, :cond_7

    .line 1439
    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/a;->b(Ljava/lang/String;)V

    .line 1440
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->c(Ljava/lang/String;)V

    goto :goto_3

    .line 1443
    :cond_7
    invoke-virtual {p2, v3}, Lcom/autonavi/aps/amapapi/a;->b(Ljava/lang/String;)V

    .line 1444
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->c(Ljava/lang/String;)V

    .line 1449
    :cond_8
    invoke-virtual {p2, v4}, Lcom/autonavi/aps/amapapi/a;->d(Ljava/lang/String;)V

    :goto_3
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    if-eqz v3, :cond_9

    .line 1527
    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/c;->d()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1565
    :cond_9
    invoke-virtual {p2, v7, v8}, Lcom/autonavi/aps/amapapi/a;->b(J)V

    if-eqz p1, :cond_b

    .line 1575
    iget-object v0, p1, Lcom/amap/api/col/3sl/ld;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1576
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "#csid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lcom/amap/api/col/3sl/ld;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1610
    :cond_a
    iget-object v0, p1, Lcom/amap/api/col/3sl/ld;->d:Ljava/lang/String;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1611
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    goto :goto_4

    :cond_b
    move-object v0, v2

    .line 1617
    :goto_4
    invoke-direct {p0, v1, p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;Lcom/amap/api/col/3sl/ld;Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v3

    if-eqz v3, :cond_c

    return-object v3

    .line 1622
    :cond_c
    iget-object p1, p1, Lcom/amap/api/col/3sl/ld;->a:[B

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/security/a;->b([B)[B

    move-result-object p1

    if-nez p1, :cond_d

    const/4 p1, 0x5

    .line 1624
    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string p1, "#0503"

    .line 1625
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u89e3\u5bc6\u6570\u636e\u5931\u8d25#0503"

    .line 1626
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1627
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    const/16 p1, 0x805

    .line 1628
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v1

    :cond_d
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    .line 1632
    invoke-virtual {v3, v1, p1, p2}, Lcom/autonavi/aps/amapapi/trans/e;->a(Lcom/autonavi/aps/amapapi/model/a;[BLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1634
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 1638
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->J:Ljava/lang/String;

    .line 1639
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    const/16 v1, 0x80e

    .line 1640
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    goto :goto_5

    :cond_e
    const/16 v1, 0x80d

    .line 1642
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :goto_5
    const/4 v0, 0x6

    .line 1645
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    const-string v0, "#0601"

    .line 1646
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1647
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "location faile retype:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1648
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " rdesc:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->J:Ljava/lang/String;

    .line 1649
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_6

    :cond_f
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->J:Ljava/lang/String;

    :goto_6
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1648
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1650
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1651
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object p1

    .line 1662
    :cond_10
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/model/a;)V

    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    .line 1663
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setOffset(Z)V

    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    .line 1664
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->a(Z)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 1665
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->f(Ljava/lang/String;)V

    const-string p2, "new"

    .line 1670
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1671
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    .line 1672
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->a()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/autonavi/aps/amapapi/b;->C:Ljava/lang/String;

    return-object p1

    :catchall_1
    move-exception p1

    .line 1533
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    .line 1534
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1535
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/trans/a;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;

    move-result-object v0

    sget v1, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-virtual {v0, v10, v1}, Lcom/autonavi/aps/amapapi/trans/a;->a(ZI)V

    const-string v0, "Aps"

    const-string v1, "getApsLoc req"

    .line 1537
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "/mobile/binary"

    .line 1538
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 1539
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->d(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string p1, "#0401"

    .line 1540
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u672a\u8fde\u63a5\u5230\u7f51\u7edc\uff0c\u8bf7\u8fde\u63a5\u7f51\u7edc#0401"

    .line 1541
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 1542
    :cond_11
    instance-of v0, p1, Lcom/amap/api/col/3sl/ig;

    const-string v1, "\u7f51\u7edc\u5f02\u5e38,\u8bf7\u6c42\u5f02\u5e38#0403"

    const-string v2, "#0403,"

    if-eqz v0, :cond_15

    .line 1543
    move-object v0, p1

    check-cast v0, Lcom/amap/api/col/3sl/ig;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u7f51\u7edc\u5f02\u5e38\u72b6\u6001\u7801"

    .line 1544
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    const-string p1, "#0404"

    .line 1545
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u72b6\u6001\u7801\u9519\u8bef#0404"

    .line 1546
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->f()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 1548
    :cond_12
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ig;->f()I

    move-result v0

    const/16 v3, 0x17

    if-eq v0, v3, :cond_14

    .line 1549
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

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

    .line 1553
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1554
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_14
    :goto_7
    const-string p1, "#0402"

    .line 1550
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "\u7f51\u7edc\u5f02\u5e38\uff0c\u8fde\u63a5\u8d85\u65f6#0402"

    .line 1551
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 1558
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1559
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_8
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1561
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    invoke-static {p2, p1}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1562
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1

    :catchall_2
    move-exception p1

    const-string v0, "#0301"

    .line 1363
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1364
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

    .line 1365
    invoke-static {v3, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1366
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    invoke-static {p2, p1}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1367
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->h(Ljava/lang/String;)V

    return-object p1
.end method

.method private b(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "EYW5kcm9pZC5wZXJtaXNzaW9uLldSSVRFX1NFQ1VSRV9TRVRUSU5HUw=="

    .line 1724
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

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

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    const-string v3, ""

    if-eqz v2, :cond_27

    iget-object v4, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-nez v4, :cond_0

    goto/16 :goto_9

    .line 808
    :cond_0
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->h()I

    move-result v2

    iget-object v4, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 809
    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    iget-object v5, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 810
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/restruct/e;->f()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v5

    iget-object v6, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v6, :cond_2

    .line 820
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v6, 0x1

    :goto_1
    const/4 v9, 0x0

    if-nez v4, :cond_12

    if-nez v5, :cond_12

    if-eqz v6, :cond_12

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    if-nez v2, :cond_3

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v4, "connectivity"

    .line 828
    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    iput-object v2, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 831
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v2

    const/16 v4, 0x1f

    const/16 v5, 0x854

    const/16 v6, 0x12

    if-lt v2, v4, :cond_4

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 833
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->m()Z

    move-result v2

    if-nez v2, :cond_5

    iput v6, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v4, "\u98de\u884c\u6a21\u5f0f\u4e0b\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5173\u95ed\u98de\u884c\u6a21\u5f0f\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1802"

    .line 835
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 836
    invoke-static {v9, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    const-string v2, "#1802"

    .line 837
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    return-object v3

    :cond_4
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 842
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v2

    if-nez v2, :cond_5

    iput v6, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v4, "\u98de\u884c\u6a21\u5f0f\u4e0b\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5173\u95ed\u98de\u884c\u6a21\u5f0f\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1801"

    .line 844
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 845
    invoke-static {v9, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    const-string v2, "#1801"

    .line 846
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    return-object v3

    .line 855
    :cond_5
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v2

    const-string v4, "#1206"

    const-string v5, "\u5b9a\u4f4d\u670d\u52a1\u6ca1\u6709\u5f00\u542f\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1\u5f00\u5173#1206"

    const/16 v6, 0x1c

    const/16 v7, 0x849

    const/16 v10, 0xc

    if-lt v2, v6, :cond_7

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->H:Landroid/location/LocationManager;

    if-nez v2, :cond_6

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 857
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v11, "location"

    invoke-virtual {v2, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    iput-object v2, v0, Lcom/autonavi/aps/amapapi/b;->H:Landroid/location/LocationManager;

    :cond_6
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->H:Landroid/location/LocationManager;

    const-string v11, "isLocationEnabled"

    new-array v12, v8, [Ljava/lang/Object;

    .line 860
    invoke-static {v2, v11, v12}, Lcom/autonavi/aps/amapapi/utils/f;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_7

    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 863
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 864
    invoke-virtual {v1, v4}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 865
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_7
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 870
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->e(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_8

    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v4, "\u5b9a\u4f4d\u6743\u9650\u88ab\u7981\u7528,\u8bf7\u6388\u4e88\u5e94\u7528\u5b9a\u4f4d\u6743\u9650#1201"

    .line 872
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#1201"

    .line 873
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 874
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    .line 879
    :cond_8
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v2

    const/16 v11, 0x18

    if-lt v2, v11, :cond_9

    .line 880
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v2

    if-ge v2, v6, :cond_9

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 881
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v6, "location_mode"

    invoke-static {v2, v6, v8}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_9

    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    .line 885
    invoke-virtual {v1, v4}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 886
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 887
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_9
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 897
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->k()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 898
    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/restruct/k;->d()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    iget-object v6, v0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    .line 899
    invoke-virtual {v5, v6}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Landroid/net/ConnectivityManager;)Z

    move-result v5

    if-eqz v5, :cond_a

    if-eqz v4, :cond_a

    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const-string v2, "#1202"

    .line 902
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u57fa\u7ad9\u4e0e\u83b7\u53d6WIFI\u7684\u6743\u9650\u90fd\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#1202"

    .line 903
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 904
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_a
    if-eqz v2, :cond_c

    iput v10, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 911
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "#1204"

    .line 912
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "WIFI\u5f00\u5173\u5173\u95ed\uff0c\u5e76\u4e14\u83b7\u53d6\u57fa\u7ad9\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650\u6216\u8005\u6253\u5f00WIFI\u5f00\u5173#1204"

    .line 913
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_b
    const-string v2, "#1205"

    .line 915
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u7684WIFI\u5217\u8868\u4e3a\u7a7a\uff0c\u5e76\u4e14\u83b7\u53d6\u57fa\u7ad9\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#1205"

    .line 916
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 918
    :goto_2
    invoke-static {v9, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_c
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 922
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 923
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->n()Z

    move-result v2

    if-nez v2, :cond_d

    const/16 v2, 0x13

    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const-string v2, "#1901"

    .line 925
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u6ca1\u6709\u68c0\u67e5\u5230SIM\u5361\uff0c\u5e76\u4e14WIFI\u5f00\u5173\u5173\u95ed\uff0c\u8bf7\u6253\u5f00WIFI\u5f00\u5173\u6216\u8005\u63d2\u5165SIM\u5361#1901"

    .line 926
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x855

    .line 927
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_d
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 944
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "#1301"

    .line 945
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u4e3a\u7a7a\uff0c\u5e76\u4e14\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u60a8\u6253\u5f00WIFI\u5f00\u5173\u518d\u53d1\u8d77\u5b9a\u4f4d#1301"

    .line 946
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_e
    const-string v2, "#1302"

    .line 948
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 949
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/k;->c()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    const-string v4, "\u6216\u540e\u53f0\u8fd0\u884c\u6ca1\u6709\u540e\u53f0\u5b9a\u4f4d\u6743\u9650"

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v5, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u548cWIFI\u4fe1\u606f\u5747\u4e3a\u7a7a\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u6388\u4e88APP\u5b9a\u4f4d\u6743\u9650"

    .line 950
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 952
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->f(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 953
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 955
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_10
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v5, "\u83b7\u53d6\u5230\u7684\u57fa\u7ad9\u548cWIFI\u4fe1\u606f\u5747\u4e3a\u7a7a\uff0c\u8bf7\u79fb\u52a8\u5230\u6709WIFI\u7684\u533a\u57df\uff0c\u82e5\u786e\u5b9a\u5f53\u524d\u533a\u57df\u6709WIFI\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u6388\u4e88APP\u5b9a\u4f4d\u6743\u9650"

    .line 957
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 958
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->f(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 959
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 961
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    const/16 v1, 0xd

    iput v1, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const/16 v1, 0x853

    .line 965
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_12
    iget-object v6, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 972
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/restruct/k;->n()Lcom/autonavi/aps/amapapi/restruct/j;

    move-result-object v6

    .line 973
    invoke-static {v6}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Lcom/autonavi/aps/amapapi/restruct/j;)Z

    move-result v6

    const-string v10, "cgi"

    const-string v11, "cgiwifi"

    const/4 v12, 0x2

    const-string v13, "#"

    if-eqz v2, :cond_19

    const-string v5, "#network#"

    if-eq v2, v7, :cond_16

    if-eq v2, v12, :cond_13

    const/16 v2, 0xb

    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const/16 v2, 0x83f

    .line 1120
    invoke-static {v9, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    const-string v2, "#1101"

    .line 1124
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "get cgi failure#1101"

    .line 1125
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    :cond_13
    if-eqz v4, :cond_25

    .line 999
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1000
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1001
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1002
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1003
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1004
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1006
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    if-eqz v6, :cond_15

    :cond_14
    move-object v10, v11

    .line 1011
    :cond_15
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1012
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_8

    :cond_16
    if-eqz v4, :cond_25

    .line 979
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 980
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 981
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 982
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 983
    iget v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 985
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    if-eqz v6, :cond_18

    :cond_17
    move-object v10, v11

    .line 990
    :cond_18
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 991
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_8

    :cond_19
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1020
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    if-eqz v6, :cond_1a

    goto :goto_4

    :cond_1a
    const/4 v2, 0x0

    goto :goto_5

    :cond_1b
    :goto_4
    const/4 v2, 0x1

    :goto_5
    if-eqz v5, :cond_1c

    const/4 v4, 0x1

    goto :goto_6

    :cond_1c
    const/4 v4, 0x0

    :goto_6
    const/16 v14, 0x7e6

    if-nez v4, :cond_1f

    const/16 v15, 0x7e5

    if-eqz v6, :cond_1d

    iget-object v8, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1030
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1d

    iput v12, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const-string v2, "#0201"

    .line 1039
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9\uff0c\u5e76\u4e14WIFI\u6743\u9650\u88ab\u7981\u7528\uff0c\u8bf7\u5728\u5b89\u5168\u8f6f\u4ef6\u4e2d\u6253\u5f00\u5e94\u7528\u7684\u5b9a\u4f4d\u6743\u9650#0201"

    .line 1041
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1042
    invoke-static {v9, v15}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_1d
    iget-object v8, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1044
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ne v8, v7, :cond_1f

    iput v12, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    const-string v8, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9\uff0c\u5e76\u4e14\u641c\u5230\u7684WIFI\u6570\u91cf\u4e0d\u8db3\uff0c\u8bf7\u79fb\u52a8\u5230WIFI\u6bd4\u8f83\u4e30\u5bcc\u7684\u533a\u57df#0202"

    const-string v12, "#0202"

    if-nez v6, :cond_1e

    .line 1054
    invoke-virtual {v1, v12}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1056
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1057
    invoke-static {v9, v14}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    :cond_1e
    iget-object v14, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    const/4 v7, 0x0

    .line 1063
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/amap/api/col/3sl/ns;

    iget-boolean v7, v14, Lcom/amap/api/col/3sl/ns;->h:Z

    if-eqz v7, :cond_1f

    .line 1068
    invoke-virtual {v1, v12}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1069
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1071
    invoke-static {v9, v15}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-object v3

    .line 1080
    :cond_1f
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const-string v12, "network"

    const/4 v14, 0x0

    aput-object v12, v8, v14

    const-string v12, "#%s#"

    invoke-static {v7, v12, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    if-eqz v4, :cond_22

    .line 1082
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1083
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/restruct/d;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    .line 1084
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    if-eqz v6, :cond_21

    :cond_20
    move-object v10, v11

    :cond_21
    const-string v2, "network#"

    .line 1089
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1090
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1091
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_22
    if-eqz v2, :cond_23

    .line 1097
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_23
    const/4 v2, 0x2

    iput v2, v0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 1104
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v2

    if-nez v2, :cond_24

    const-string v2, "#0203"

    .line 1105
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9,\u5e76\u4e14\u5173\u95ed\u4e86WIFI\u5f00\u5173\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00WIFI\u5f00\u5173#0203"

    .line 1106
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_24
    const-string v2, "#0204"

    .line 1108
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u57fa\u7ad9\u4e3a\u4f2a\u57fa\u7ad9,\u5e76\u4e14\u6ca1\u6709\u641c\u7d22\u5230WIFI\uff0c\u8bf7\u79fb\u52a8\u5230WIFI\u6bd4\u8f83\u4e30\u5bcc\u7684\u533a\u57df#0204"

    .line 1109
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_7
    const/16 v1, 0x7e6

    .line 1115
    invoke-static {v9, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    .line 1129
    :cond_25
    :goto_8
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    .line 1130
    invoke-virtual {v3, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 1131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1133
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_27
    :goto_9
    return-object v3
.end method

.method private static c(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 2

    .line 1317
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "-5"

    .line 1318
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "1"

    .line 1319
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "2"

    .line 1320
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "14"

    .line 1321
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "24"

    .line 1322
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "-1"

    .line 1323
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    .line 1326
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x5

    .line 1324
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private d(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    :cond_0
    return-void
.end method

.method private i()V
    .locals 6

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_0

    .line 253
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 255
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->j()I

    move-result v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 256
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v2

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 257
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationProtocol()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    move-result-object v4

    sget-object v5, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->HTTPS:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;

    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationProtocol;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 256
    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/autonavi/aps/amapapi/trans/c;->a(JZI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private j()I
    .locals 4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 270
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 271
    sget-object v0, Lcom/autonavi/aps/amapapi/b$1;->a:[I

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method private k()V
    .locals 6

    .line 381
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 383
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 384
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 385
    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 386
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 387
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocationLatest()Z

    move-result v4

    iput-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 388
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isSensorEnable()Z

    move-result v4

    iput-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->z:Z

    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    if-ne v3, v4, :cond_0

    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    if-ne v2, v4, :cond_0

    iget-boolean v4, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    if-ne v1, v4, :cond_0

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    if-eq v0, v4, :cond_1

    .line 395
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->s()V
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

    :cond_1
    :goto_2
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/b;->q:Z

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->p:Z

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-void
.end method

.method private l()V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    if-eqz v2, :cond_0

    .line 694
    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "Aps"

    const-string v3, "destroy"

    .line 698
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->F:Z

    .line 707
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Z)V

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->F:Z

    .line 711
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/k;->c(Z)V

    :cond_2
    return-void

    :catchall_1
    move-exception v1

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    .line 704
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method private m()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    if-nez v0, :cond_0

    .line 737
    new-instance v0, Lcom/autonavi/aps/amapapi/b$a;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/b$a;-><init>(Lcom/autonavi/aps/amapapi/b;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    if-nez v0, :cond_1

    .line 741
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 742
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    .line 743
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.STATE_CHANGE"

    .line 744
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->h:Lcom/autonavi/aps/amapapi/b$a;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->G:Landroid/content/IntentFilter;

    .line 746
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Aps"

    const-string v2, "initBroadcastListener"

    .line 752
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private n()[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    if-nez v0, :cond_0

    .line 1181
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/f;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_1

    .line 1184
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1193
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v4

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v6, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    iget-object v7, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    iget-object v8, p0, Lcom/autonavi/aps/amapapi/b;->C:Ljava/lang/String;

    iget-object v9, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    invoke-virtual/range {v1 .. v9}, Lcom/autonavi/aps/amapapi/trans/f;->a(Landroid/content/Context;ZZLcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/k;Landroid/net/ConnectivityManager;Ljava/lang/String;Lcom/autonavi/aps/amapapi/restruct/g;)V

    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    .line 1196
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/trans/f;->a()[B

    move-result-object v0

    return-object v0
.end method

.method private o()Z
    .locals 6

    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    return v4

    .line 1709
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/b;->k:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v5, v0, v2

    if-lez v5, :cond_1

    return v4

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private p()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->m:Z

    .line 1745
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/k;->a(Z)V

    return-void
.end method

.method private q()Z
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_0

    .line 1801
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 1803
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method private r()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1817
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method private s()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz v0, :cond_0

    .line 1984
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/storage/a;->a()V

    :cond_0
    const/4 v0, 0x0

    .line 1986
    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->M:Z

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    if-eqz v0, :cond_1

    .line 1990
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/filters/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "Aps"

    const-string v2, "cleanCache"

    .line 1994
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(DD)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    move-wide v2, p1

    move-wide v4, p3

    .line 2006
    invoke-virtual/range {v0 .. v5}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;DD)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\"status\":\"1\""

    .line 2007
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    .line 2008
    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/trans/e;->a(Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 2009
    invoke-virtual {v0, p1, p2}, Lcom/autonavi/aps/amapapi/model/a;->setLatitude(D)V

    .line 2010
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

    .line 421
    invoke-virtual/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->d()V

    const-string v0, "conitue"

    .line 422
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v4, 0x1

    if-nez v0, :cond_0

    const-string v0, "#0101"

    .line 427
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string v2, "context is null#0101"

    .line 428
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 429
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    return-object v0

    :cond_0
    iget v0, v1, Lcom/autonavi/aps/amapapi/b;->I:I

    add-int/2addr v0, v4

    iput v0, v1, Lcom/autonavi/aps/amapapi/b;->I:I

    if-ne v0, v4, :cond_1

    .line 433
    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->p()V

    :cond_1
    iget-wide v5, v1, Lcom/autonavi/aps/amapapi/b;->k:J

    .line 436
    invoke-direct {v1, v5, v6}, Lcom/autonavi/aps/amapapi/b;->a(J)Z

    move-result v0

    const/4 v5, 0x2

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 437
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, v1, Lcom/autonavi/aps/amapapi/b;->s:Z

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 443
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    .line 445
    invoke-virtual {v0, v5}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    :cond_2
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    return-object v0

    :cond_3
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v0, :cond_5

    iget-boolean v6, v1, Lcom/autonavi/aps/amapapi/b;->z:Z

    if-eqz v6, :cond_4

    .line 453
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->a()V

    goto :goto_0

    .line 455
    :cond_4
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->b()V

    :cond_5
    :goto_0
    const/4 v6, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 462
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocationLatest()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 463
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

    :goto_2
    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v7, :cond_8

    .line 467
    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/restruct/k;->b(Z)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 468
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    const-string v7, "getLocation getScanResultsParam"

    .line 471
    invoke-static {v0, v3, v7}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_3
    :try_start_1
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_9

    .line 476
    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->q()Z

    move-result v7

    invoke-virtual {v0, v6, v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    const-string v7, "getLocation getCgiListParam"

    .line 479
    invoke-static {v0, v3, v7}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    :cond_9
    :goto_4
    invoke-direct/range {p0 .. p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 485
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, v1, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 495
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    return-object v0

    :cond_a
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 498
    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object v0

    iput-object v0, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    const/4 v3, 0x4

    if-eqz v0, :cond_b

    .line 499
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->o()Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0xf

    const-string v5, "networkLocation has been mocked!#1502"

    .line 500
    invoke-static {v0, v5}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    const-string v5, "#1502"

    .line 502
    invoke-virtual {v2, v5}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 503
    invoke-virtual {v0, v4}, Lcom/autonavi/aps/amapapi/model/a;->setMock(Z)V

    .line 504
    invoke-virtual {v0, v3}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    return-object v0

    .line 507
    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/autonavi/aps/amapapi/b;->o()Z

    move-result v9

    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v0, 0x0

    if-eqz v8, :cond_c

    iget-object v11, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v11, :cond_c

    iget-object v7, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v10, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iget-object v14, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v15, 0x0

    .line 511
    invoke-virtual/range {v7 .. v15}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/e;ZLcom/autonavi/aps/amapapi/model/a;Lcom/autonavi/aps/amapapi/restruct/k;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/Context;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v7

    goto :goto_5

    :cond_c
    move-object v7, v0

    .line 513
    :goto_5
    invoke-static {v7}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v8

    if-eqz v8, :cond_d

    .line 514
    invoke-virtual {v7, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    .line 516
    invoke-direct {v1, v7}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    goto :goto_6

    .line 519
    :cond_d
    invoke-direct {v1, v4, v2}, Lcom/autonavi/aps/amapapi/b;->b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v7

    .line 520
    invoke-static {v7}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v8

    if-eqz v8, :cond_f

    const-string v0, "new"

    .line 521
    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 522
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_e

    iget-object v2, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    .line 524
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/d;)V

    .line 526
    :cond_e
    invoke-direct {v1, v7}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    goto :goto_6

    :cond_f
    iget-object v9, v1, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v9, :cond_10

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v12, :cond_10

    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    const/4 v10, 0x0

    iget-object v11, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v13, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iget-object v14, v1, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iget-object v15, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/16 v16, 0x1

    .line 535
    invoke-virtual/range {v8 .. v16}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/e;ZLcom/autonavi/aps/amapapi/model/a;Lcom/autonavi/aps/amapapi/restruct/k;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/Context;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 537
    :cond_10
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v8

    if-eqz v8, :cond_11

    const-string v7, "#0001"

    .line 540
    invoke-virtual {v2, v7}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 541
    invoke-virtual {v0, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    .line 542
    invoke-direct {v1, v0}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    move-object v7, v0

    :cond_11
    :goto_6
    :try_start_2
    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_15

    if-eqz v7, :cond_15

    .line 551
    invoke-static {}, Lcom/autonavi/aps/amapapi/restruct/k;->b()J

    move-result-wide v8

    const-wide/16 v10, 0xf

    cmp-long v0, v8, v10

    if-gtz v0, :cond_12

    .line 554
    invoke-virtual {v7, v4}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_7

    :cond_12
    const-wide/16 v10, 0x78

    cmp-long v0, v8, v10

    if-gtz v0, :cond_13

    .line 556
    invoke-virtual {v7, v5}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_7

    :cond_13
    const-wide/16 v4, 0x258

    cmp-long v0, v8, v4

    if-gtz v0, :cond_14

    const/4 v0, 0x3

    .line 558
    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V

    goto :goto_7

    .line 560
    :cond_14
    invoke-virtual {v7, v3}, Lcom/autonavi/aps/amapapi/model/a;->setTrustedLevel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_7

    :catchall_2
    nop

    :cond_15
    :goto_7
    iget-object v8, v1, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v9, v1, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iget-object v10, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iget-object v12, v1, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v13, 0x1

    move-object v11, v7

    .line 570
    invoke-virtual/range {v8 .. v13}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    .line 572
    invoke-static {v7}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 582
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v6, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    if-eqz v7, :cond_17

    iget-boolean v0, v1, Lcom/autonavi/aps/amapapi/b;->z:Z

    if-eqz v0, :cond_16

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v0, :cond_16

    .line 590
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->c()D

    move-result-wide v2

    invoke-virtual {v7, v2, v3}, Lcom/autonavi/aps/amapapi/model/a;->setAltitude(D)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    .line 591
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->d()F

    move-result v0

    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->setBearing(F)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    .line 592
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/b;->e()D

    move-result-wide v2

    double-to-float v0, v2

    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->setSpeed(F)V

    goto :goto_8

    :cond_16
    const-wide/16 v2, 0x0

    .line 594
    invoke-virtual {v7, v2, v3}, Lcom/autonavi/aps/amapapi/model/a;->setAltitude(D)V

    const/4 v0, 0x0

    .line 595
    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->setBearing(F)V

    .line 596
    invoke-virtual {v7, v0}, Lcom/autonavi/aps/amapapi/model/a;->setSpeed(F)V

    .line 599
    :cond_17
    :goto_8
    invoke-direct {v1, v7}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    iget-object v0, v1, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    return-object v0
.end method

.method public final varargs a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->s:Z

    .line 612
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Z)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    .line 614
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1
.end method

.method public final a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "statics"

    .line 1878
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "first"

    .line 1881
    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string p1, "#0101"

    .line 1888
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const-string p2, "context is null#0101"

    .line 1889
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    const/16 p2, 0x7db

    .line 1890
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1891
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_2

    .line 1894
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->o()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "#1502"

    .line 1895
    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    const/16 p1, 0xf

    const-string p2, "networkLocation has been mocked!#1502"

    .line 1896
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1899
    :cond_2
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/b;->b()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 1902
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget p1, p0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1903
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    .line 1906
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/autonavi/aps/amapapi/b;->b(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1907
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result p2

    if-eqz p2, :cond_5

    sget-boolean p2, Lcom/autonavi/aps/amapapi/b;->Q:Z

    if-nez p2, :cond_5

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1909
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz p2, :cond_4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    .line 1911
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/autonavi/aps/amapapi/restruct/d;)V

    .line 1914
    :cond_4
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    :cond_5
    sput-boolean v1, Lcom/autonavi/aps/amapapi/b;->Q:Z

    return-object p1
.end method

.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_0

    .line 227
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b()V

    :cond_0
    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-void

    .line 194
    :cond_0
    new-instance v0, Lcom/autonavi/aps/amapapi/filters/a;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/filters/a;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    .line 195
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 196
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->b(Landroid/content/Context;)Ljava/lang/String;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v1, "wifi"

    .line 198
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 199
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/k;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->N:Landroid/os/Handler;

    invoke-direct {v1, v2, v0, v3}, Lcom/autonavi/aps/amapapi/restruct/k;-><init>(Landroid/content/Context;Landroid/net/wifi/WifiManager;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-nez v0, :cond_2

    .line 202
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->N:Landroid/os/Handler;

    invoke-direct {v0, v1, v2}, Lcom/autonavi/aps/amapapi/restruct/e;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 204
    :cond_2
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/g;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->N:Landroid/os/Handler;

    invoke-direct {v0, p1, v1}, Lcom/autonavi/aps/amapapi/restruct/g;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-nez p1, :cond_3

    .line 209
    new-instance p1, Lcom/autonavi/aps/amapapi/storage/a;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/storage/a;-><init>()V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    :cond_3
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-nez p1, :cond_4

    .line 213
    new-instance p1, Lcom/autonavi/aps/amapapi/trans/e;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/trans/e;-><init>()V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    .line 216
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "Aps"

    const-string v1, "initBase"

    .line 217
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->N:Landroid/os/Handler;

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 2022
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 2026
    :cond_1
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/restruct/f;-><init>()V

    .line 2027
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    .line 2028
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    .line 2029
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    .line 2030
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 2031
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    .line 2032
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    .line 2033
    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/restruct/g;->a(Lcom/autonavi/aps/amapapi/restruct/f;)V

    .line 2035
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result p1

    const/16 v1, 0xc

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    .line 2036
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/restruct/g;->b(Lcom/autonavi/aps/amapapi/restruct/f;)V

    :cond_3
    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 7

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez p1, :cond_0

    .line 348
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 351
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

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/restruct/k;->a(ZZZJ)V

    .line 353
    :cond_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->i()V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 355
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/storage/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_2
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 359
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/trans/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_3
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->i:Lcom/amap/api/location/AMapLocationClientOption;

    .line 363
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNoLocReqCgiEnable()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->c(Z)V

    .line 366
    :cond_4
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->k()V

    return-void
.end method

.method public final a(Lcom/autonavi/aps/amapapi/model/a;I)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 2045
    :cond_0
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 2048
    :cond_1
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/restruct/f;-><init>()V

    .line 2049
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    .line 2050
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    .line 2051
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLatitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    .line 2052
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLongitude()D

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    .line 2053
    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    .line 2054
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->d()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/f;->g:I

    .line 2055
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->l()I

    move-result p1

    iput p1, v0, Lcom/autonavi/aps/amapapi/restruct/f;->h:I

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    .line 2056
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/restruct/g;->c(Lcom/autonavi/aps/amapapi/restruct/f;)V

    return-void
.end method

.method public final a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_0

    .line 718
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Z)V

    :cond_0
    return-void
.end method

.method public final b(Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 6

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v0, :cond_0

    .line 1831
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->o()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p1, 0xf

    const-string v0, "networkLocation has been mocked!#1502"

    .line 1832
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 1837
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget p1, p0, Lcom/autonavi/aps/amapapi/b;->x:I

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 1839
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    return-object p1

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    move v5, p1

    .line 1842
    invoke-virtual/range {v0 .. v5}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1

    .line 1843
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1845
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->d(Lcom/autonavi/aps/amapapi/model/a;)V

    :cond_2
    return-object p1
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 236
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/trans/c;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/c;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->n:Lcom/autonavi/aps/amapapi/trans/c;

    .line 237
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->i()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const-string v1, "connectivity"

    .line 239
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->b:Landroid/net/ConnectivityManager;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    if-nez v0, :cond_1

    .line 242
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/f;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/trans/f;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->l:Lcom/autonavi/aps/amapapi/trans/f;

    :cond_1
    return-void
.end method

.method public final b(Lcom/autonavi/aps/amapapi/a;)V
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->v:Z

    if-eqz v1, :cond_0

    return-void

    .line 1770
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->r()V

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    if-eqz v1, :cond_1

    .line 1773
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->m()V

    :cond_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v1, :cond_2

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->t:Z

    .line 1778
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/k;->b(Z)V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 1779
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/k;->e()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    :cond_2
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v1, :cond_3

    .line 1783
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->q()Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V

    .line 1786
    :cond_3
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->c(Lcom/autonavi/aps/amapapi/a;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    .line 1787
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    .line 1789
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/b;->a(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "Aps"

    const-string v2, "initFirstLocateParam"

    .line 1792
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->v:Z

    return-void
.end method

.method public final b(Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 7

    .line 1927
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->L:Ljava/lang/String;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    const/4 v6, 0x1

    move-object v4, p1

    .line 1928
    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/aps/amapapi/storage/a;->a(Ljava/lang/String;Ljava/lang/StringBuilder;Lcom/autonavi/aps/amapapi/model/a;Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    if-nez v0, :cond_0

    .line 302
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/b;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    .line 309
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->m()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 311
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/restruct/k;->b(Z)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    .line 312
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->e()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_2

    .line 315
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->q()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V

    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 317
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/storage/a;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 321
    invoke-direct {p0, v0}, Lcom/autonavi/aps/amapapi/b;->b(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/b;->w:Z

    return-void
.end method

.method public final d()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    .line 410
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->o:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 411
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->C:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->v:Z

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/b;->w:Z

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->e:Lcom/autonavi/aps/amapapi/storage/a;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    .line 646
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/storage/a;->b(Landroid/content/Context;)V

    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->B:Lcom/autonavi/aps/amapapi/filters/a;

    if-eqz v1, :cond_1

    .line 649
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/filters/a;->a()V

    :cond_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    if-eqz v1, :cond_2

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->f:Lcom/autonavi/aps/amapapi/trans/e;

    :cond_2
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->O:Lcom/autonavi/aps/amapapi/restruct/g;

    if-eqz v1, :cond_3

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/b;->F:Z

    .line 655
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/restruct/g;->a(Z)V

    .line 658
    :cond_3
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/b;->l()V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->g:Ljava/util/ArrayList;

    if-eqz v1, :cond_4

    .line 660
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_4
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->y:Lcom/autonavi/aps/amapapi/restruct/b;

    if-eqz v1, :cond_5

    .line 668
    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/b;->f()V

    :cond_5
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->j:Lcom/autonavi/aps/amapapi/model/a;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->u:Ljava/lang/StringBuilder;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->H:Landroid/location/LocationManager;

    return-void
.end method

.method public final f()V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 1754
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->d()V

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    if-nez v0, :cond_1

    .line 1943
    new-instance v0, Lcom/autonavi/aps/amapapi/c;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->d:Lcom/autonavi/aps/amapapi/restruct/e;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/b;->N:Landroid/os/Handler;

    .line 1947
    invoke-virtual {v2, v0, v1, v3}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/autonavi/aps/amapapi/restruct/e;Lcom/autonavi/aps/amapapi/restruct/k;Landroid/os/Handler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "as"

    const-string v2, "stc"

    .line 1950
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final h()V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/b;->R:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 1966
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->a()V

    :cond_0
    return-void
.end method
