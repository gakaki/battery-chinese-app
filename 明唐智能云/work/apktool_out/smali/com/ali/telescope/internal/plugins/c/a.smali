.class public Lcom/ali/telescope/internal/plugins/c/a;
.super Ljava/lang/Object;
.source "CpuBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public body:[B

.field public time:J


# direct methods
.method public constructor <init>(JLcom/ali/telescope/internal/plugins/c/c;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/c/a;->time:J

    const/16 p1, 0xc

    new-array p1, p1, [B

    .line 55
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    .line 59
    iget-wide p1, p3, Lcom/ali/telescope/internal/plugins/c/c;->a:J

    invoke-static {p1, p2}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object p1

    .line 60
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result p1

    add-int/2addr p1, v0

    .line 61
    iget-short p2, p3, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    invoke-static {p2}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object p2

    .line 62
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    invoke-static {v0, p2, p1}, Lcom/ali/telescope/util/b;->a([B[BI)I

    move-result p2

    add-int/2addr p1, p2

    .line 63
    iget-short p2, p3, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    invoke-static {p2}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object p2

    .line 64
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    invoke-static {p3, p2, p1}, Lcom/ali/telescope/util/b;->a([B[BI)I

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 69
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/c/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 74
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_CPU:S

    return v0
.end method
