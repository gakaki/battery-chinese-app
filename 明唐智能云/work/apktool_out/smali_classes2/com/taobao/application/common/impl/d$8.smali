.class Lcom/taobao/application/common/impl/d$8;
.super Ljava/lang/Object;
.source "ApplicationCallbackGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/application/common/impl/d;->a(Landroid/app/Application$ActivityLifecycleCallbacks;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/app/Application$ActivityLifecycleCallbacks;

.field final synthetic a:Lcom/taobao/application/common/impl/d;


# direct methods
.method constructor <init>(Lcom/taobao/application/common/impl/d;Landroid/app/Application$ActivityLifecycleCallbacks;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/taobao/application/common/impl/d$8;->a:Lcom/taobao/application/common/impl/d;

    iput-object p2, p0, Lcom/taobao/application/common/impl/d$8;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/taobao/application/common/impl/d$8;->a:Lcom/taobao/application/common/impl/d;

    invoke-static {v0}, Lcom/taobao/application/common/impl/d;->a(Lcom/taobao/application/common/impl/d;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/application/common/impl/d$8;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/taobao/application/common/impl/d$8;->a:Lcom/taobao/application/common/impl/d;

    invoke-static {v0}, Lcom/taobao/application/common/impl/d;->a(Lcom/taobao/application/common/impl/d;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/application/common/impl/d$8;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
