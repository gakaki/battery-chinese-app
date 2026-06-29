.class public final Lcom/amap/api/col/3sl/jw;
.super Lcom/amap/api/col/3sl/io;
.source "LogUpdateRequest.java"


# instance fields
.field private a:[B

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>([BLjava/lang/String;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/amap/api/col/3sl/io;-><init>()V

    const-string v0, "1"

    iput-object v0, p0, Lcom/amap/api/col/3sl/jw;->b:Ljava/lang/String;

    .line 23
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lcom/amap/api/col/3sl/jw;->a:[B

    iput-object p2, p0, Lcom/amap/api/col/3sl/jw;->b:Ljava/lang/String;

    .line 25
    sget-object p1, Lcom/amap/api/col/3sl/lc$a;->e:Lcom/amap/api/col/3sl/lc$a;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/jw;->setDegradeAbility(Lcom/amap/api/col/3sl/lc$a;)V

    .line 26
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/jw;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    return-void
.end method


# virtual methods
.method public final getEntityBytes()[B
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jw;->a:[B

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getRequestHead()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Content-Type"

    const-string v2, "application/zip"

    .line 41
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3sl/jw;->a:[B

    .line 42
    array-length v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Content-Length"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 7

    .line 55
    sget-object v0, Lcom/amap/api/col/3sl/ji;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "1"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/amap/api/col/3sl/jw;->b:Ljava/lang/String;

    aput-object v5, v1, v4

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const/4 v3, 0x3

    const-string v4, "open"

    aput-object v4, v1, v3

    .line 1030
    sget-object v3, Lcom/amap/api/col/3sl/ji;->a:Ljava/lang/String;

    invoke-static {v3}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object v3

    .line 1031
    array-length v4, v3

    const/16 v5, 0x32

    add-int/2addr v4, v5

    new-array v4, v4, [B

    iget-object v6, p0, Lcom/amap/api/col/3sl/jw;->a:[B

    .line 1032
    invoke-static {v6, v2, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1033
    array-length v6, v3

    invoke-static {v3, v2, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1034
    invoke-static {v4}, Lcom/amap/api/col/3sl/ip;->a([B)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 55
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isHostToIP()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
