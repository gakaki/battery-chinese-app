.class public Lcom/ali/telescope/internal/plugins/e/c;
.super Ljava/lang/Object;
.source "PageLoadBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public body:[B

.field public time:J


# direct methods
.method public constructor <init>(JLjava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/ali/telescope/internal/plugins/e/g;",
            ">;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/e/c;->time:J

    .line 31
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    const/16 p2, 0x10

    .line 40
    :try_start_0
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ali/telescope/internal/plugins/e/g;

    .line 41
    iget-object v3, v3, Lcom/ali/telescope/internal/plugins/e/g;->e:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    add-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v3

    add-int/2addr v2, v4

    add-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x8

    goto :goto_0

    :cond_0
    add-int/2addr p2, v2

    .line 45
    new-array p2, p2, [B

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    .line 49
    iget-wide v5, p0, Lcom/ali/telescope/internal/plugins/e/c;->time:J

    invoke-static {v5, v6}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v0

    invoke-static {p2, v0, v1}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result p2

    add-int/2addr p2, v1

    .line 50
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    invoke-static {v2}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v2

    invoke-static {v0, v2, p2}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result v0

    add-int/2addr p2, v0

    .line 51
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    invoke-static {p1}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object p1

    invoke-static {v0, p1, p2}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result p1

    add-int/2addr p2, p1

    .line 52
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ali/telescope/internal/plugins/e/g;

    .line 53
    iget-object v0, p3, Lcom/ali/telescope/internal/plugins/e/g;->e:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    .line 55
    invoke-static {v0}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v0

    .line 56
    iget-object v2, p3, Lcom/ali/telescope/internal/plugins/e/g;->e:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 57
    iget v3, p3, Lcom/ali/telescope/internal/plugins/e/g;->R:I

    invoke-static {v3}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v3

    .line 58
    iget v5, p3, Lcom/ali/telescope/internal/plugins/e/g;->S:I

    invoke-static {v5}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v5

    .line 59
    iget-wide v6, p3, Lcom/ali/telescope/internal/plugins/e/g;->w:J

    invoke-static {v6, v7}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object p3

    const/4 v6, 0x5

    new-array v6, v6, [[B

    aput-object v0, v6, v1

    const/4 v0, 0x1

    aput-object v2, v6, v0

    const/4 v0, 0x2

    aput-object v3, v6, v0

    const/4 v0, 0x3

    aput-object v5, v6, v0

    aput-object p3, v6, v4

    .line 61
    invoke-static {v6}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object p3

    .line 62
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    invoke-static {v0, p3, p2}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr p2, p3

    goto :goto_1

    :catch_0
    move-exception p1

    .line 66
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 72
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/c;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 77
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_OPEN_PREF:S

    return v0
.end method
