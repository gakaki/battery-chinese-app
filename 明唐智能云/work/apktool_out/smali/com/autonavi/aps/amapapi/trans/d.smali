.class public final Lcom/autonavi/aps/amapapi/trans/d;
.super Lcom/amap/api/col/3l/hx;
.source "LocationRequest.java"


# instance fields
.field d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:[B

.field h:[B

.field i:Z

.field j:Ljava/lang/String;

.field k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field p:Z

.field private q:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)V
    .locals 0

    .line 120
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/hx;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)V

    const/4 p1, 0x0

    .line 22
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->d:Ljava/util/Map;

    const-string p2, ""

    .line 23
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/trans/d;->q:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/trans/d;->e:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/trans/d;->f:Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->g:[B

    .line 27
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->h:[B

    const/4 p2, 0x0

    .line 61
    iput-boolean p2, p0, Lcom/autonavi/aps/amapapi/trans/d;->i:Z

    .line 62
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->j:Ljava/lang/String;

    .line 63
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->k:Ljava/util/Map;

    .line 143
    iput-boolean p2, p0, Lcom/autonavi/aps/amapapi/trans/d;->p:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->j:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->k:Ljava/util/Map;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->i:Z

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->e:Ljava/lang/String;

    return-void
.end method

.method public final b(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->d:Ljava/util/Map;

    return-void
.end method

.method public final b(Z)V
    .locals 0

    .line 149
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->p:Z

    return-void
.end method

.method public final b([B)V
    .locals 2

    const/4 v0, 0x0

    .line 36
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_0

    .line 38
    :try_start_1
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/trans/d;->a([B)[B

    move-result-object v0

    .line 40
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 41
    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 43
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->h:[B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 52
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 45
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    .line 49
    :try_start_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 52
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_1
    return-void

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_2

    .line 49
    :try_start_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 55
    :cond_2
    :goto_2
    throw p1
.end method

.method public final c(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->f:Ljava/lang/String;

    return-void
.end method

.method public final c([B)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->g:[B

    return-void
.end method

.method public final c()[B
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->g:[B

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 1

    .line 165
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->q:Ljava/lang/String;

    return-void

    :cond_0
    const-string p1, ""

    .line 168
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/d;->q:Ljava/lang/String;

    return-void
.end method

.method public final d()[B
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->h:[B

    return-object v0
.end method

.method public final f()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->i:Z

    return v0
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final getIPDNSName()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->q:Ljava/lang/String;

    return-object v0
.end method

.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->k:Ljava/util/Map;

    return-object v0
.end method

.method public final getRequestHead()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->d:Ljava/util/Map;

    return-object v0
.end method

.method public final getSDKName()Ljava/lang/String;
    .locals 1

    const-string v0, "loc"

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->e:Ljava/lang/String;

    return-object v0
.end method

.method protected final h()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/d;->p:Z

    return v0
.end method
