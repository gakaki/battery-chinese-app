.class public Lcom/ali/telescope/internal/plugins/f/b;
.super Ljava/lang/Object;
.source "ResourceLeakReportBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportErrorBean;


# instance fields
.field public a:Ljava/lang/Throwable;

.field public time:J


# direct methods
.method public constructor <init>(JLjava/lang/Throwable;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/f/b;->time:J

    .line 21
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/f/b;->a:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getErrorType()Ljava/lang/String;
    .locals 1

    const-string v0, "HA_RESOURCE_LEAK"

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/f/b;->a:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/f/b;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 31
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_RESOURCE_LEAK:S

    return v0
.end method
