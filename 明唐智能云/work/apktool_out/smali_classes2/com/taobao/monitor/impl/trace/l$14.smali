.class Lcom/taobao/monitor/impl/trace/l$14;
.super Ljava/lang/Object;
.source "FragmentLifecycleDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/l;->x(Landroidx/fragment/app/Fragment;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/l$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/taobao/monitor/impl/trace/l;

.field final synthetic c:Landroidx/fragment/app/Fragment;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/l;Landroidx/fragment/app/Fragment;J)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/l$14;->b:Lcom/taobao/monitor/impl/trace/l;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/l$14;->c:Landroidx/fragment/app/Fragment;

    iput-wide p3, p0, Lcom/taobao/monitor/impl/trace/l$14;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/l$a;)V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/taobao/monitor/impl/trace/l$14;->c:Landroidx/fragment/app/Fragment;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/trace/l$14;->a:J

    invoke-interface {p1, v0, v1, v2}, Lcom/taobao/monitor/impl/trace/l$a;->i(Landroidx/fragment/app/Fragment;J)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 80
    check-cast p1, Lcom/taobao/monitor/impl/trace/l$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/l$14;->a(Lcom/taobao/monitor/impl/trace/l$a;)V

    return-void
.end method
