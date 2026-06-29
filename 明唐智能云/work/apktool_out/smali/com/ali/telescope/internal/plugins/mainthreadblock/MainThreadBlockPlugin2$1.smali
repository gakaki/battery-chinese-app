.class Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;
.super Ljava/lang/Object;
.source "MainThreadBlockPlugin2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/app/Application;

.field final synthetic this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;Landroid/app/Application;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->b:Landroid/app/Application;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 74
    :try_start_0
    const-class v0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;

    const-string v1, "startSample"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 76
    const-class v0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;

    const-string v1, "doSample"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 78
    const-class v0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;

    const-string v1, "finishSample"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v4, v6

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v4, v3

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 80
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->b:Landroid/app/Application;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)I

    move-result v5

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)I

    move-result v6

    const/4 v7, 0x5

    new-instance v8, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->this$0:Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;->b:Landroid/app/Application;

    invoke-direct {v8, v0, v1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;-><init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;Landroid/content/Context;)V

    invoke-static/range {v4 .. v11}, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->a(Landroid/content/Context;IIILjava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 82
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
