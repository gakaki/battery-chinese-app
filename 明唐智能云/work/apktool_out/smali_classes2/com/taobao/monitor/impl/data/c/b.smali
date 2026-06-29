.class public Lcom/taobao/monitor/impl/data/c/b;
.super Ljava/lang/Object;
.source "GCDetector.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 10
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 11
    invoke-static {}, Lcom/taobao/monitor/impl/data/c/c;->k()V

    return-void
.end method
