.class Lio/dcloud/sdk/base/dcloud/j$a;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/sdk/base/dcloud/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/sdk/base/dcloud/j;-><init>(Landroid/content/Context;Lio/dcloud/sdk/base/dcloud/ADHandler$e;Landroid/view/ViewGroup;Lio/dcloud/sdk/base/dcloud/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lio/dcloud/sdk/base/dcloud/j;


# direct methods
.method constructor <init>(Lio/dcloud/sdk/base/dcloud/j;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/sdk/base/dcloud/j$a;->b:Lio/dcloud/sdk/base/dcloud/j;

    iput-object p2, p0, Lio/dcloud/sdk/base/dcloud/j$a;->a:Landroid/content/Context;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiver(Lorg/json/JSONObject;)V
    .locals 2

    const-string p1, "adh"

    const-string v0, "listenADReceive----------------onReceiver-"

    .line 1
    invoke-static {p1, v0}, Lio/dcloud/sdk/base/dcloud/ADHandler;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/sdk/base/dcloud/j$a;->b:Lio/dcloud/sdk/base/dcloud/j;

    .line 2
    iget-boolean v0, p1, Lio/dcloud/sdk/base/dcloud/j;->f:Z

    if-eqz v0, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object v0, p1, Lio/dcloud/sdk/base/dcloud/j;->h:Landroid/content/Context;

    iget-object p1, p1, Lio/dcloud/sdk/base/dcloud/j;->b:Lio/dcloud/sdk/base/dcloud/ADHandler$e;

    iget-object v1, p1, Lio/dcloud/sdk/base/dcloud/ADHandler$e;->h:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lio/dcloud/sdk/base/dcloud/ADHandler;->a(Landroid/content/Context;Ljava/lang/String;Lio/dcloud/sdk/base/dcloud/ADHandler$e;)Lio/dcloud/sdk/base/dcloud/ADHandler$e;

    iget-object p1, p0, Lio/dcloud/sdk/base/dcloud/j$a;->b:Lio/dcloud/sdk/base/dcloud/j;

    .line 6
    iget-object p1, p1, Lio/dcloud/sdk/base/dcloud/j;->b:Lio/dcloud/sdk/base/dcloud/ADHandler$e;

    invoke-virtual {p1}, Lio/dcloud/sdk/base/dcloud/ADHandler$e;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/dcloud/sdk/base/dcloud/j$a;->b:Lio/dcloud/sdk/base/dcloud/j;

    .line 7
    invoke-static {p1}, Lio/dcloud/sdk/base/dcloud/j;->a(Lio/dcloud/sdk/base/dcloud/j;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/sdk/base/dcloud/j$a;->b:Lio/dcloud/sdk/base/dcloud/j;

    iget-object v0, p0, Lio/dcloud/sdk/base/dcloud/j$a;->a:Landroid/content/Context;

    .line 9
    invoke-virtual {p1, v0}, Lio/dcloud/sdk/base/dcloud/j;->a(Landroid/content/Context;)V

    :goto_0
    return-void
.end method
