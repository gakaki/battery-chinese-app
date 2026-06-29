.class Lcom/taobao/application/common/impl/d$9;
.super Ljava/lang/Object;
.source "ApplicationCallbackGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/application/common/impl/d;->b(Landroid/app/Application$ActivityLifecycleCallbacks;)V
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

    .line 130
    iput-object p1, p0, Lcom/taobao/application/common/impl/d$9;->a:Lcom/taobao/application/common/impl/d;

    iput-object p2, p0, Lcom/taobao/application/common/impl/d$9;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/taobao/application/common/impl/d$9;->a:Lcom/taobao/application/common/impl/d;

    invoke-static {v0}, Lcom/taobao/application/common/impl/d;->a(Lcom/taobao/application/common/impl/d;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/application/common/impl/d$9;->a:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
