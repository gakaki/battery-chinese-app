.class public final Lcom/amap/api/col/3l/iz;
.super Lcom/amap/api/col/3l/ja;
.source "TimeUpdateStrategy.java"


# instance fields
.field protected a:I

.field protected b:J

.field private d:Ljava/lang/String;

.field private e:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/amap/api/col/3l/ja;)V
    .locals 0

    .line 28
    invoke-direct {p0, p4}, Lcom/amap/api/col/3l/ja;-><init>(Lcom/amap/api/col/3l/ja;)V

    .line 29
    iput p2, p0, Lcom/amap/api/col/3l/iz;->a:I

    .line 30
    iput-object p3, p0, Lcom/amap/api/col/3l/iz;->d:Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/amap/api/col/3l/iz;->e:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a_(Z)V
    .locals 3

    .line 49
    invoke-super {p0, p1}, Lcom/amap/api/col/3l/ja;->a_(Z)V

    if-eqz p1, :cond_0

    .line 51
    iget-object p1, p0, Lcom/amap/api/col/3l/iz;->d:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2056
    iput-wide v0, p0, Lcom/amap/api/col/3l/iz;->b:J

    .line 2057
    iget-object v2, p0, Lcom/amap/api/col/3l/iz;->e:Landroid/content/Context;

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, p1, v0}, Lcom/amap/api/col/3l/gw;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected final c()Z
    .locals 5

    .line 37
    iget-wide v0, p0, Lcom/amap/api/col/3l/iz;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 38
    iget-object v0, p0, Lcom/amap/api/col/3l/iz;->d:Ljava/lang/String;

    .line 1061
    iget-object v1, p0, Lcom/amap/api/col/3l/iz;->e:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/gw;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1062
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1065
    :cond_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 38
    :goto_0
    iput-wide v2, p0, Lcom/amap/api/col/3l/iz;->b:J

    .line 40
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 41
    iget-wide v2, p0, Lcom/amap/api/col/3l/iz;->b:J

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/amap/api/col/3l/iz;->a:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method
