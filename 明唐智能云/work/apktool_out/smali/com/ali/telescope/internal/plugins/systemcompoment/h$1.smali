.class Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;
.super Ljava/lang/Object;
.source "SystemComponentPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/systemcompoment/h;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

.field final synthetic b:Landroid/app/Application;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/app/Application;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->b:Landroid/app/Application;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 112
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-gt v0, v1, :cond_0

    .line 113
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/c;-><init>()V

    .line 114
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->b:Landroid/app/Application;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-interface {v0, v1, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/d;->a(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/systemcompoment/f;)Z

    goto :goto_0

    .line 116
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/b;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/systemcompoment/b;-><init>()V

    .line 117
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->b:Landroid/app/Application;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;->a:Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-interface {v0, v1, v2}, Lcom/ali/telescope/internal/plugins/systemcompoment/d;->a(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/systemcompoment/f;)Z

    :goto_0
    return-void
.end method
