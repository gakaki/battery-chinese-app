.class final Lcom/amap/api/col/3l/bs$b;
.super Lcom/amap/api/col/3l/db;
.source "NetFileFetch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/bs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 241
    invoke-direct {p0}, Lcom/amap/api/col/3l/db;-><init>()V

    .line 242
    iput-object p1, p0, Lcom/amap/api/col/3l/bs$b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 257
    invoke-virtual {p0}, Lcom/amap/api/col/3l/bs$b;->getURL()Ljava/lang/String;

    move-result-object v0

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

    .line 252
    iget-object v0, p0, Lcom/amap/api/col/3l/bs$b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final isSupportIPV6()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
