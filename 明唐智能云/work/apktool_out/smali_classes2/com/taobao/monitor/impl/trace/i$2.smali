.class Lcom/taobao/monitor/impl/trace/i$2;
.super Ljava/lang/Object;
.source "FPSDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/i;->c(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Lcom/taobao/monitor/impl/trace/i;

.field final synthetic y:I


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/i;I)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/i$2;->b:Lcom/taobao/monitor/impl/trace/i;

    iput p2, p0, Lcom/taobao/monitor/impl/trace/i$2;->y:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/i$a;)V
    .locals 1

    .line 18
    iget v0, p0, Lcom/taobao/monitor/impl/trace/i$2;->y:I

    invoke-interface {p1, v0}, Lcom/taobao/monitor/impl/trace/i$a;->c(I)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 15
    check-cast p1, Lcom/taobao/monitor/impl/trace/i$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/i$2;->a(Lcom/taobao/monitor/impl/trace/i$a;)V

    return-void
.end method
