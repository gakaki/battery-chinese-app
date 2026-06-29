.class public Lcom/ali/telescope/internal/plugins/h/c;
.super Ljava/lang/Object;
.source "StartPrefTaskBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportStringBean;


# instance fields
.field private T:Z

.field private o:Ljava/lang/String;

.field private time:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JZ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/h/c;->o:Ljava/lang/String;

    .line 17
    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/h/c;->time:J

    .line 18
    iput-boolean p4, p0, Lcom/ali/telescope/internal/plugins/h/c;->T:Z

    return-void
.end method


# virtual methods
.method public getBody()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/c;->o:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/h/c;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 27
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/h/c;->T:Z

    if-eqz v0, :cond_0

    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_LAUNCH_TASK_START:S

    goto :goto_0

    :cond_0
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_LAUNCH_TASK_END:S

    :goto_0
    return v0
.end method
