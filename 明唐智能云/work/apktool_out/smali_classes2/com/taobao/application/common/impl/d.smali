.class Lcom/taobao/application/common/impl/d;
.super Ljava/lang/Object;
.source "ApplicationCallbackGroup.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Lcom/taobao/application/common/impl/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/app/Application$ActivityLifecycleCallbacks;",
        "Lcom/taobao/application/common/impl/e<",
        "Landroid/app/Application$ActivityLifecycleCallbacks;",
        ">;"
    }
.end annotation


# instance fields
.field private final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/app/Application$ActivityLifecycleCallbacks;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/taobao/application/common/impl/d;->b:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic a(Lcom/taobao/application/common/impl/d;)Ljava/util/ArrayList;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/taobao/application/common/impl/d;->b:Ljava/util/ArrayList;

    return-object p0
.end method

.method private a(Ljava/lang/Runnable;)V
    .locals 1

    .line 140
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/application/common/impl/b;->b(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 114
    new-instance v0, Lcom/taobao/application/common/impl/d$8;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$8;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void

    .line 111
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 17
    check-cast p1, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p0, p1}, Lcom/taobao/application/common/impl/d;->b(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public b(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 130
    new-instance v0, Lcom/taobao/application/common/impl/d$9;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$9;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void

    .line 127
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public synthetic b(Ljava/lang/Object;)V
    .locals 0

    .line 17
    check-cast p1, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p0, p1}, Lcom/taobao/application/common/impl/d;->a(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 26
    new-instance v0, Lcom/taobao/application/common/impl/d$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/application/common/impl/d$1;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 98
    new-instance v0, Lcom/taobao/application/common/impl/d$7;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$7;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 62
    new-instance v0, Lcom/taobao/application/common/impl/d$4;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$4;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 50
    new-instance v0, Lcom/taobao/application/common/impl/d$3;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$3;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 86
    new-instance v0, Lcom/taobao/application/common/impl/d$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/application/common/impl/d$6;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 38
    new-instance v0, Lcom/taobao/application/common/impl/d$2;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$2;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    .line 74
    new-instance v0, Lcom/taobao/application/common/impl/d$5;

    invoke-direct {v0, p0, p1}, Lcom/taobao/application/common/impl/d$5;-><init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;)V

    invoke-direct {p0, v0}, Lcom/taobao/application/common/impl/d;->a(Ljava/lang/Runnable;)V

    return-void
.end method
