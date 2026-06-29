.class public Lcom/ali/telescope/internal/plugins/e/d;
.super Ljava/lang/Object;
.source "PageLoadFinishBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field private a:Lcom/ali/telescope/internal/plugins/c/c;

.field private b:Lcom/ali/telescope/internal/plugins/d/c;

.field private f:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private startTime:J

.field private v:J


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/e/d;->startTime:J

    .line 41
    iput-wide p5, p0, Lcom/ali/telescope/internal/plugins/e/d;->v:J

    const-string p5, ""

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p5

    .line 42
    :goto_0
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->i:Ljava/lang/String;

    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move-object p4, p5

    .line 43
    :goto_1
    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/e/d;->f:Ljava/lang/String;

    .line 45
    invoke-static {}, Lcom/ali/telescope/internal/plugins/d/d;->a()Lcom/ali/telescope/internal/plugins/d/c;

    move-result-object p3

    const/4 p4, -0x1

    if-eqz p3, :cond_2

    .line 47
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    goto :goto_2

    .line 49
    :cond_2
    new-instance p3, Lcom/ali/telescope/internal/plugins/d/c;

    invoke-direct {p3}, Lcom/ali/telescope/internal/plugins/d/c;-><init>()V

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    .line 50
    iput-wide p1, p3, Lcom/ali/telescope/internal/plugins/d/c;->a:J

    .line 51
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p3, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    .line 52
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p3, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    .line 53
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput p4, p3, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    .line 56
    :goto_2
    invoke-static {}, Lcom/ali/telescope/util/a/a;->b()Lcom/ali/telescope/internal/plugins/c/c;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 58
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    goto :goto_3

    .line 60
    :cond_3
    new-instance p3, Lcom/ali/telescope/internal/plugins/c/c;

    invoke-direct {p3}, Lcom/ali/telescope/internal/plugins/c/c;-><init>()V

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    .line 61
    iput-wide p1, p3, Lcom/ali/telescope/internal/plugins/c/c;->a:J

    .line 62
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    .line 63
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short p4, p1, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    :goto_3
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 12

    .line 81
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/d;->v:J

    invoke-static {v0, v1}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/d;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v1, v1

    .line 83
    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v1

    .line 84
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/d;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 86
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/e/d;->f:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    .line 87
    invoke-static {v3}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v3

    .line 88
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/d;->f:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 90
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v5, v5, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    invoke-static {v5}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v5

    .line 91
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v6, v6, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    invoke-static {v6}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v6

    .line 92
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/e/d;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v7, v7, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    invoke-static {v7}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v7

    .line 93
    iget-object v8, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v8, v8, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    invoke-static {v8}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v8

    .line 94
    iget-object v9, p0, Lcom/ali/telescope/internal/plugins/e/d;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v9, v9, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    invoke-static {v9}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v9

    const/16 v10, 0xa

    new-array v10, v10, [[B

    const/4 v11, 0x0

    aput-object v0, v10, v11

    const/4 v0, 0x1

    aput-object v1, v10, v0

    const/4 v0, 0x2

    aput-object v2, v10, v0

    const/4 v0, 0x3

    aput-object v3, v10, v0

    const/4 v0, 0x4

    aput-object v4, v10, v0

    const/4 v0, 0x5

    aput-object v5, v10, v0

    const/4 v0, 0x6

    aput-object v6, v10, v0

    const/4 v0, 0x7

    aput-object v7, v10, v0

    const/16 v0, 0x8

    aput-object v8, v10, v0

    const/16 v0, 0x9

    aput-object v9, v10, v0

    .line 96
    invoke-static {v10}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/d;->startTime:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 75
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAGE_LOAD_FINISH:S

    return v0
.end method
