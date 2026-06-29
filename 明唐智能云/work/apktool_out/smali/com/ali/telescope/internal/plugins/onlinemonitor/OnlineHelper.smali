.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;
.super Ljava/lang/Object;
.source "OnlineHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDimension(Ljava/lang/String;)[B
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    .line 22
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    invoke-static {v0}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v0

    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    .line 25
    invoke-static {v1}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static getMeasure(Ljava/lang/Double;)[B
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    .line 33
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    .line 35
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/ali/telescope/util/b;->a(D)[B

    move-result-object p0

    return-object p0
.end method
