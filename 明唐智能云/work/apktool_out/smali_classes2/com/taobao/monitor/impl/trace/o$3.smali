.class Lcom/taobao/monitor/impl/trace/o$3;
.super Ljava/lang/Object;
.source "UsableVisibleDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/data/h;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/taobao/monitor/impl/trace/o;

.field final synthetic e:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;J)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/o$3;->b:Lcom/taobao/monitor/impl/trace/o;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/o$3;->e:Ljava/lang/Object;

    iput-wide p3, p0, Lcom/taobao/monitor/impl/trace/o$3;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/data/h;)V
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/taobao/monitor/impl/trace/o$3;->e:Ljava/lang/Object;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/trace/o$3;->a:J

    invoke-interface {p1, v0, v1, v2}, Lcom/taobao/monitor/impl/data/h;->a(Ljava/lang/Object;J)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 31
    check-cast p1, Lcom/taobao/monitor/impl/data/h;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/o$3;->a(Lcom/taobao/monitor/impl/data/h;)V

    return-void
.end method
