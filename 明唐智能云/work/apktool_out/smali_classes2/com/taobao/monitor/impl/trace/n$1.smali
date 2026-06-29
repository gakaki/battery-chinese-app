.class Lcom/taobao/monitor/impl/trace/n$1;
.super Ljava/lang/Object;
.source "NetworkStageDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/n;->g(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/n$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Lcom/taobao/monitor/impl/trace/n;

.field final synthetic z:I


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/n;I)V
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/n$1;->b:Lcom/taobao/monitor/impl/trace/n;

    iput p2, p0, Lcom/taobao/monitor/impl/trace/n$1;->z:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/n$a;)V
    .locals 1

    .line 11
    iget v0, p0, Lcom/taobao/monitor/impl/trace/n$1;->z:I

    invoke-interface {p1, v0}, Lcom/taobao/monitor/impl/trace/n$a;->e(I)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 8
    check-cast p1, Lcom/taobao/monitor/impl/trace/n$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/n$1;->a(Lcom/taobao/monitor/impl/trace/n$a;)V

    return-void
.end method
