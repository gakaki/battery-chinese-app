.class public Lcom/ali/telescope/internal/plugins/b/a;
.super Ljava/lang/Object;
.source "ActivityEventBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# static fields
.field private static b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public time:J

.field public type:S


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x1

    .line 36
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_CREATE:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_START:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_RESUME:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_PAUSE:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_STOP:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-short v2, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ACTIVITY_DESOTRY:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/b/a;->time:J

    const-string p1, ""

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p1

    .line 56
    :goto_0
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/b/a;->e:Ljava/lang/String;

    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move-object p4, p1

    .line 57
    :goto_1
    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/b/a;->f:Ljava/lang/String;

    .line 58
    sget-object p1, Lcom/ali/telescope/internal/plugins/b/a;->b:Ljava/util/HashMap;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Short;

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/b/a;->type:S

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 6

    .line 74
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/b/a;->e:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    .line 75
    invoke-static {v0}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/b/a;->e:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 79
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/b/a;->f:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    array-length v2, v2

    .line 80
    invoke-static {v2}, Lcom/ali/telescope/util/b;->a(I)[B

    move-result-object v2

    .line 81
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/b/a;->f:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [[B

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    .line 83
    invoke-static {v4}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/b/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 68
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/b/a;->type:S

    return v0
.end method
