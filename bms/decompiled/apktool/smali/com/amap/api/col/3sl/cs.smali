.class public final Lcom/amap/api/col/3sl/cs;
.super Lcom/amap/api/col/3sl/hz;
.source "CustomStyleRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/cs$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/hz<",
        "Ljava/lang/String;",
        "Lcom/amap/api/col/3sl/cs$a;",
        ">;"
    }
.end annotation


# instance fields
.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private final i:Ljava/lang/String;

.field private j:Z

.field private k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/hz;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const-string p1, "1.0"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->g:Ljava/lang/String;

    const-string p1, "0"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->h:Ljava/lang/String;

    const-string p1, "lastModified"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->i:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/cs;->j:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->k:Ljava/lang/String;

    const-string p1, "/map/styles"

    .line 47
    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->d:Ljava/lang/String;

    const/4 p1, 0x1

    .line 50
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/cs;->e:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/hz;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const-string p1, "1.0"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->g:Ljava/lang/String;

    const-string p1, "0"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->h:Ljava/lang/String;

    const-string p1, "lastModified"

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->i:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->k:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/cs;->j:Z

    if-eqz p3, :cond_0

    const-string p1, "/sdk/map/styles"

    .line 62
    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->d:Ljava/lang/String;

    const/4 p1, 0x0

    .line 63
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/cs;->isPostFlag:Z

    goto :goto_0

    :cond_0
    const-string p1, "/map/styles"

    .line 65
    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->d:Ljava/lang/String;

    :goto_0
    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/cs;->e:Z

    return-void
.end method

.method private b(Lcom/amap/api/col/3sl/ld;)Lcom/amap/api/col/3sl/cs$a;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 82
    iget-object v0, p1, Lcom/amap/api/col/3sl/ld;->a:[B

    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/cs;->b([B)Lcom/amap/api/col/3sl/cs$a;

    move-result-object v0

    .line 83
    iget-object v1, v0, Lcom/amap/api/col/3sl/cs$a;->a:[B

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, v0, Lcom/amap/api/col/3sl/cs$a;->d:Z

    .line 86
    iget-object v1, p1, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    const-string v3, "lastModified"

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 87
    iget-object p1, p1, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_2

    .line 88
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 89
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v0, Lcom/amap/api/col/3sl/cs$a;->c:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private b([B)Lcom/amap/api/col/3sl/cs$a;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    .line 100
    new-instance v0, Lcom/amap/api/col/3sl/cs$a;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/cs$a;-><init>()V

    .line 101
    iput-object p1, v0, Lcom/amap/api/col/3sl/cs$a;->a:[B

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/cs;->j:Z

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    .line 104
    array-length v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 105
    iput-object v2, v0, Lcom/amap/api/col/3sl/cs$a;->a:[B

    goto :goto_0

    .line 106
    :cond_0
    iget-object v1, v0, Lcom/amap/api/col/3sl/cs$a;->a:[B

    array-length v1, v1

    const/16 v3, 0x400

    if-gt v1, v3, :cond_1

    .line 114
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v3, "utf-8"

    invoke-direct {v1, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p1, "errcode"

    .line 115
    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 117
    iput-object v2, v0, Lcom/amap/api/col/3sl/cs$a;->a:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v1, "CustomStyleRequest"

    const-string v2, "loadData"

    .line 120
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object v0
.end method


# virtual methods
.method protected final synthetic a(Lcom/amap/api/col/3sl/ld;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/cs;->b(Lcom/amap/api/col/3sl/ld;)Lcom/amap/api/col/3sl/cs$a;

    move-result-object p1

    return-object p1
.end method

.method protected final bridge synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected final synthetic a([B)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/cs;->b([B)Lcom/amap/api/col/3sl/cs$a;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->k:Ljava/lang/String;

    return-void
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->f:Ljava/lang/String;

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cs;->h:Ljava/lang/String;

    return-void
.end method

.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 210
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cs;->getURL()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getParams()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    new-instance v0, Ljava/util/Hashtable;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Hashtable;-><init>(I)V

    .line 173
    iget-object v1, p0, Lcom/amap/api/col/3sl/cs;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "key"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/cs;->j:Z

    if-nez v1, :cond_0

    const-string v1, "output"

    const-string v2, "bin"

    .line 177
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "sdkType"

    iget-object v2, p0, Lcom/amap/api/col/3sl/cs;->k:Ljava/lang/String;

    .line 181
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    const-string v1, "styleid"

    iget-object v2, p0, Lcom/amap/api/col/3sl/cs;->f:Ljava/lang/String;

    .line 184
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "protocol"

    iget-object v2, p0, Lcom/amap/api/col/3sl/cs;->g:Ljava/lang/String;

    .line 187
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ispublic"

    const-string v2, "1"

    .line 190
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "lastModified"

    iget-object v2, p0, Lcom/amap/api/col/3sl/cs;->h:Ljava/lang/String;

    .line 193
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    invoke-static {}, Lcom/amap/api/col/3sl/ik;->a()Ljava/lang/String;

    move-result-object v1

    .line 196
    iget-object v2, p0, Lcom/amap/api/col/3sl/cs;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/amap/api/col/3sl/ik;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ts"

    .line 198
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "scode"

    .line 199
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final getRequestHead()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 137
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/it;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 144
    :goto_0
    new-instance v1, Ljava/util/Hashtable;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Ljava/util/Hashtable;-><init>(I)V

    const-string v2, "User-Agent"

    .line 145
    sget-object v3, Lcom/amap/api/col/3sl/x;->c:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Accept-Encoding"

    const-string v3, "gzip"

    .line 146
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    const-string v4, "3dmap"

    aput-object v4, v3, v0

    const-string v0, "platform=Android&sdkversion=%s&product=%s"

    invoke-static {v2, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "platinfo"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object v0, p0, Lcom/amap/api/col/3sl/cs;->c:Landroid/content/Context;

    .line 152
    invoke-static {v0}, Lcom/amap/api/col/3sl/ik;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "x-INFO"

    .line 150
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    iget-object v0, p0, Lcom/amap/api/col/3sl/cs;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "key"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "logversion"

    const-string v2, "2.1"

    .line 154
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://restsdk.amap.com/v4"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/cs;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isSupportIPV6()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
