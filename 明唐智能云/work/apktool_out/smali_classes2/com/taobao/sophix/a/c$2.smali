.class Lcom/taobao/sophix/a/c$2;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/sophix/a/c;->a(Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/sophix/a/c;


# direct methods
.method constructor <init>(Lcom/taobao/sophix/a/c;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/taobao/sophix/a/c$2;->a:Lcom/taobao/sophix/a/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/taobao/sophix/a/c$2;->a:Lcom/taobao/sophix/a/c;

    invoke-static {v0}, Lcom/taobao/sophix/a/c;->a(Lcom/taobao/sophix/a/c;)V

    return-void
.end method
