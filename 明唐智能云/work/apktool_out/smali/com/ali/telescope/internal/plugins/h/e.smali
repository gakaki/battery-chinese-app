.class public Lcom/ali/telescope/internal/plugins/h/e;
.super Ljava/lang/Object;
.source "StartUpEndBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# static fields
.field static N:J

.field public static O:J

.field public static P:J

.field public static Q:J

.field public static R:J

.field public static U:Z

.field public static a:B


# instance fields
.field private S:J

.field public a:Lcom/ali/telescope/internal/plugins/c/c;

.field public b:Lcom/ali/telescope/internal/plugins/d/c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/h/e;->S:J

    .line 38
    invoke-static {}, Lcom/ali/telescope/internal/plugins/d/d;->a()Lcom/ali/telescope/internal/plugins/d/c;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 40
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    goto :goto_0

    .line 42
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/d/c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/d/c;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    .line 43
    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/d/c;->a:J

    .line 44
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    .line 45
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    .line 46
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iput v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    .line 49
    :goto_0
    invoke-static {}, Lcom/ali/telescope/util/a/a;->b()Lcom/ali/telescope/internal/plugins/c/c;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 51
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    goto :goto_1

    .line 53
    :cond_1
    new-instance v0, Lcom/ali/telescope/internal/plugins/c/c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/c/c;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    .line 54
    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/c/c;->a:J

    .line 55
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short v1, p1, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    .line 56
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iput-short v1, p1, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    :goto_1
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 12

    .line 72
    sget-wide v0, Lcom/ali/telescope/internal/plugins/h/e;->Q:J

    sget-wide v2, Lcom/ali/telescope/internal/plugins/h/e;->R:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v0

    .line 73
    sget-wide v1, Lcom/ali/telescope/internal/plugins/h/e;->O:J

    invoke-static {v1, v2}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v1

    .line 74
    sget-wide v2, Lcom/ali/telescope/internal/plugins/h/e;->Q:J

    invoke-static {v2, v3}, Lcom/ali/telescope/util/b;->a(J)[B

    move-result-object v2

    .line 75
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v3, v3, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    invoke-static {v3}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v3

    .line 76
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v4, v4, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    invoke-static {v4}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v4

    .line 77
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/h/e;->b:Lcom/ali/telescope/internal/plugins/d/c;

    iget v5, v5, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    invoke-static {v5}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v5

    .line 78
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v6, v6, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    invoke-static {v6}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v6

    .line 79
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/h/e;->a:Lcom/ali/telescope/internal/plugins/c/c;

    iget-short v7, v7, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    invoke-static {v7}, Lcom/ali/telescope/util/b;->a(S)[B

    move-result-object v7

    const/16 v8, 0x9

    new-array v8, v8, [[B

    const/4 v9, 0x0

    aput-object v0, v8, v9

    const/4 v0, 0x1

    new-array v10, v0, [B

    .line 81
    sget-byte v11, Lcom/ali/telescope/internal/plugins/h/e;->a:B

    aput-byte v11, v10, v9

    aput-object v10, v8, v0

    const/4 v0, 0x2

    aput-object v1, v8, v0

    const/4 v0, 0x3

    aput-object v2, v8, v0

    const/4 v0, 0x4

    aput-object v3, v8, v0

    const/4 v0, 0x5

    aput-object v4, v8, v0

    const/4 v0, 0x6

    aput-object v5, v8, v0

    const/4 v0, 0x7

    aput-object v6, v8, v0

    const/16 v0, 0x8

    aput-object v7, v8, v0

    invoke-static {v8}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/h/e;->S:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 67
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_START_UP_END:S

    return v0
.end method
