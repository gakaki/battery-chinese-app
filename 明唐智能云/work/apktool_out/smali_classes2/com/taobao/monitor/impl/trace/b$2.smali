.class Lcom/taobao/monitor/impl/trace/b$2;
.super Ljava/lang/Object;
.source "ActivityEventDispatcher.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/b;->a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/trace/a$a<",
        "Lcom/taobao/monitor/impl/trace/b$a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic a:Landroid/view/MotionEvent;

.field final synthetic b:Landroid/app/Activity;

.field final synthetic b:Lcom/taobao/monitor/impl/trace/b;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/b;Landroid/app/Activity;Landroid/view/MotionEvent;J)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/b$2;->b:Lcom/taobao/monitor/impl/trace/b;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/b$2;->b:Landroid/app/Activity;

    iput-object p3, p0, Lcom/taobao/monitor/impl/trace/b$2;->a:Landroid/view/MotionEvent;

    iput-wide p4, p0, Lcom/taobao/monitor/impl/trace/b$2;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/trace/b$a;)V
    .locals 4

    .line 22
    iget-object v0, p0, Lcom/taobao/monitor/impl/trace/b$2;->b:Landroid/app/Activity;

    iget-object v1, p0, Lcom/taobao/monitor/impl/trace/b$2;->a:Landroid/view/MotionEvent;

    iget-wide v2, p0, Lcom/taobao/monitor/impl/trace/b$2;->a:J

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/taobao/monitor/impl/trace/b$a;->a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V

    return-void
.end method

.method public synthetic c(Ljava/lang/Object;)V
    .locals 0

    .line 19
    check-cast p1, Lcom/taobao/monitor/impl/trace/b$a;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/trace/b$2;->a(Lcom/taobao/monitor/impl/trace/b$a;)V

    return-void
.end method
