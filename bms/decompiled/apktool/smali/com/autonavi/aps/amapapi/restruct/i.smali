.class public final Lcom/autonavi/aps/amapapi/restruct/i;
.super Lcom/autonavi/aps/amapapi/restruct/a;
.source "WifiAgeEstimator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/autonavi/aps/amapapi/restruct/a<",
        "Lcom/amap/api/col/3sl/ns;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2, p3}, Lcom/autonavi/aps/amapapi/restruct/a;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;)V

    return-void
.end method

.method private static a(Lcom/amap/api/col/3sl/ns;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 15
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ns;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3sl/ns;J)V
    .locals 0

    if-eqz p0, :cond_0

    .line 40
    iput-wide p1, p0, Lcom/amap/api/col/3sl/ns;->f:J

    :cond_0
    return-void
.end method

.method private static b(Lcom/amap/api/col/3sl/ns;)I
    .locals 0

    if-nez p0, :cond_0

    const/16 p0, -0x71

    return p0

    .line 20
    :cond_0
    iget p0, p0, Lcom/amap/api/col/3sl/ns;->c:I

    return p0
.end method

.method private static c(Lcom/amap/api/col/3sl/ns;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 25
    :cond_0
    iget-wide v0, p0, Lcom/amap/api/col/3sl/ns;->f:J

    return-wide v0
.end method


# virtual methods
.method final bridge synthetic a(Ljava/lang/Object;J)V
    .locals 0

    .line 8
    check-cast p1, Lcom/amap/api/col/3sl/ns;

    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Lcom/amap/api/col/3sl/ns;J)V

    return-void
.end method

.method final b()J
    .locals 2

    .line 30
    sget v0, Lcom/autonavi/aps/amapapi/config/a;->e:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final synthetic b(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 8
    check-cast p1, Lcom/amap/api/col/3sl/ns;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/i;->a(Lcom/amap/api/col/3sl/ns;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method final synthetic c(Ljava/lang/Object;)I
    .locals 0

    .line 8
    check-cast p1, Lcom/amap/api/col/3sl/ns;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/i;->b(Lcom/amap/api/col/3sl/ns;)I

    move-result p1

    return p1
.end method

.method final c()J
    .locals 2

    .line 35
    sget v0, Lcom/autonavi/aps/amapapi/config/a;->f:I

    int-to-long v0, v0

    return-wide v0
.end method

.method final synthetic d(Ljava/lang/Object;)J
    .locals 2

    .line 8
    check-cast p1, Lcom/amap/api/col/3sl/ns;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/i;->c(Lcom/amap/api/col/3sl/ns;)J

    move-result-wide v0

    return-wide v0
.end method
