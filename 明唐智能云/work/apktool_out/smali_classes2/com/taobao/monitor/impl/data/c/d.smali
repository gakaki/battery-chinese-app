.class public Lcom/taobao/monitor/impl/data/c/d;
.super Ljava/lang/Object;
.source "GCSwitcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/d$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;


# instance fields
.field private volatile m:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/c/d;->m:Z

    return-void
.end method

.method private l()V
    .locals 1

    .line 48
    new-instance v0, Lcom/taobao/monitor/impl/data/c/b;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/c/b;-><init>()V

    return-void
.end method


# virtual methods
.method public c(IJ)V
    .locals 0

    if-nez p1, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/c/d;->open()V

    goto :goto_0

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/c/d;->close()V

    :goto_0
    return-void
.end method

.method public close()V
    .locals 1

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/c/d;->m:Z

    return-void
.end method

.method public gc()V
    .locals 1

    .line 17
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/c/d;->m:Z

    if-eqz v0, :cond_0

    .line 18
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/c/d;->l()V

    :cond_0
    return-void
.end method

.method public open()V
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/c/d;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/c/d;->m:Z

    .line 26
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/c/d;->l()V

    :cond_0
    return-void
.end method
