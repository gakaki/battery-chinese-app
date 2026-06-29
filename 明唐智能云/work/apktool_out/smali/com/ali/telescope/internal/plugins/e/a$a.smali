.class Lcom/ali/telescope/internal/plugins/e/a$a;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ActivityLifecycleCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/e/a;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/e/a;)V
    .locals 0

    .line 513
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a$a;->a:Lcom/ali/telescope/internal/plugins/e/a;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 523
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a$a;->a:Lcom/ali/telescope/internal/plugins/e/a;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/ali/telescope/internal/plugins/e/a;->t:Z

    const/4 p1, 0x0

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 517
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/a$a;->a:Lcom/ali/telescope/internal/plugins/e/a;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/ali/telescope/internal/plugins/e/a;->t:Z

    const/4 p1, 0x0

    return p1
.end method
