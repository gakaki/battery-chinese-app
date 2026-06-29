.class public final Lcom/amap/api/col/3l/hv;
.super Lcom/amap/api/col/3l/id;
.source "ADIURequest.java"


# instance fields
.field private a:[B

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([BLjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Lcom/amap/api/col/3l/id;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/amap/api/col/3l/hv;->a:[B

    .line 17
    iput-object p2, p0, Lcom/amap/api/col/3l/hv;->b:Ljava/util/Map;

    .line 18
    sget-object p1, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/hv;->setDegradeAbility(Lcom/amap/api/col/3l/id$a;)V

    .line 19
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/hv;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    return-void
.end method


# virtual methods
.method public final getEntityBytes()[B
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/amap/api/col/3l/hv;->a:[B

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

    .line 30
    iget-object v0, p0, Lcom/amap/api/col/3l/hv;->b:Ljava/util/Map;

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 1

    const-string v0, "https://adiu.amap.com/ws/device/adius"

    return-object v0
.end method
