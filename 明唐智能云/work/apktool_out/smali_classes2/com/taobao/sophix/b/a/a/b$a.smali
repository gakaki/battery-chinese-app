.class Lcom/taobao/sophix/b/a/a/b$a;
.super Ljava/lang/Object;
.source "Sophix"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/sophix/b/a/a/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 588
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b$a;->b()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/taobao/sophix/b/a/a/b$a;->a:Ljava/util/List;

    return-void
.end method

.method static synthetic a()Ljava/util/List;
    .locals 1

    .line 587
    sget-object v0, Lcom/taobao/sophix/b/a/a/b$a;->a:Ljava/util/List;

    return-object v0
.end method

.method static synthetic a(Ljava/util/List;Ljava/lang/Class;)V
    .locals 0

    .line 587
    invoke-static {p0, p1}, Lcom/taobao/sophix/b/a/a/b$a;->b(Ljava/util/List;Ljava/lang/Class;)V

    return-void
.end method

.method private static b()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation

    .line 591
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->e()Ljava/util/List;

    move-result-object v0

    .line 592
    sget-object v1, Lcom/taobao/sophix/b/b;->g:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    if-eqz v1, :cond_0

    .line 593
    instance-of v2, v1, Lcom/taobao/sophix/listener/a;

    if-nez v2, :cond_0

    .line 594
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/taobao/sophix/b/a/a/b$a;->b(Ljava/util/List;Ljava/lang/Class;)V

    :cond_0
    return-object v0
.end method

.method private static b(Ljava/util/List;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;",
            "Ljava/lang/Class;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 600
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 601
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
