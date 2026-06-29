.class public Lcom/ali/telescope/internal/plugins/threadio/a;
.super Ljava/lang/Object;
.source "IOReportBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportErrorBean;


# instance fields
.field private a:Ljava/lang/Throwable;

.field private h:Ljava/lang/String;

.field private time:J


# direct methods
.method public constructor <init>(JIILjava/lang/Throwable;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->time:J

    .line 31
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "io_time"

    .line 32
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, ""

    const/4 p3, 0x1

    if-ne p4, p3, :cond_0

    const-string p2, "io_read"

    goto :goto_0

    :cond_0
    const/4 p3, 0x2

    if-ne p4, p3, :cond_1

    const-string p2, "io_write"

    goto :goto_0

    :cond_1
    const/4 p3, 0x3

    if-ne p4, p3, :cond_2

    const-string p2, "io_sql"

    :cond_2
    :goto_0
    const-string p3, "io_type"

    .line 41
    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 42
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->h:Ljava/lang/String;

    .line 43
    iput-object p5, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->a:Ljava/lang/Throwable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorType()Ljava/lang/String;
    .locals 1

    const-string v0, "HA_MAIN_THREAD_IO"

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->a:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/threadio/a;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 61
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_MAINTHREAD_IO:S

    return v0
.end method
