.class Lcom/taobao/monitor/impl/trace/o$2;
.super Ljava/lang/Object;
.source "UsableVisibleDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;IIJ)V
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
.field final synthetic B:I

.field final synthetic C:I

.field final synthetic a:J

.field final synthetic b:Lcom/taobao/monitor/impl/trace/o;

.field final synthetic e:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/o;Ljava/lang/Object;IIJ)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/o$2;->b:Lcom/taobao/monitor/impl/trace/o;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/o$2;->e:Ljava/lang/Object;

    iput p3, p0, Lcom/taobao/monitor/impl/trace/o$2;->B:I

    iput p4, p0, Lcom/taobao/monitor/impl/trace/o$2;->C:I

    iput-wide p5, p0, Lcom/taobao/monitor/impl/trace/o$2;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/data/h;)V
    .locals 6

    .line 24
    iget-object v1, p0, Lcom/taobao/monitor/impl/trace/o$2;->e:Ljava/lang/Object;

    iget v2, p0, Lcom/taobao/monitor/impl/trace/o$2;->B:I

    iget v3, p0, Lcom/taobao/monitor/impl/trace/o$2;->C:I

    iget-wide v4, p0, Lcom/taobao/monitor/impl/trace/o$2;->a:J

    move-object v0, p1

    invoke-interface/range {v0 .. v5}, Lcom/taobao/monitor/impl/data/h;->a(Ljava/lang/Object;IIJ)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 21
    check-cast p1, Lcom/taobao/monitor/impl/data/h;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/o$2;->a(Lcom/taobao/monitor/impl/data/h;)V

    return-void
.end method
