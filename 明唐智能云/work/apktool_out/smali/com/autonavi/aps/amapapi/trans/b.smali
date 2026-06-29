.class public final Lcom/autonavi/aps/amapapi/trans/b;
.super Lcom/amap/api/col/3l/fp;
.source "HttpRequest.java"


# instance fields
.field a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field c:Ljava/lang/String;

.field d:[B

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/3l/fp;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->a:Ljava/util/Map;

    .line 23
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->b:Ljava/util/Map;

    const-string v1, ""

    .line 24
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/trans/b;->c:Ljava/lang/String;

    .line 53
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->d:[B

    .line 62
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/b;->c:Ljava/lang/String;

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

    .line 26
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/b;->a:Ljava/util/Map;

    return-void
.end method

.method public final a([B)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/b;->d:[B

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/b;->e:Ljava/lang/String;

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

    .line 30
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/b;->b:Ljava/util/Map;

    return-void
.end method

.method public final getEntityBytes()[B
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->d:[B

    return-object v0
.end method

.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->e:Ljava/lang/String;

    return-object v0

    .line 74
    :cond_0
    invoke-super {p0}, Lcom/amap/api/col/3l/fp;->getIPV6URL()Ljava/lang/String;

    move-result-object v0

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

    .line 41
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->b:Ljava/util/Map;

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

    .line 36
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->a:Ljava/util/Map;

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/b;->c:Ljava/lang/String;

    return-object v0
.end method
