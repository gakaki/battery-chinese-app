.class Lcom/taobao/monitor/impl/trace/j$1;
.super Ljava/lang/Object;
.source "FragmentFunctionDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/k;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Landroid/app/Activity;

.field final synthetic c:Landroidx/fragment/app/Fragment;

.field final synthetic c:Lcom/taobao/monitor/impl/trace/j;

.field final synthetic k:J

.field final synthetic l:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/j;Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V
    .locals 0

    .line 13
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/j$1;->c:Lcom/taobao/monitor/impl/trace/j;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/j$1;->b:Landroid/app/Activity;

    iput-object p3, p0, Lcom/taobao/monitor/impl/trace/j$1;->c:Landroidx/fragment/app/Fragment;

    iput-object p4, p0, Lcom/taobao/monitor/impl/trace/j$1;->l:Ljava/lang/String;

    iput-wide p5, p0, Lcom/taobao/monitor/impl/trace/j$1;->k:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/k;)V
    .locals 6

    .line 16
    iget-object v1, p0, Lcom/taobao/monitor/impl/trace/j$1;->b:Landroid/app/Activity;

    iget-object v2, p0, Lcom/taobao/monitor/impl/trace/j$1;->c:Landroidx/fragment/app/Fragment;

    iget-object v3, p0, Lcom/taobao/monitor/impl/trace/j$1;->l:Ljava/lang/String;

    iget-wide v4, p0, Lcom/taobao/monitor/impl/trace/j$1;->k:J

    move-object v0, p1

    invoke-interface/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/k;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 13
    check-cast p1, Lcom/taobao/monitor/impl/trace/k;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/j$1;->a(Lcom/taobao/monitor/impl/trace/k;)V

    return-void
.end method
