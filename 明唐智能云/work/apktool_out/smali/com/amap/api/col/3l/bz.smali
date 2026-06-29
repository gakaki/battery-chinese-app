.class public final Lcom/amap/api/col/3l/bz;
.super Lcom/amap/api/col/3l/db;
.source "OfflineDownloadRequest.java"


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/amap/api/col/3l/db;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/amap/api/col/3l/bz;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 43
    invoke-virtual {p0}, Lcom/amap/api/col/3l/bz;->getURL()Ljava/lang/String;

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

    .line 22
    new-instance v0, Ljava/util/Hashtable;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/Hashtable;-><init>(I)V

    const-string v1, "User-Agent"

    const-string v2, "MAC=channel:amapapi"

    .line 27
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/amap/api/col/3l/bz;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final isSupportIPV6()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
