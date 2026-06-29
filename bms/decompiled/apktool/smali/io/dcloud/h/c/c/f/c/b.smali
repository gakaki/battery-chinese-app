.class public Lio/dcloud/h/c/c/f/c/b;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/h/c/c/f/c/d/b;
.implements Lio/dcloud/h/c/c/f/c/d/a;
.implements Lio/dcloud/h/c/c/f/a/a;


# instance fields
.field private a:Lio/dcloud/h/c/c/f/c/c;

.field private b:Z

.field private c:Z

.field private d:Lio/dcloud/h/c/c/f/c/a;

.field private e:Z

.field private f:Z

.field private g:I

.field private h:Lio/dcloud/h/c/c/f/c/d/a;

.field private i:I

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:Z

.field protected final n:Lio/dcloud/sdk/core/entry/DCloudAOLSlot;

.field protected final o:Landroid/app/Activity;

.field private final p:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/sdk/core/module/DCBaseAOL;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/dcloud/sdk/core/entry/DCloudAOLSlot;Landroid/app/Activity;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->b:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->c:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->e:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->f:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->l:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->m:Z

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    iput-object p1, p0, Lio/dcloud/h/c/c/f/c/b;->n:Lio/dcloud/sdk/core/entry/DCloudAOLSlot;

    iput-object p2, p0, Lio/dcloud/h/c/c/f/c/b;->o:Landroid/app/Activity;

    return-void
.end method

.method private m()V
    .locals 5

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->e:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    iget-boolean v2, p0, Lio/dcloud/h/c/c/f/c/b;->b:Z

    if-eqz v2, :cond_5

    .line 2
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->l()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->n:Lio/dcloud/sdk/core/entry/DCloudAOLSlot;

    .line 3
    invoke-virtual {v0}, Lio/dcloud/sdk/core/entry/DCloudAOLSlot;->getCount()I

    move-result v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/util/List;

    iget-object v3, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    invoke-virtual {v3}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    invoke-virtual {v3}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Lio/dcloud/sdk/poly/base/utils/a;->a(I[Ljava/util/List;)Lio/dcloud/sdk/poly/base/utils/a$a;

    move-result-object v0

    if-nez v0, :cond_0

    .line 5
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->n()V

    return-void

    :cond_0
    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    .line 9
    iget-object v1, v0, Lio/dcloud/sdk/poly/base/utils/a$a;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 10
    invoke-virtual {v2}, Lio/dcloud/sdk/core/module/DCBaseAOL;->isSlotSupportBidding()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 11
    iget v3, v0, Lio/dcloud/sdk/poly/base/utils/a$a;->b:I

    iget v4, v0, Lio/dcloud/sdk/poly/base/utils/a$a;->c:I

    invoke-virtual {v2, v3, v4}, Lio/dcloud/sdk/core/module/DCBaseAOL;->biddingSuccess(II)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    .line 14
    iget-object v0, v0, Lio/dcloud/sdk/poly/base/utils/a$a;->d:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 17
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/a;->c()I

    move-result v0

    iget-object v2, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    invoke-virtual {v2}, Lio/dcloud/h/c/c/f/c/c;->c()I

    move-result v2

    if-lt v0, v2, :cond_4

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    goto :goto_1

    :cond_4
    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 22
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->c()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/h/c/c/f/c/a;->d(I)V

    .line 25
    :goto_1
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->o()V

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->c:Z

    if-eqz v0, :cond_6

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 28
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 29
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->o()V

    goto :goto_2

    :cond_6
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->f:Z

    if-eqz v0, :cond_7

    iget-boolean v2, p0, Lio/dcloud/h/c/c/f/c/b;->b:Z

    if-eqz v2, :cond_7

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 32
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 33
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->o()V

    goto :goto_2

    :cond_7
    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->c:Z

    if-eqz v0, :cond_8

    .line 35
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->n()V

    :cond_8
    :goto_2
    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->l:Z

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->n()V

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v0, :cond_1

    .line 10
    invoke-virtual {v0, p0}, Lio/dcloud/h/c/c/f/c/c;->a(Lio/dcloud/h/c/c/f/c/d/a;)V

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 11
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->a()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v0, :cond_2

    .line 15
    invoke-virtual {v0, p0}, Lio/dcloud/h/c/c/f/c/c;->a(Lio/dcloud/h/c/c/f/c/d/a;)V

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 16
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->a()V

    :cond_2
    return-void
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lio/dcloud/h/c/c/f/c/b;->g:I

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/a/d;)V
    .locals 0

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/f/c/a;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/f/c/c;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/f/c/d/a;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/c/b;->h:Lio/dcloud/h/c/c/f/c/d/a;

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/f/c/d/b;)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->c:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-ne p1, v0, :cond_1

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->f:Z

    .line 27
    :cond_1
    :goto_0
    invoke-direct {p0}, Lio/dcloud/h/c/c/f/c/b;->m()V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v0, :cond_0

    .line 19
    invoke-virtual {v0, p1}, Lio/dcloud/h/c/c/f/c/c;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v0, :cond_1

    .line 21
    invoke-virtual {v0, p1}, Lio/dcloud/h/c/c/f/c/c;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public b()Lio/dcloud/sdk/core/module/DCBaseAOLLoader;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public b(Lio/dcloud/h/c/c/f/c/d/b;)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->b:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-ne p1, v0, :cond_1

    iput-boolean v1, p0, Lio/dcloud/h/c/c/f/c/b;->e:Z

    .line 6
    :cond_1
    :goto_0
    invoke-direct {p0}, Lio/dcloud/h/c/c/f/c/b;->m()V

    return-void
.end method

.method public b(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public c()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->l()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    .line 3
    invoke-static {v0}, Lio/dcloud/sdk/poly/base/utils/a;->a(Ljava/util/List;)V

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    .line 4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/sdk/core/module/DCBaseAOL;

    invoke-virtual {v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->r()I

    move-result v0

    return v0

    :cond_0
    return v1

    :cond_1
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 9
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/a;->c()I

    move-result v0

    return v0

    :cond_2
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 11
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->c()I

    move-result v0

    return v0

    :cond_3
    return v1
.end method

.method public c(I)V
    .locals 1

    iput p1, p0, Lio/dcloud/h/c/c/f/c/b;->i:I

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v0, :cond_0

    .line 14
    invoke-virtual {v0, p1}, Lio/dcloud/h/c/c/f/c/c;->c(I)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v0, :cond_1

    .line 16
    invoke-virtual {v0, p1}, Lio/dcloud/h/c/c/f/c/c;->c(I)V

    :cond_1
    return-void
.end method

.method public d(I)V
    .locals 1

    .line 2
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 3
    invoke-virtual {v0, p1}, Lio/dcloud/h/c/c/f/c/a;->d(I)V

    :cond_0
    return-void
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    return v0
.end method

.method public e()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 2
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->e()V

    :cond_0
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 4
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->e()V

    :cond_1
    return-void
.end method

.method public e(I)V
    .locals 0

    return-void
.end method

.method public f()I
    .locals 1

    iget v0, p0, Lio/dcloud/h/c/c/f/c/b;->g:I

    return v0
.end method

.method public g()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/dcloud/h/c/c/a/c;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->g()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v1, :cond_1

    .line 5
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->g()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    return-object v0
.end method

.method public h()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->l:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/a;->h()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->h()V

    :cond_1
    return-void
.end method

.method public i()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/dcloud/sdk/core/module/DCBaseAOL;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->p:Ljava/util/List;

    return-object v0

    :cond_0
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->j:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 5
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_1
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->k:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 7
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->i()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public j()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lio/dcloud/h/c/c/f/c/b;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    .line 2
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/a;->j()V

    :cond_0
    return-void
.end method

.method public k()Z
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    if-eqz v1, :cond_0

    .line 1
    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    invoke-virtual {v0}, Lio/dcloud/h/c/c/f/c/c;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method l()Z
    .locals 2

    iget v0, p0, Lio/dcloud/h/c/c/f/c/b;->i:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected n()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->m:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->h:Lio/dcloud/h/c/c/f/c/d/a;

    if-eqz v0, :cond_0

    .line 4
    invoke-interface {v0, p0}, Lio/dcloud/h/c/c/f/c/d/a;->a(Lio/dcloud/h/c/c/f/c/d/b;)V

    :cond_0
    return-void
.end method

.method protected o()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/c/b;->m:Z

    iget-object v0, p0, Lio/dcloud/h/c/c/f/c/b;->h:Lio/dcloud/h/c/c/f/c/d/a;

    if-eqz v0, :cond_0

    .line 4
    invoke-interface {v0, p0}, Lio/dcloud/h/c/c/f/c/d/a;->b(Lio/dcloud/h/c/c/f/c/d/b;)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bidding:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->d:Lio/dcloud/h/c/c/f/c/a;

    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",Usual:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/c/b;->a:Lio/dcloud/h/c/c/f/c/c;

    .line 2
    invoke-virtual {v1}, Lio/dcloud/h/c/c/f/c/c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
