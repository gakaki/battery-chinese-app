.class Lcom/ali/telescope/internal/plugins/e/a$b;
.super Ljava/lang/Object;
.source "ActivityLifecycleCallback.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/e/a;

.field t:I


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/e/a;I)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a$b;->a:Lcom/ali/telescope/internal/plugins/e/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    iput p2, p0, Lcom/ali/telescope/internal/plugins/e/a$b;->t:I

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 3

    .line 364
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/a$b;->a:Lcom/ali/telescope/internal/plugins/e/a;

    iget v0, v0, Lcom/ali/telescope/internal/plugins/e/a;->s:I

    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/a$b;->t:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    :cond_0
    return v2
.end method
