.class Lcom/taobao/sophix/d/a$1;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/c/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/sophix/c/c;

.field final synthetic b:Lcom/taobao/sophix/d/a;


# direct methods
.method constructor <init>(Lcom/taobao/sophix/d/a;Lcom/taobao/sophix/c/c;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/taobao/sophix/d/a$1;->b:Lcom/taobao/sophix/d/a;

    iput-object p2, p0, Lcom/taobao/sophix/d/a$1;->a:Lcom/taobao/sophix/c/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "NetworkManager"

    const/4 v1, 0x0

    .line 265
    :try_start_0
    new-instance v2, Lcom/taobao/sophix/d/a/b;

    invoke-direct {v2}, Lcom/taobao/sophix/d/a/b;-><init>()V

    .line 266
    iget-object v3, p0, Lcom/taobao/sophix/d/a$1;->b:Lcom/taobao/sophix/d/a;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/taobao/sophix/d/a$1;->a:Lcom/taobao/sophix/c/c;

    invoke-static {v3, v2, v4, v5}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/d/a;Lcom/taobao/sophix/d/a/c;Ljava/lang/String;Lcom/taobao/sophix/c/c;)V

    .line 267
    invoke-interface {v2}, Lcom/taobao/sophix/d/a/c;->a()V

    const-string v3, "commit success"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 268
    invoke-interface {v2}, Lcom/taobao/sophix/d/a/c;->b()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v0, v3, v4}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "commit fail"

    .line 270
    invoke-static {v0, v3, v2, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :goto_0
    return-void
.end method
