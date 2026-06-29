.class Lcom/taobao/monitor/impl/data/a/d;
.super Ljava/lang/Object;
.source "WindowCallbackProxy.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/a/d$a;
    }
.end annotation


# instance fields
.field private final a:Landroid/view/Window$Callback;

.field final a:Lcom/taobao/monitor/impl/data/a/d$a;


# direct methods
.method constructor <init>(Landroid/view/Window$Callback;Lcom/taobao/monitor/impl/data/a/d$a;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a/d;->a:Landroid/view/Window$Callback;

    .line 18
    iput-object p2, p0, Lcom/taobao/monitor/impl/data/a/d;->a:Lcom/taobao/monitor/impl/data/a/d$a;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 26
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "dispatchTouchEvent"

    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 28
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a/d;->a:Lcom/taobao/monitor/impl/data/a/d$a;

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    .line 29
    array-length v0, p3

    if-lt v0, v2, :cond_1

    .line 30
    aget-object v0, p3, v1

    .line 31
    instance-of v1, v0, Landroid/view/MotionEvent;

    if-eqz v1, :cond_1

    .line 32
    check-cast v0, Landroid/view/MotionEvent;

    invoke-interface {p1, v0}, Lcom/taobao/monitor/impl/data/a/d$a;->a(Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_0
    const-string v0, "dispatchKeyEvent"

    .line 36
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 37
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a/d;->a:Lcom/taobao/monitor/impl/data/a/d$a;

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    .line 38
    array-length v0, p3

    if-lt v0, v2, :cond_1

    .line 39
    aget-object v0, p3, v1

    .line 40
    instance-of v1, v0, Landroid/view/KeyEvent;

    if-eqz v1, :cond_1

    .line 41
    check-cast v0, Landroid/view/KeyEvent;

    invoke-interface {p1, v0}, Lcom/taobao/monitor/impl/data/a/d$a;->a(Landroid/view/KeyEvent;)V

    .line 47
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a/d;->a:Landroid/view/Window$Callback;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
