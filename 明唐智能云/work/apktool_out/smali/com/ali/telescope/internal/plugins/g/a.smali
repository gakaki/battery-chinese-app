.class public Lcom/ali/telescope/internal/plugins/g/a;
.super Ljava/lang/Object;
.source "SmoothBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public ab:I

.field public ac:I

.field public ad:I

.field public ae:I

.field public af:I

.field public ag:I

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 12

    .line 67
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/a;->e:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    .line 68
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/g/a;->e:Ljava/lang/String;

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/a;->f:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 71
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/g/a;->f:Ljava/lang/String;

    .line 73
    :cond_1
    iget v0, p0, Lcom/ali/telescope/internal/plugins/g/a;->ab:I

    int-to-short v0, v0

    invoke-static {v0}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v0

    .line 74
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/a;->e:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v1}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v1

    .line 75
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/g/a;->e:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 76
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/a;->f:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v3}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v3

    .line 77
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/g/a;->f:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 79
    iget v5, p0, Lcom/ali/telescope/internal/plugins/g/a;->ac:I

    int-to-short v5, v5

    invoke-static {v5}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v5

    .line 80
    iget v6, p0, Lcom/ali/telescope/internal/plugins/g/a;->ad:I

    int-to-short v6, v6

    invoke-static {v6}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v6

    .line 81
    iget v7, p0, Lcom/ali/telescope/internal/plugins/g/a;->ae:I

    int-to-short v7, v7

    invoke-static {v7}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v7

    .line 82
    iget v8, p0, Lcom/ali/telescope/internal/plugins/g/a;->af:I

    int-to-short v8, v8

    invoke-static {v8}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v8

    .line 83
    iget v9, p0, Lcom/ali/telescope/internal/plugins/g/a;->ag:I

    int-to-short v9, v9

    invoke-static {v9}, Lcom/ali/telescope/util/b;->a(I)[B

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

    .line 85
    invoke-static {v10}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/g/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 62
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_FPS:S

    return v0
.end method
