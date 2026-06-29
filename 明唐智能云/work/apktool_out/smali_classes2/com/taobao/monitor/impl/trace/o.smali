.class public Lcom/taobao/monitor/impl/trace/o;
.super Lcom/taobao/monitor/impl/trace/a;
.source "UsableVisibleDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/h;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/taobao/monitor/impl/trace/a<",
        "Lcom/taobao/monitor/impl/data/h;",
        ">;",
        "Lcom/taobao/monitor/impl/data/h;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Lcom/taobao/monitor/impl/trace/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;FJ)V
    .locals 7

    .line 41
    new-instance v6, Lcom/taobao/monitor/impl/trace/o$4;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/o$4;-><init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;FJ)V

    invoke-virtual {p0, v6}, Lcom/taobao/monitor/impl/trace/o;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public a(Ljava/lang/Object;IIJ)V
    .locals 8

    .line 21
    new-instance v7, Lcom/taobao/monitor/impl/trace/o$2;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/taobao/monitor/impl/trace/o$2;-><init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;IIJ)V

    invoke-virtual {p0, v7}, Lcom/taobao/monitor/impl/trace/o;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public a(Ljava/lang/Object;IJ)V
    .locals 7

    .line 11
    new-instance v6, Lcom/taobao/monitor/impl/trace/o$1;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/o$1;-><init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;IJ)V

    invoke-virtual {p0, v6}, Lcom/taobao/monitor/impl/trace/o;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method

.method public a(Ljava/lang/Object;J)V
    .locals 1

    .line 31
    new-instance v0, Lcom/taobao/monitor/impl/trace/o$3;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/trace/o$3;-><init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;J)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/o;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method
