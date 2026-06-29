.class Lcom/taobao/monitor/impl/trace/c$4;
.super Ljava/lang/Object;
.source "ActivityLifeCycleDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/c;->c(Landroid/app/Activity;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/c$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Landroid/app/Activity;

.field final synthetic b:Lcom/taobao/monitor/impl/trace/c;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/c;Landroid/app/Activity;J)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/c$4;->b:Lcom/taobao/monitor/impl/trace/c;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/c$4;->b:Landroid/app/Activity;

    iput-wide p3, p0, Lcom/taobao/monitor/impl/trace/c$4;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/c$a;)V
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/taobao/monitor/impl/trace/c$4;->b:Landroid/app/Activity;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/trace/c$4;->a:J

    invoke-interface {p1, v0, v1, v2}, Lcom/taobao/monitor/impl/trace/c$a;->c(Landroid/app/Activity;J)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p1, Lcom/taobao/monitor/impl/trace/c$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/c$4;->a(Lcom/taobao/monitor/impl/trace/c$a;)V

    return-void
.end method
