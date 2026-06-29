.class public Lcom/taobao/sophix/b/a;
.super Ljava/lang/Object;
.source "Sophix"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;ZLcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)Z
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "supportHotfix"

    aput-object v2, v0, v1

    .line 21
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "DexManager"

    const-string v2, "patch"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    if-eqz p2, :cond_0

    .line 24
    new-instance p3, Lcom/taobao/sophix/b/a/b/b;

    invoke-direct {p3}, Lcom/taobao/sophix/b/a/b/b;-><init>()V

    goto :goto_0

    .line 26
    :cond_0
    new-instance v0, Lcom/taobao/sophix/b/a/a/b;

    invoke-direct {v0, p3, p4}, Lcom/taobao/sophix/b/a/a/b;-><init>(Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V

    move-object p3, v0

    .line 28
    :goto_0
    sget-object p4, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v0, "happ_ishotfix"

    invoke-static {p4, v0, p2}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 30
    invoke-interface {p3, p1}, Lcom/taobao/sophix/b/a/a;->a(Ljava/io/File;)Z

    move-result p1

    return p1
.end method
