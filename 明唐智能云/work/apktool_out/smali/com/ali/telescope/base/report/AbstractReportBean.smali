.class public Lcom/ali/telescope/base/report/AbstractReportBean;
.super Ljava/lang/Object;
.source "AbstractReportBean.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public body:[B

.field public time:J

.field public type:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/ali/telescope/base/report/AbstractReportBean;->body:[B

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lcom/ali/telescope/base/report/AbstractReportBean;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 20
    iget-short v0, p0, Lcom/ali/telescope/base/report/AbstractReportBean;->type:S

    return v0
.end method
