.class public Lio/dcloud/common/ui/PermissionGuideWindow;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/DHInterface/IReflectAble;


# static fields
.field private static a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/dcloud/common/ui/PermissionGuideWindow;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:Landroid/content/Context;

.field private final c:Landroid/os/Handler;

.field private d:Landroid/view/WindowManager;

.field private e:Landroid/view/WindowManager$LayoutParams;

.field private f:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->c:Landroid/os/Handler;

    .line 13
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->b:Landroid/content/Context;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lio/dcloud/common/ui/PermissionGuideWindow;
    .locals 2

    sget-object v0, Lio/dcloud/common/ui/PermissionGuideWindow;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    new-instance v1, Lio/dcloud/common/ui/PermissionGuideWindow;

    invoke-direct {v1, p0}, Lio/dcloud/common/ui/PermissionGuideWindow;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lio/dcloud/common/ui/PermissionGuideWindow;->a:Ljava/lang/ref/WeakReference;

    :cond_1
    sget-object p0, Lio/dcloud/common/ui/PermissionGuideWindow;->a:Ljava/lang/ref/WeakReference;

    .line 4
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/dcloud/common/ui/PermissionGuideWindow;

    return-object p0
.end method


# virtual methods
.method public dismissWindow()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 2
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public dismissWindowDelayed(J)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->c:Landroid/os/Handler;

    .line 1
    new-instance v1, Lio/dcloud/common/ui/PermissionGuideWindow$a;

    invoke-direct {v1, p0}, Lio/dcloud/common/ui/PermissionGuideWindow$a;-><init>(Lio/dcloud/common/ui/PermissionGuideWindow;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public showWindow(Ljava/lang/String;I)V
    .locals 5

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->b:Landroid/content/Context;

    const-string v1, "window"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;

    .line 3
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->e:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x15

    .line 5
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x7d5

    .line 7
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 8
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v1, Lio/dcloud/common/adapter/util/MobilePhoneModel;->XIAOMI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->e:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7d2

    .line 9
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    :cond_1
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->e:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    .line 13
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v1, 0x28

    .line 14
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->b:Landroid/content/Context;

    const/high16 v2, 0x435c0000    # 220.0f

    .line 15
    invoke-static {v1, v2}, Lio/dcloud/common/util/DensityUtils;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->e:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    :cond_2
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    if-nez v0, :cond_3

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->b:Landroid/content/Context;

    .line 19
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lio/dcloud/PdrR;->DCLOUD_SHORTCUT_PERMISSION_GUIDE_LAYOUT:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    :cond_3
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 21
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;

    iget-object v1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 22
    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_4
    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->d:Landroid/view/WindowManager;

    iget-object v1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    iget-object v2, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->e:Landroid/view/WindowManager$LayoutParams;

    .line 24
    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 25
    sget v1, Lio/dcloud/PdrR;->DCLOUD_GUIDE_CLOSE:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lio/dcloud/common/ui/PermissionGuideWindow$b;

    invoke-direct {v1, p0}, Lio/dcloud/common/ui/PermissionGuideWindow$b;-><init>(Lio/dcloud/common/ui/PermissionGuideWindow;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 30
    sget v1, Lio/dcloud/PdrR;->DCLOUD_GUIDE_PLAY:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 31
    sget v2, Lio/dcloud/PdrR;->DCLOUD_GUIDE_GIFVIEW:I

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lio/dcloud/common/ui/GifImageView;

    iget-object v2, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 32
    sget v3, Lio/dcloud/PdrR;->DCLOUD_GUIDE_PLAY_LAYOUT:I

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lio/dcloud/common/ui/PermissionGuideWindow;->f:Landroid/view/ViewGroup;

    .line 33
    sget v4, Lio/dcloud/PdrR;->DCLOUD_GUIDE_TIP:I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 34
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 35
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    const/4 p1, 0x1

    if-ne p1, p2, :cond_6

    const/16 p1, 0x8

    .line 38
    invoke-virtual {v2, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 39
    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 41
    :cond_6
    invoke-virtual {v1, p2}, Lio/dcloud/common/ui/GifImageView;->setGifResource(I)V

    .line 44
    :goto_0
    new-instance p1, Lio/dcloud/common/ui/PermissionGuideWindow$c;

    invoke-direct {p1, p0, v0}, Lio/dcloud/common/ui/PermissionGuideWindow$c;-><init>(Lio/dcloud/common/ui/PermissionGuideWindow;Landroid/widget/ImageView;)V

    invoke-virtual {v1, p1}, Lio/dcloud/common/ui/GifImageView;->setOnPlayListener(Lio/dcloud/common/ui/GifImageView$a;)V

    .line 72
    new-instance p1, Lio/dcloud/common/ui/PermissionGuideWindow$d;

    invoke-direct {p1, p0, v1, v0}, Lio/dcloud/common/ui/PermissionGuideWindow$d;-><init>(Lio/dcloud/common/ui/PermissionGuideWindow;Lio/dcloud/common/ui/GifImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    new-instance p1, Lio/dcloud/common/ui/PermissionGuideWindow$e;

    invoke-direct {p1, p0, v1, v0}, Lio/dcloud/common/ui/PermissionGuideWindow$e;-><init>(Lio/dcloud/common/ui/PermissionGuideWindow;Lio/dcloud/common/ui/GifImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 93
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
