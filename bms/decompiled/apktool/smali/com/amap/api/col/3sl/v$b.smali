.class final Lcom/amap/api/col/3sl/v$b;
.super Lcom/amap/api/col/3sl/dc;
.source "AuthTaskDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field private final a:Lcom/amap/api/col/3sl/v$a;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/v$a;)V
    .locals 0

    .line 313
    invoke-direct {p0}, Lcom/amap/api/col/3sl/dc;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/v$b;->a:Lcom/amap/api/col/3sl/v$a;

    return-void
.end method


# virtual methods
.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 337
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/v$b;->getURL()Ljava/lang/String;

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

    iget-object v0, p0, Lcom/amap/api/col/3sl/v$b;->a:Lcom/amap/api/col/3sl/v$a;

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/v$a;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final isSupportIPV6()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
