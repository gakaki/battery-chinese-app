.class Lcom/taobao/application/common/impl/d$1;
.super Ljava/lang/Object;
.source "ApplicationCallbackGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/application/common/impl/d;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/os/Bundle;

.field final synthetic a:Lcom/taobao/application/common/impl/d;

.field final synthetic b:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/taobao/application/common/impl/d;Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/taobao/application/common/impl/d$1;->a:Lcom/taobao/application/common/impl/d;

    iput-object p2, p0, Lcom/taobao/application/common/impl/d$1;->b:Landroid/app/Activity;

    iput-object p3, p0, Lcom/taobao/application/common/impl/d$1;->a:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 29
    iget-object v0, p0, Lcom/taobao/application/common/impl/d$1;->a:Lcom/taobao/application/common/impl/d;

    invoke-static {v0}, Lcom/taobao/application/common/impl/d;->a(Lcom/taobao/application/common/impl/d;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Application$ActivityLifecycleCallbacks;

    .line 30
    iget-object v2, p0, Lcom/taobao/application/common/impl/d$1;->b:Landroid/app/Activity;

    iget-object v3, p0, Lcom/taobao/application/common/impl/d$1;->a:Landroid/os/Bundle;

    invoke-interface {v1, v2, v3}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    return-void
.end method
