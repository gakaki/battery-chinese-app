.class Lcom/taobao/sophix/a/e$1;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/sophix/a/e;->a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/taobao/sophix/c/c;

.field final synthetic c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

.field final synthetic d:Lcom/taobao/sophix/a/e;


# direct methods
.method constructor <init>(Lcom/taobao/sophix/a/e;Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/taobao/sophix/a/e$1;->d:Lcom/taobao/sophix/a/e;

    iput-object p2, p0, Lcom/taobao/sophix/a/e$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/taobao/sophix/a/e$1;->b:Lcom/taobao/sophix/c/c;

    iput-object p4, p0, Lcom/taobao/sophix/a/e$1;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 192
    iget-object v0, p0, Lcom/taobao/sophix/a/e$1;->d:Lcom/taobao/sophix/a/e;

    invoke-static {v0}, Lcom/taobao/sophix/a/e;->a(Lcom/taobao/sophix/a/e;)Lcom/taobao/sophix/d/a;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/sophix/a/e$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/taobao/sophix/a/e$1;->b:Lcom/taobao/sophix/c/c;

    iget-object v3, p0, Lcom/taobao/sophix/a/e$1;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/taobao/sophix/d/a;->a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 194
    iget-object v1, p0, Lcom/taobao/sophix/a/e$1;->d:Lcom/taobao/sophix/a/e;

    invoke-static {v1}, Lcom/taobao/sophix/a/e;->b(Lcom/taobao/sophix/a/e;)Lcom/taobao/sophix/a/c;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/sophix/a/e$1;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    iget-object v3, p0, Lcom/taobao/sophix/a/e$1;->b:Lcom/taobao/sophix/c/c;

    invoke-virtual {v1, v0, v2, v3}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V

    :cond_0
    return-void
.end method
