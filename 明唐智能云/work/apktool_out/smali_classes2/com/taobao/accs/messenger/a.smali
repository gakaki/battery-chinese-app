.class public Lcom/taobao/accs/messenger/a;
.super Ljava/lang/Object;
.source "Taobao"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/taobao/accs/messenger/d;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    .line 22
    iput-object p1, p0, Lcom/taobao/accs/messenger/a;->a:Landroid/content/Context;

    return-void
.end method

.method private static a(Landroid/content/Intent;)Landroid/content/Intent;
    .locals 1

    .line 81
    invoke-virtual {p0}, Landroid/content/Intent;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;

    .line 82
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, v0}, Landroid/content/Intent;->replaceExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/taobao/accs/messenger/d;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/accs/messenger/d;

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p1}, Lcom/taobao/accs/messenger/d;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/accs/messenger/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 55
    invoke-virtual {v0}, Lcom/taobao/accs/messenger/d;->b()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 56
    invoke-virtual {v0}, Lcom/taobao/accs/messenger/d;->c()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 58
    invoke-virtual {p0, p1, v0}, Lcom/taobao/accs/messenger/a;->a(Ljava/lang/String;Lcom/taobao/accs/messenger/d;)V

    goto :goto_0

    :cond_0
    return-void

    .line 66
    :cond_1
    iget-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    move-object v0, v1

    :cond_2
    if-nez v0, :cond_3

    .line 72
    new-instance v0, Lcom/taobao/accs/messenger/d;

    iget-object v1, p0, Lcom/taobao/accs/messenger/a;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1, p0}, Lcom/taobao/accs/messenger/d;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/taobao/accs/messenger/a;)V

    .line 73
    iget-object v1, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-static {p2}, Lcom/taobao/accs/messenger/a;->a(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    .line 75
    iget-object p2, p0, Lcom/taobao/accs/messenger/a;->a:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    :cond_3
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/taobao/accs/messenger/d;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lcom/taobao/accs/messenger/a;->b(Ljava/lang/String;Lcom/taobao/accs/messenger/d;)V

    .line 42
    iget-object p1, p0, Lcom/taobao/accs/messenger/a;->a:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/taobao/accs/messenger/d;)V
    .locals 2

    .line 93
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 94
    iget-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p2, :cond_1

    .line 97
    iget-object p2, p0, Lcom/taobao/accs/messenger/a;->b:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method
