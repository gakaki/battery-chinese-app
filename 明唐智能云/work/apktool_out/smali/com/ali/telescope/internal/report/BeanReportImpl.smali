.class public Lcom/ali/telescope/internal/report/BeanReportImpl;
.super Ljava/lang/Object;
.source "BeanReportImpl.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IBeanReport;


# static fields
.field public static final TAG:Ljava/lang/String; = "BeanReport"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public send(Lcom/ali/telescope/base/report/IReportBean;)V
    .locals 1

    .line 19
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method
