.class public Lcom/ali/telescope/internal/plugins/e/h;
.super Ljava/lang/Object;
.source "PageOpenBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public a:Lcom/ali/telescope/internal/plugins/c/c;

.field public b:Lcom/ali/telescope/internal/plugins/d/c;

.field public f:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field private startTime:J


# direct methods
.method public constructor <init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/e/h;->startTime:J

    const-string p1, ""

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    move-object p4, p1

    .line 39
    :goto_0
    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/e/h;->i:Ljava/lang/String;

    if-eqz p5, :cond_1

    goto :goto_1

    :cond_1
    move-object p5, p1

    .line 40
    :goto_1
    iput-object p5, p0, Lcom/ali/telescope/internal/plugins/e/h;->f:Ljava/lang/String;

    .line 42
    invoke-static {}, Lcom/ali/telescope/internal/plugins/d/d;->a()Lcom/ali/telescope/internal/plugins/d/c;

    move-result-object p1

    const/4 p4, -0x1

    if-eqz p1, :cond_2

    .line 44
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    goto :goto_2

    .line 46
    :cond_2
    new-instance p1, Lcom/ali/telescope/internal/plugins/d/c;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/d/c;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    .line 47
    iput-wide p2, p1, Lcom/ali/telescope/internal/plugins/d/c;->a:J

    .line 48
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p1, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    .line 49
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p1, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    .line 50
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p1, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    .line 53
    :goto_2
    invoke-static {}, Lcom/ali/telescope/util/a/a;->b()Lcom/ali/telescope/internal/plugins/c/c;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 55
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    goto :goto_3

    .line 57
    :cond_3
    new-instance p1, Lcom/ali/telescope/internal/plugins/c/c;

    invoke-direct {p1}, Lcom/ali/telescope/internal/plugins/c/c;-><init>()V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    .line 58
    iput-wide p2, p1, Lcom/ali/telescope/internal/plugins/c/c;->a:J

    .line 59
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    .line 60
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    :goto_3
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 11

    .line 76
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/h;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    .line 77
    invoke-static {v0}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v0

    .line 78
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/h;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 80
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/h;->f:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    array-length v2, v2

    .line 81
    invoke-static {v2}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v2

    .line 82
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/e/h;->f:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 84
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v4, v4, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    invoke-static {v4}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v4

    .line 85
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v5, v5, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    invoke-static {v5}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v5

    .line 86
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/e/h;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v6, v6, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    invoke-static {v6}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v6

    .line 87
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v7, v7, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    invoke-static {v7}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v7

    .line 88
    iget-object v8, p0, Lcom/ali/telescope/internal/plugins/e/h;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v8, v8, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    invoke-static {v8}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v8

    const/16 v9, 0x9

    new-array v9, v9, [[B

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v0, 0x1

    aput-object v1, v9, v0

    const/4 v0, 0x2

    aput-object v2, v9, v0

    const/4 v0, 0x3

    aput-object v3, v9, v0

    const/4 v0, 0x4

    aput-object v4, v9, v0

    const/4 v0, 0x5

    aput-object v5, v9, v0

    const/4 v0, 0x6

    aput-object v6, v9, v0

    const/4 v0, 0x7

    aput-object v7, v9, v0

    const/16 v0, 0x8

    aput-object v8, v9, v0

    .line 90
    invoke-static {v9}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 66
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/h;->startTime:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 71
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAGE_OPEN:S

    return v0
.end method
