.class public Lcom/ali/telescope/internal/plugins/b/b;
.super Ljava/lang/Object;
.source "AppEventBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportBean;


# instance fields
.field public time:J

.field public type:S


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 18
    sget-short p1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_BACKGROUND:S

    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/b/b;->type:S

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 20
    sget-short p1, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_FOREGROUND:S

    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/b/b;->type:S

    .line 22
    :cond_1
    :goto_0
    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/b/b;->time:J

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/b/b;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 32
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/b/b;->type:S

    return v0
.end method
