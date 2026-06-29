.class Lcom/taobao/monitor/impl/trace/e$1;
.super Ljava/lang/Object;
.source "ApplicationGCDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/e;->r()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/e$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/trace/e;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/e;)V
    .locals 0

    .line 6
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/e$1;->a:Lcom/taobao/monitor/impl/trace/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/e$a;)V
    .locals 0

    .line 9
    invoke-interface {p1}, Lcom/taobao/monitor/impl/trace/e$a;->gc()V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 6
    check-cast p1, Lcom/taobao/monitor/impl/trace/e$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/e$1;->a(Lcom/taobao/monitor/impl/trace/e$a;)V

    return-void
.end method
