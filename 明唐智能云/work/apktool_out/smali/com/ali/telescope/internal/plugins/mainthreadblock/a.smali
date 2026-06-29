.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/a;
.super Ljava/lang/Object;
.source "MainThreadBlockReportBean2.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportErrorBean;


# instance fields
.field private h:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private throwable:Ljava/lang/Throwable;

.field private time:J


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->throwable:Ljava/lang/Throwable;

    .line 19
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->time:J

    .line 20
    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->h:Ljava/lang/String;

    .line 21
    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Throwable;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method public getBody()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorType()Ljava/lang/String;
    .locals 1

    const-string v0, "HA_MAIN_THREAD_BLOCK"

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 27
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MAINTHREAD_BLOCK:S

    return v0
.end method
