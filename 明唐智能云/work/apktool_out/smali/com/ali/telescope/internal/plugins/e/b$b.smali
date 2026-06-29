.class Lcom/ali/telescope/internal/plugins/e/b$b;
.super Ljava/lang/Object;
.source "LoadTimeCalculate.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/b;

.field t:I


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/e/b;I)V
    .locals 0

    .line 641
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 642
    iput p2, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->t:I

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 5

    .line 647
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->t:I

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget v1, v1, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    if-eq v0, v1, :cond_0

    return-void

    .line 650
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 651
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 653
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->c:[B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    .line 654
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->d:[B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    goto :goto_0

    .line 656
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->d:[B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    .line 657
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->c:[B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    .line 659
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->B:Z

    .line 660
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-short v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    add-int/2addr v2, v1

    int-to-short v2, v2

    iput-short v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    .line 661
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    const/16 v2, 0x10

    if-eqz v0, :cond_2

    .line 662
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 665
    :cond_2
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-short v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    .line 666
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 v3, 0x0

    iput-short v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->f:S

    .line 667
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-short v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->g:S

    .line 668
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-short v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->i:S

    .line 670
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->E:I

    .line 671
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-boolean v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    .line 672
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/graphics/Rect;

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 673
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-short v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->h:S

    .line 674
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-short v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    .line 675
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    .line 676
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    .line 677
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-boolean v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->z:Z

    .line 678
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 v4, 0x0

    iput-object v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/View;

    .line 679
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-nez v0, :cond_3

    .line 680
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iget-short v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->l:S

    add-int/2addr v4, v1

    int-to-short v1, v4

    iput-short v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->l:S

    .line 682
    :cond_3
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->L:I

    .line 683
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-boolean v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->C:Z

    .line 684
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    iput-boolean v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->A:Z

    .line 685
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/e/b;->h()V

    .line 686
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/e/b;->i()V

    .line 687
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    if-ge v0, v2, :cond_4

    .line 688
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b$b;->b:Lcom/ali/telescope/internal/plugins/e/b;

    invoke-virtual {v0, v3}, Lcom/ali/telescope/internal/plugins/e/b;->a(Z)V

    :cond_4
    return-void
.end method
