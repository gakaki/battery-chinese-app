.class public Lio/dcloud/feature/ui/nativeui/b;
.super Landroid/widget/Toast;

# interfaces
.implements Lio/dcloud/common/DHInterface/ICallBack;


# static fields
.field private static a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/feature/ui/nativeui/b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field b:Landroid/view/View;

.field c:Landroid/widget/TextView;

.field d:Landroid/view/WindowManager$LayoutParams;

.field e:Landroid/view/WindowManager;

.field f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 6

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->c:Landroid/widget/TextView;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->d:Landroid/view/WindowManager$LayoutParams;

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->e:Landroid/view/WindowManager;

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/b;->f:Ljava/lang/String;

    .line 10
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/b;->e:Landroid/view/WindowManager;

    .line 12
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/b;->c:Landroid/widget/TextView;

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;

    const/16 p1, 0x14

    .line 14
    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 15
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x2

    const/16 v4, 0x8

    const/4 v5, -0x2

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/b;->d:Landroid/view/WindowManager$LayoutParams;

    const/16 p2, 0x11

    .line 23
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    return-void
.end method

.method private declared-synchronized a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/b;->e:Landroid/view/WindowManager;

    .line 4
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :try_start_2
    sget-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 6
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 7
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic a(Lio/dcloud/feature/ui/nativeui/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/b;->a()V

    return-void
.end method

.method public static declared-synchronized a(Ljava/lang/String;)V
    .locals 2

    const-class p0, Lio/dcloud/feature/ui/nativeui/b;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 10
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 11
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    sget-object v1, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 12
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/ui/nativeui/b;

    .line 13
    invoke-direct {v1}, Lio/dcloud/feature/ui/nativeui/b;->a()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 15
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;

    iput-object p2, p0, Lio/dcloud/feature/ui/nativeui/b;->c:Landroid/widget/TextView;

    return-void
.end method

.method public onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x13

    if-gt p1, p2, :cond_0

    .line 2
    invoke-direct {p0}, Lio/dcloud/feature/ui/nativeui/b;->a()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public setDuration(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0xdac

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    const/16 p1, 0x7d0

    .line 1
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/Toast;->setDuration(I)V

    return-void
.end method

.method public setGravity(III)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->d:Landroid/view/WindowManager$LayoutParams;

    .line 1
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 2
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 3
    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 4
    invoke-super {p0, p1, p2, p3}, Landroid/widget/Toast;->setGravity(III)V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->c:Landroid/widget/TextView;

    .line 1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2
    invoke-super {p0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public declared-synchronized show()V
    .locals 4

    monitor-enter p0

    :try_start_0
    sget-object v0, Lio/dcloud/feature/ui/nativeui/b;->a:Ljava/util/ArrayList;

    .line 1
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->e:Landroid/view/WindowManager;

    iget-object v1, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;

    iget-object v2, p0, Lio/dcloud/feature/ui/nativeui/b;->d:Landroid/view/WindowManager$LayoutParams;

    .line 2
    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lio/dcloud/feature/ui/nativeui/b;->b:Landroid/view/View;

    .line 3
    new-instance v1, Lio/dcloud/feature/ui/nativeui/b$a;

    invoke-direct {v1, p0}, Lio/dcloud/feature/ui/nativeui/b$a;-><init>(Lio/dcloud/feature/ui/nativeui/b;)V

    .line 8
    invoke-virtual {p0}, Landroid/widget/Toast;->getDuration()I

    move-result v2

    int-to-long v2, v2

    .line 9
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
