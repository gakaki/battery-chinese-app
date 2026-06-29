.class Lcom/ali/telescope/internal/plugins/e/e$a;
.super Ljava/lang/Object;
.source "PageLoadMonitor.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/e;

.field t:I


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/e/e;I)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput p2, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->t:I

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->t:I

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget v1, v1, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    if-eq v0, v1, :cond_0

    return-void

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-short v1, v0, Lcom/ali/telescope/internal/plugins/e/e;->n:S

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, Lcom/ali/telescope/internal/plugins/e/e;->n:S

    .line 206
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-eqz v0, :cond_1

    .line 207
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e$a;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-short v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->p:S

    add-int/lit8 v1, v1, 0x1

    int-to-short v1, v1

    iput-short v1, v0, Lcom/ali/telescope/internal/plugins/e/i;->p:S

    :cond_1
    return-void
.end method
