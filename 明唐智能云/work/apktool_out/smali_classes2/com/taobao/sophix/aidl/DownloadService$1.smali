.class Lcom/taobao/sophix/aidl/DownloadService$1;
.super Lcom/taobao/sophix/aidl/a$a;
.source "Sophix"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/sophix/aidl/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/sophix/aidl/DownloadService;


# direct methods
.method constructor <init>(Lcom/taobao/sophix/aidl/DownloadService;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/taobao/sophix/aidl/DownloadService$1;->a:Lcom/taobao/sophix/aidl/DownloadService;

    invoke-direct {p0}, Lcom/taobao/sophix/aidl/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/taobao/sophix/aidl/b;)V
    .locals 3

    .line 23
    new-instance v0, Lcom/taobao/sophix/c/c;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/taobao/sophix/c/c;-><init>(I)V

    const/4 v1, -0x1

    .line 24
    iput v1, v0, Lcom/taobao/sophix/c/c;->d:I

    .line 25
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v1

    check-cast v1, Lcom/taobao/sophix/a/e;

    new-instance v2, Lcom/taobao/sophix/aidl/c;

    invoke-direct {v2, p2}, Lcom/taobao/sophix/aidl/c;-><init>(Lcom/taobao/sophix/aidl/b;)V

    invoke-virtual {v1, p1, v0, v2}, Lcom/taobao/sophix/a/e;->a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/taobao/sophix/aidl/b;)V
    .locals 2

    const-string v0, "content://"

    .line 30
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v0

    check-cast v0, Lcom/taobao/sophix/a/e;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v1, Lcom/taobao/sophix/aidl/c;

    invoke-direct {v1, p2}, Lcom/taobao/sophix/aidl/c;-><init>(Lcom/taobao/sophix/aidl/b;)V

    invoke-virtual {v0, p1, v1}, Lcom/taobao/sophix/a/e;->a(Landroid/net/Uri;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    goto :goto_0

    .line 33
    :cond_0
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v0

    check-cast v0, Lcom/taobao/sophix/a/e;

    new-instance v1, Lcom/taobao/sophix/aidl/c;

    invoke-direct {v1, p2}, Lcom/taobao/sophix/aidl/c;-><init>(Lcom/taobao/sophix/aidl/b;)V

    invoke-virtual {v0, p1, v1}, Lcom/taobao/sophix/a/e;->a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    :goto_0
    return-void
.end method
