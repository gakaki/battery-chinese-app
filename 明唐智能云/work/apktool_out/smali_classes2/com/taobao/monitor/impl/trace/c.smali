.class public Lcom/taobao/monitor/impl/trace/c;
.super Lcom/taobao/monitor/impl/trace/a;
.source "ActivityLifeCycleDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/trace/c$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/trace/a<",
        "Lcom/taobao/monitor/impl/trace/c$a;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/taobao/monitor/impl/trace/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;J)V
    .locals 1

    .line 21
    new-instance v0, Lcom/taobao/monitor/impl/trace/c$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/c$2;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/os/Bundle;J)V
    .locals 7

    .line 12
    new-instance v6, Lcom/taobao/monitor/impl/trace/c$1;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/c$1;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;Landroid/os/Bundle;J)V

    invoke-virtual {p0, v6}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public b(Landroid/app/Activity;J)V
    .locals 1

    .line 30
    new-instance v0, Lcom/taobao/monitor/impl/trace/c$3;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/c$3;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public c(Landroid/app/Activity;J)V
    .locals 1

    .line 39
    new-instance v0, Lcom/taobao/monitor/impl/trace/c$4;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/c$4;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public d(Landroid/app/Activity;J)V
    .locals 1

    .line 48
    new-instance v0, Lcom/taobao/monitor/impl/trace/c$5;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/c$5;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public e(Landroid/app/Activity;J)V
    .locals 1

    .line 57
    new-instance v0, Lcom/taobao/monitor/impl/trace/c$6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/c$6;-><init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/c;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method
