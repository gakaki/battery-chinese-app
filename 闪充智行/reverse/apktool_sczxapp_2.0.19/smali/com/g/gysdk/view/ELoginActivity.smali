.class public Lcom/g/gysdk/view/ELoginActivity;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/view/ELoginActivity$a;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/cmic/sso/sdk/AuthRegisterViewConfig;",
            ">;"
        }
    .end annotation
.end field

.field a:Ljava/lang/reflect/Field;

.field b:Z

.field private final c:Ljava/lang/String;

.field private d:Landroid/widget/RelativeLayout;

.field private e:Landroid/widget/RelativeLayout;

.field private f:Landroid/widget/ImageButton;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/ImageView;

.field private i:Landroid/widget/RelativeLayout;

.field private j:Landroid/widget/TextView;

.field private k:Landroid/widget/TextView;

.field private l:Landroid/widget/RelativeLayout;

.field private m:Landroid/widget/TextView;

.field private n:Lcom/g/gysdk/view/LoadingImageView;

.field private o:Landroid/widget/TextView;

.field private p:Landroid/widget/LinearLayout;

.field private q:Landroid/widget/CheckBox;

.field private r:Landroid/widget/TextView;

.field private s:Lcom/g/gysdk/view/GTGifView;

.field private t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

.field private u:Ljava/lang/String;

.field private v:Lcom/g/gysdk/view/AnimateSurfaceFrame;

.field private w:Landroid/widget/FrameLayout;

.field private x:Z

.field private y:I

.field private z:Landroid/content/res/Resources$Theme;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "ELoginActivity"

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->c:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/view/ELoginActivity;->x:Z

    iput v0, p0, Lcom/g/gysdk/view/ELoginActivity;->y:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->z:Landroid/content/res/Resources$Theme;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->A:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/g/gysdk/view/ELoginActivity;->b:Z

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/view/ELoginActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginActivity;->c:Ljava/lang/String;

    return-object p0
.end method

.method private a()V
    .locals 3

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$3;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$3;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v1}, Lcom/g/gysdk/cta/b;->a(Lcom/g/gysdk/cta/b$a;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->g()Lcom/g/gysdk/cta/ELoginThemeConfig;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-direct {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;-><init>()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    :try_start_0
    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_bg_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->d:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_back:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_title:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->g:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_logo:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_main_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->i:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_number_tv:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_brand:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_submit_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_submit_tv:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->m:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_submit_iv:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/view/LoadingImageView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_submit_gif:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/view/GTGifView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_switch_tv:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_privacy_ll:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->p:Landroid/widget/LinearLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_check:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_param_tv:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_animate_surface_view:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/view/AnimateSurfaceFrame;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->v:Lcom/g/gysdk/view/AnimateSurfaceFrame;

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/cta/b;->g()Lcom/g/gysdk/cta/ELoginThemeConfig;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a(Lcom/g/gysdk/cta/ELoginThemeConfig;)V

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_fr_nav:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->w:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->c()V

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->e()V

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u9875\u9762\u5143\u7d20\u52a0\u8f7d\u5f02\u5e38:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private a(Landroid/widget/RelativeLayout$LayoutParams;III)V
    .locals 1

    if-eqz p4, :cond_0

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    int-to-float p4, p4

    invoke-static {v0, p4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result p4

    iput p4, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_0
    const/16 p4, 0xe

    invoke-virtual {p1, p4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_0
    if-nez p3, :cond_1

    const/16 p3, 0xa

    invoke-virtual {p1, p3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    int-to-float p2, p2

    invoke-static {p3, p2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void

    :cond_1
    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    int-to-float p3, p3

    invoke-static {p2, p3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/view/ELoginActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/view/ELoginActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/g/gysdk/a/at;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {p1}, Lcom/g/gysdk/view/GTGifView;->b()V

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Lcom/g/gysdk/view/LoadingImageView;->setVisibility(I)V

    return-void

    :cond_1
    invoke-static {p1}, Lcom/g/gysdk/a/at;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {p1}, Lcom/g/gysdk/view/GTGifView;->a()V

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private b()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getStatusBarColor()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->w:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->w:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    return-object p0
.end method

.method private c()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->d:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGColor()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->d:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGColor()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_2
    const-string v0, "gysdk"

    const-string v1, "\u6388\u6743\u9875\u80cc\u666f\u989c\u8272\u89e3\u6790\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\uff01"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->d:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGImgPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    :goto_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isAuthNavGone()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isAuthNavTransparent()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_3
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthNavHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->g:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->g:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavTextColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->g:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavTextSize()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->g:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavTextTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isNavReturnImgHidden()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto/16 :goto_3

    :cond_4
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getReturnImgWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getReturnImgHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getReturnImgOffsetX()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isReturnImgCenterInVertical()Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x11

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getReturnImgOffsetY()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :goto_2
    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavReturnImgPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageResource(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->f:Landroid/widget/ImageButton;

    new-instance v3, Lcom/g/gysdk/view/ELoginActivity$4;

    invoke-direct {v3, p0}, Lcom/g/gysdk/view/ELoginActivity$4;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_3
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isLogoHidden()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_4

    :cond_6
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoOffsetY()I

    move-result v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoOffsetY_B()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoOffsetX()I

    move-result v4

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoImgPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoImgPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v0, :cond_7

    :try_start_3
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoImgPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v5}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-static {v4, v5}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v3, v4}, Lcom/g/gysdk/a/an;->a(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogoImgPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_8
    :goto_4
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchViewTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isSwitchAccHidden()Z

    move-result v0

    const/4 v1, -0x2

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    :cond_9
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchAccOffsetY()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchOffsetY_B()I

    move-result v4

    iget-object v5, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v5}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSwitchOffsetX()I

    move-result v5

    invoke-direct {p0, v0, v3, v4, v5}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_5
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->o:Landroid/widget/TextView;

    new-instance v3, Lcom/g/gysdk/view/ELoginActivity$5;

    invoke-direct {v3, p0}, Lcom/g/gysdk/view/ELoginActivity$5;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->m:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoginButtonText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->m:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoginButtonColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->m:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnTextSize()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->m:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnTextViewTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->d()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :try_start_5
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoginButtonBgDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoginButtonBgDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    :cond_a
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoginImgPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    :try_start_6
    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :goto_6
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnOffsetY()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnOffsetY_B()I

    move-result v4

    iget-object v5, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v5}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLogBtnOffsetX()I

    move-result v5

    invoke-direct {p0, v0, v3, v4, v5}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumberViewTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumberColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumberSize()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumFieldOffsetY()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumFieldOffsetY_B()I

    move-result v4

    iget-object v5, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v5}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNumFieldOffsetX()I

    move-result v5

    invoke-direct {p0, v0, v3, v4, v5}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganSize()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganViewTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganOffsetY()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganOffsetY_B()I

    move-result v4

    iget-object v5, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v5}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getSloganOffsetX()I

    move-result v5

    invoke-direct {p0, v0, v3, v4, v5}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->p:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyLayoutWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyOffsetY()I

    move-result v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyOffsetY_B()I

    move-result v3

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyOffsetX()I

    move-result v4

    invoke-direct {p0, v0, v1, v3, v4}, Lcom/g/gysdk/view/ELoginActivity;->a(Landroid/widget/RelativeLayout$LayoutParams;III)V

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->p:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getBaseClauseColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyClausetextSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {}, Lcom/g/gysdk/a/c;->a()Lcom/g/gysdk/GyPreloginResult;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isHasQuotationMarkOnCarrierProtocol()Z

    move-result v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const-string v5, ""

    if-eqz v4, :cond_b

    :try_start_7
    const-string v4, "\u300a"

    goto :goto_7

    :cond_b
    move-object v4, v5

    :goto_7
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/g/gysdk/GyPreloginResult;->getPrivacyName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v4}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isHasQuotationMarkOnCarrierProtocol()Z

    move-result v4

    if-eqz v4, :cond_c

    const-string v5, "\u300b"

    :cond_c
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/g/gysdk/GyPreloginResult;->getPrivacyUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v1, v3, v0, v4, v5}, Lcom/g/gysdk/cta/a;->a(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;Landroid/content/Context;)V

    :cond_d
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLongClickable(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isPrivacyState()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_8
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_a

    :cond_e
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getCheckedImgPath()Ljava/lang/String;

    move-result-object v2

    :goto_9
    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setBackgroundResource(I)V

    goto :goto_a

    :cond_f
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_8

    :cond_10
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getUnCheckedImgPath()Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    :goto_a
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyCheckBoxWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyCheckBoxHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyCheckBoxOffsetY()I

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyCheckBoxOffsetY()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :cond_11
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$6;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$6;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$7;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$7;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    return-void

    :catchall_3
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u9875\u9762\u52a0\u8f7d\u5f02\u5e38"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private d()V
    .locals 4

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingView()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingView()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/g/gysdk/a/at;->a(Ljava/lang/String;Landroid/content/Context;)I

    move-result v0

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/at;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->u:Ljava/lang/String;

    invoke-static {v1}, Lcom/g/gysdk/a/at;->a(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x11

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {v1, v0}, Lcom/g/gysdk/view/GTGifView;->setGifResource(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/GTGifView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewOffsetRight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isLoadingViewCenterInVertical()Z

    move-result v1

    if-eqz v1, :cond_0

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewOffsetY()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :goto_0
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {v1, v0}, Lcom/g/gysdk/view/GTGifView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->s:Lcom/g/gysdk/view/GTGifView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/GTGifView;->a()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->u:Ljava/lang/String;

    invoke-static {v0}, Lcom/g/gysdk/a/at;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingView()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/view/LoadingImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/LoadingImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewOffsetRight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v1, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isLoadingViewCenterInVertical()Z

    move-result v1

    if-eqz v1, :cond_2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getLoadingViewOffsetY()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :goto_1
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {v1, v0}, Lcom/g/gysdk/view/LoadingImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_3
    return-void
.end method

.method static synthetic d(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->g()V

    return-void
.end method

.method static synthetic e(Lcom/g/gysdk/view/ELoginActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginActivity;->u:Ljava/lang/String;

    return-object p0
.end method

.method private e()V
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->e()Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginActivity;->A:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getView()Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/g/gysdk/view/ELoginActivity$a;

    invoke-direct {v4, v2}, Lcom/g/gysdk/view/ELoginActivity$a;-><init>(Lcom/cmic/sso/sdk/AuthRegisterViewConfig;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getRootViewId()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->i:Landroid/widget/RelativeLayout;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_2
    invoke-static {v2}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private f()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->A:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->A:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v1}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getRootViewId()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->e:Landroid/widget/RelativeLayout;

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->i:Landroid/widget/RelativeLayout;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-static {v1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->d()V

    const-string v0, "clearCustomView"

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    return-void
.end method

.method static synthetic f(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->h()V

    return-void
.end method

.method static synthetic g(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/RelativeLayout;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginActivity;->d:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method private g()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/LoadingImageView;->b()V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private h()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/LoadingImageView;->c()V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static start()V
    .locals 4

    :try_start_0
    const-string v0, "EloginActivity startActivity"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    const-class v2, Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "EloginActivity \u542f\u52a8\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u662f\u5426\u5df2\u52a0\u5165manifest\u4e2d"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SHOW_LOGIN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v3, "EloginActivity startActivity failed"

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v1, "eLogin"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/cta/b;->h()Lcom/g/gysdk/a;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method


# virtual methods
.method public fixLeak(Landroid/content/Context;)V
    .locals 3

    iget-boolean v0, p0, Lcom/g/gysdk/view/ELoginActivity;->b:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-nez p1, :cond_1

    :goto_0
    return-void

    :cond_1
    const-string v0, "mLastSrvView"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :try_start_0
    iget-object v2, p0, Lcom/g/gysdk/view/ELoginActivity;->a:Ljava/lang/reflect/Field;

    if-nez v2, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->a:Ljava/lang/reflect/Field;

    :cond_2
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->a:Ljava/lang/reflect/Field;

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lcom/g/gysdk/view/ELoginActivity;->b:Z

    :cond_3
    if-eqz v0, :cond_4

    const-string v0, "field is not null"

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->a:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->a:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/g/gysdk/cta/b;->onAuthActivityCreate(Landroid/app/Activity;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/g/gysdk/view/ELoginActivity;->x:Z

    iget v0, p0, Lcom/g/gysdk/view/ELoginActivity;->y:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->setTheme(I)V

    iput v1, p0, Lcom/g/gysdk/view/ELoginActivity;->y:I

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->z:Landroid/content/res/Resources$Theme;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->setTheme(Landroid/content/res/Resources$Theme;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->z:Landroid/content/res/Resources$Theme;

    :cond_1
    sget v0, Lcom/g/gysdk/R$layout;->gy_activity_e_login:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginActivity;->setContentView(I)V

    :try_start_0
    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v1}, Lcom/g/gysdk/view/ELoginActivity;->setFinishOnTouchOutside(Z)V

    new-instance v0, Lcom/g/gysdk/EloginActivityParam;

    invoke-direct {v0}, Lcom/g/gysdk/EloginActivityParam;-><init>()V

    invoke-virtual {v0, p0}, Lcom/g/gysdk/EloginActivityParam;->setActivity(Landroid/app/Activity;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setNumberTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setSloganTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setLoginButton(Landroid/view/View;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setPrivacyCheckbox(Landroid/widget/CheckBox;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->r:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setPrivacyTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$2;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$2;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setLoginOnClickListener(Landroid/view/View$OnClickListener;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$1;-><init>(Lcom/g/gysdk/view/ELoginActivity;)V

    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setUiErrorListener(Lcom/g/gysdk/EloginActivityParam$UIErrorListener;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/cta/b;->i()I

    move-result v1

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/g/gysdk/cta/b;->h()Lcom/g/gysdk/a;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/g/gysdk/a/c;->a(ZLcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "EloginActivity init exception:"

    invoke-static {v0, p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance p1, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->AUTH_PAGE_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v2, ""

    invoke-direct {p1, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object v0

    const-string v1, "eLogin"

    invoke-virtual {p1, v1, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->h()Lcom/g/gysdk/a;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginActivity;->finish()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->f()V

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->f()V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->n:Lcom/g/gysdk/view/LoadingImageView;

    invoke-virtual {v0}, Lcom/g/gysdk/view/LoadingImageView;->c()V

    invoke-virtual {p0, p0}, Lcom/g/gysdk/view/ELoginActivity;->fixLeak(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->v:Lcom/g/gysdk/view/AnimateSurfaceFrame;

    invoke-virtual {v0}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 7

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isDialogTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogWidth()I

    move-result v2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogHeight()I

    move-result v3

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogX()I

    move-result v4

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogY()I

    move-result v5

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isDialogBottom()Z

    move-result v6

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/g/gysdk/cta/a;->a(Landroid/app/Activity;IIIIZ)V

    :cond_0
    const-string v0, "onResume..."

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getStatusBarColor()Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavigationBarColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/g/gysdk/cta/a;->a(Ljava/lang/Integer;Ljava/lang/Integer;Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity;->t:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isLightColor()Z

    move-result v0

    invoke-static {v0, p0}, Lcom/g/gysdk/cta/a;->a(ZLandroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public setTheme(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/ELoginActivity;->x:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->setTheme(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/g/gysdk/view/ELoginActivity;->y:I

    return-void

    :cond_0
    iput p1, p0, Lcom/g/gysdk/view/ELoginActivity;->y:I

    return-void
.end method

.method public setTheme(Landroid/content/res/Resources$Theme;)V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/ELoginActivity;->x:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->setTheme(Landroid/content/res/Resources$Theme;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->z:Landroid/content/res/Resources$Theme;

    return-void

    :cond_0
    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity;->z:Landroid/content/res/Resources$Theme;

    return-void
.end method

.method public stopLoading()V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginActivity;->h()V

    return-void
.end method
