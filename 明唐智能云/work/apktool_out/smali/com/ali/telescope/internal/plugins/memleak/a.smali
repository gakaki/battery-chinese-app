.class public Lcom/ali/telescope/internal/plugins/memleak/a;
.super Ljava/lang/Object;
.source "MemoryLeakBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportErrorBean;


# instance fields
.field public h:Ljava/lang/String;

.field public key:Ljava/lang/String;

.field public time:J


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->key:Ljava/lang/String;

    .line 26
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->time:J

    .line 27
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->key:Ljava/lang/String;

    .line 29
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "leak_class:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " leak_trace:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorType()Ljava/lang/String;
    .locals 1

    const-string v0, "HA_MEM_LEAK"

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/memleak/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 39
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MEMORY_LEAK:S

    return v0
.end method
