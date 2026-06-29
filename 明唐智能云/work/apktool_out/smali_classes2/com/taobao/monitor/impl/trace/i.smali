.class public Lcom/taobao/monitor/impl/trace/i;
.super Lcom/taobao/monitor/impl/trace/a;
.source "FPSDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/trace/i$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/trace/a<",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/taobao/monitor/impl/trace/a;-><init>()V

    return-void
.end method


# virtual methods
.method public b(I)V
    .locals 1

    .line 6
    new-instance v0, Lcom/taobao/monitor/impl/trace/i$1;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/impl/trace/i$1;-><init>(Lcom/taobao/monitor/impl/trace/i;I)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/i;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public c(I)V
    .locals 1

    .line 15
    new-instance v0, Lcom/taobao/monitor/impl/trace/i$2;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/impl/trace/i$2;-><init>(Lcom/taobao/monitor/impl/trace/i;I)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/i;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method
