.class public Lcom/ali/telescope/internal/plugins/h/d;
.super Ljava/lang/Object;
.source "StartUpBeginBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportBean;


# instance fields
.field private startTime:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/h/d;->startTime:J

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/h/d;->startTime:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 32
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_APP_START_UP_BEGIN:S

    return v0
.end method
