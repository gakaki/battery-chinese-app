.class public Lcom/taobao/monitor/impl/trace/m;
.super Lcom/taobao/monitor/impl/trace/a;
.source "ImageStageDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/trace/m$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/trace/a<",
        "Lcom/taobao/monitor/impl/trace/m$a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/taobao/monitor/impl/trace/a;-><init>()V

    return-void
.end method


# virtual methods
.method public f(I)V
    .locals 1

    .line 8
    new-instance v0, Lcom/taobao/monitor/impl/trace/m$1;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/impl/trace/m$1;-><init>(Lcom/taobao/monitor/impl/trace/m;I)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/m;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method
