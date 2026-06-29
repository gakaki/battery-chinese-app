.class public Lc/t/m/g/z0;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:I

.field public final b:Landroid/content/SharedPreferences;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    .line 2
    iput v0, p0, Lc/t/m/g/z0;->a:I

    .line 10
    iput-object p1, p0, Lc/t/m/g/z0;->b:Landroid/content/SharedPreferences;

    .line 11
    iput-object p2, p0, Lc/t/m/g/z0;->c:Ljava/lang/String;

    .line 12
    invoke-virtual {p0}, Lc/t/m/g/z0;->a()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/z0;->d:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public a(J)J
    .locals 2

    const-wide/32 v0, 0x1b77400

    add-long/2addr p1, v0

    const-wide/32 v0, 0x5265c00

    .line 20
    rem-long/2addr p1, v0

    return-wide p1
.end method

.method public final a()Ljava/util/Map;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const-string v0, "MonthTrafficRecord"

    const-string v1, "readLastMonthTrafficFromSp: "

    .line 1
    new-instance v2, Ljava/util/Hashtable;

    const/16 v3, 0x28

    invoke-direct {v2, v3}, Ljava/util/Hashtable;-><init>(I)V

    .line 3
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/z0;->b:Landroid/content/SharedPreferences;

    iget-object v4, p0, Lc/t/m/g/z0;->c:Ljava/lang/String;

    const-string v5, ""

    invoke-static {v3, v4, v5}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-static {v3}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const-string v1, ","

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 6
    :goto_0
    invoke-static {v1}, Lc/t/m/g/b5;->c([Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 9
    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 10
    invoke-virtual {p0, v3, v4}, Lc/t/m/g/z0;->a(J)J

    move-result-wide v5

    const/4 v7, 0x1

    .line 11
    :goto_1
    array-length v8, v1

    if-ge v7, v8, :cond_3

    add-int/lit8 v8, v7, -0x1

    int-to-long v8, v8

    const-wide/32 v10, 0x5265c00

    mul-long v8, v8, v10

    sub-long v8, v3, v8

    sub-long/2addr v8, v5

    .line 13
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    aget-object v9, v1, v7

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 16
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "readLastMonthTrafficFromSp: error."

    invoke-static {v0, v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    return-object v2
.end method

.method public a(JJ)V
    .locals 3

    .line 17
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/z0;->a(J)J

    move-result-wide v0

    sub-long v0, p1, v0

    .line 18
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/z0;->c(J)J

    move-result-wide p1

    .line 19
    iget-object v2, p0, Lc/t/m/g/z0;->d:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    add-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public b(J)J
    .locals 11

    .line 1
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/z0;->a(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    .line 2
    :goto_0
    iget v7, p0, Lc/t/m/g/z0;->a:I

    if-ge v4, v7, :cond_1

    int-to-long v7, v4

    const-wide/32 v9, 0x5265c00

    mul-long v7, v7, v9

    sub-long v7, p1, v7

    sub-long/2addr v7, v0

    .line 4
    iget-object v9, p0, Lc/t/m/g/z0;->d:Ljava/util/Map;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    if-nez v7, :cond_0

    move-wide v7, v2

    goto :goto_1

    .line 5
    :cond_0
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    :goto_1
    add-long/2addr v5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-wide v5
.end method

.method public c(J)J
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/z0;->a(J)J

    move-result-wide v0

    sub-long/2addr p1, v0

    .line 2
    iget-object v0, p0, Lc/t/m/g/z0;->d:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 3
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method public d(J)V
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/z0;->a(J)J

    move-result-wide v1

    const/4 v3, 0x0

    .line 3
    :goto_0
    iget v4, p0, Lc/t/m/g/z0;->a:I

    if-ge v3, v4, :cond_2

    if-nez v3, :cond_0

    .line 5
    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_0
    int-to-long v4, v3

    const-wide/32 v6, 0x5265c00

    mul-long v4, v4, v6

    sub-long v4, p1, v4

    sub-long/2addr v4, v1

    .line 8
    iget-object v6, p0, Lc/t/m/g/z0;->d:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    const-string v5, ","

    .line 9
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v4, :cond_1

    const-wide/16 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    :goto_1
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 11
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 12
    iget-object p2, p0, Lc/t/m/g/z0;->b:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lc/t/m/g/z0;->c:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 13
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "UploadLocalDirTask: saveOneMonthTrafficToSp: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lc/t/m/g/z0;->c:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MonthTrafficRecord"

    invoke-static {p2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
