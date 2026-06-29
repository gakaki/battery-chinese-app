.class public Lcom/ali/telescope/internal/plugins/e/b;
.super Ljava/lang/Object;
.source "LoadTimeCalculate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/e/b$a;,
        Lcom/ali/telescope/internal/plugins/e/b$c;,
        Lcom/ali/telescope/internal/plugins/e/b$b;
    }
.end annotation


# instance fields
.field A:I

.field A:Z

.field B:I

.field B:Z

.field C:I

.field C:Z

.field D:I

.field D:Z

.field E:I

.field F:I

.field G:I

.field H:I

.field I:I

.field J:I

.field K:I

.field L:I

.field M:I

.field N:I

.field O:I

.field P:I

.field a:Landroid/graphics/Rect;

.field a:Landroid/view/Choreographer$FrameCallback;

.field a:Landroid/view/Choreographer;

.field protected volatile a:Landroid/view/View;

.field a:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field protected a:Lcom/ali/telescope/internal/plugins/e/e;

.field a:Lcom/ali/telescope/internal/plugins/e/i;

.field a:Ljava/lang/reflect/Field;

.field a:[B

.field a:[I

.field a:[S

.field b:Landroid/graphics/Rect;

.field b:Landroid/view/Choreographer$FrameCallback;

.field volatile b:Landroid/view/View;

.field b:Lcom/ali/telescope/internal/plugins/e/i;

.field b:Ljava/lang/Class;

.field b:[B

.field c:Landroid/graphics/Rect;

.field c:[B

.field d:[B

.field e:S

.field f:S

.field g:S

.field h:S

.field i:S

.field j:S

.field k:S

.field l:J

.field l:S

.field m:J

.field m:S

.field protected mContext:Landroid/content/Context;

.field n:J

.field o:J

.field p:J

.field q:J

.field r:J

.field s:J

.field t:J

.field u:I

.field u:J

.field v:I

.field v:Z

.field w:I

.field w:Z

.field x:I

.field x:Z

.field y:I

.field y:Z

.field z:I

.field z:Z


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->l:J

    .line 50
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    .line 51
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->u:I

    .line 54
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    .line 55
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    .line 56
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    .line 57
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:I

    .line 58
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->z:I

    const/4 v1, 0x0

    .line 61
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->mContext:Landroid/content/Context;

    .line 65
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    const/4 v1, -0x1

    .line 67
    iput v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    .line 68
    iput v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    const/4 v1, 0x1

    .line 72
    iput-short v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    .line 108
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/graphics/Rect;

    .line 112
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/graphics/Rect;

    .line 116
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:Landroid/graphics/Rect;

    .line 123
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:Z

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 124
    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[I

    .line 137
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->E:I

    .line 141
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->H:I

    :try_start_0
    const-string v0, "androidx.core.graphics.drawable.DrawableWrapper"

    .line 174
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private a(Landroid/view/View;SSS)I
    .locals 8

    const/4 v0, 0x1

    add-int/2addr p2, v0

    int-to-short p2, p2

    .line 360
    instance-of v1, p1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    .line 362
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    .line 363
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    .line 364
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-ne v3, v0, :cond_1

    .line 368
    iget-short v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->f:S

    add-int/2addr v5, v0

    int-to-short v5, v5

    iput-short v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->f:S

    .line 370
    :cond_1
    instance-of v5, p1, Landroid/widget/RelativeLayout;

    if-eqz v5, :cond_3

    if-eqz v4, :cond_5

    add-int/lit8 p3, p3, 0x1

    int-to-short p3, p3

    .line 374
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->h:S

    if-nez p1, :cond_2

    .line 375
    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->h:S

    .line 377
    :cond_2
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->g:S

    if-ge p1, p3, :cond_5

    .line 378
    iput-short p3, p0, Lcom/ali/telescope/internal/plugins/e/b;->g:S

    goto :goto_2

    .line 381
    :cond_3
    instance-of p1, p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    :goto_1
    if-ge p1, v3, :cond_5

    .line 383
    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 384
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 385
    iget v5, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_4

    add-int/lit8 p4, p4, 0x1

    int-to-short p4, p4

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 393
    :cond_5
    :goto_2
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    if-ge p1, p2, :cond_6

    .line 394
    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    :cond_6
    const/4 p1, 0x0

    const/4 v5, 0x0

    :goto_3
    if-ge v2, v3, :cond_8

    .line 398
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    if-eqz v4, :cond_7

    .line 399
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_7

    add-int/lit8 p1, p1, 0x1

    .line 402
    :cond_7
    invoke-direct {p0, v6, p2, p3, p4}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/view/View;SSS)I

    move-result v6

    add-int/2addr v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_8
    add-int/2addr p3, p4

    if-lez p3, :cond_9

    .line 405
    iget-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    mul-int/lit8 p4, p1, 0x2

    mul-int p4, p4, p3

    int-to-short p3, p4

    add-int/2addr p3, v0

    add-int/2addr p2, p3

    int-to-short p2, p2

    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    goto :goto_4

    .line 407
    :cond_9
    iget-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    int-to-short p3, p1

    add-int/2addr p3, v0

    add-int/2addr p2, p3

    int-to-short p2, p2

    iput-short p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    .line 409
    :goto_4
    iget p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    add-int/2addr v3, v0

    add-int/2addr p2, v3

    iput p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    add-int/lit8 v2, v5, 0x1

    .line 411
    iget p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    add-int/2addr p1, v0

    add-int/2addr p2, p1

    iput p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    goto/16 :goto_c

    .line 413
    :cond_a
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-nez p2, :cond_1e

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_1e

    .line 414
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    .line 415
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p3

    if-lez p2, :cond_1e

    if-lez p3, :cond_1e

    .line 421
    instance-of p4, p1, Landroid/widget/EditText;

    if-eqz p4, :cond_b

    .line 422
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->z:Z

    .line 423
    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    move-result p4

    if-eqz p4, :cond_12

    .line 424
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:Z

    goto/16 :goto_7

    .line 426
    :cond_b
    instance-of p4, p1, Landroid/widget/CompoundButton;

    if-eqz p4, :cond_c

    goto :goto_7

    .line 428
    :cond_c
    instance-of p4, p1, Landroid/widget/TextView;

    if-eqz p4, :cond_d

    .line 429
    move-object p4, p1

    check-cast p4, Landroid/widget/TextView;

    .line 430
    invoke-virtual {p4}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {p4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {p4}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-nez p4, :cond_12

    .line 432
    iget p4, p0, Lcom/ali/telescope/internal/plugins/e/b;->H:I

    add-int/2addr p4, v0

    iput p4, p0, Lcom/ali/telescope/internal/plugins/e/b;->H:I

    goto :goto_6

    .line 435
    :cond_d
    instance-of p4, p1, Landroid/widget/ImageView;

    const/16 v1, 0xa

    if-eqz p4, :cond_10

    .line 436
    move-object p4, p1

    check-cast p4, Landroid/widget/ImageView;

    .line 437
    invoke-virtual {p4}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {p4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result p4

    if-eqz p4, :cond_e

    const/4 p4, 0x1

    goto :goto_5

    :cond_e
    const/4 p4, 0x0

    :goto_5
    if-nez p4, :cond_16

    if-ge p2, v1, :cond_f

    .line 442
    iget v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    div-int/lit8 v3, v3, 0x4

    if-ge p3, v3, :cond_11

    :cond_f
    if-ge p3, v1, :cond_16

    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    div-int/lit8 v1, v1, 0x4

    if-lt p2, v1, :cond_16

    goto :goto_6

    .line 449
    :cond_10
    instance-of p4, p1, Landroid/widget/AbsSeekBar;

    if-eqz p4, :cond_13

    .line 450
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p4, :cond_12

    :cond_11
    :goto_6
    const/4 p4, 0x1

    goto :goto_8

    :cond_12
    :goto_7
    const/4 p4, 0x0

    goto :goto_8

    .line 454
    :cond_13
    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p4

    if-eqz p4, :cond_14

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p4

    const-string v3, "android.view.View"

    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_14

    goto :goto_7

    .line 458
    :cond_14
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p0, p4}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/graphics/drawable/Drawable;)Z

    move-result p4

    if-nez p4, :cond_16

    if-ge p2, v1, :cond_15

    .line 462
    iget v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    div-int/lit8 v3, v3, 0x4

    if-ge p3, v3, :cond_11

    :cond_15
    if-ge p3, v1, :cond_16

    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    div-int/lit8 v1, v1, 0x4

    if-lt p2, v1, :cond_16

    goto :goto_6

    :cond_16
    :goto_8
    if-nez p4, :cond_1e

    .line 475
    iget-object p4, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[I

    .line 476
    invoke-virtual {p1, p4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 477
    aget p1, p4, v2

    if-ltz p1, :cond_17

    aget p1, p4, v2

    goto :goto_9

    :cond_17
    const/4 p1, 0x0

    .line 478
    :goto_9
    aget v1, p4, v2

    add-int/2addr p2, v1

    .line 479
    iget v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    add-int/lit8 v3, v1, -0x1

    if-le p2, v3, :cond_18

    add-int/lit8 p2, v1, -0x1

    :cond_18
    if-le p2, p1, :cond_1a

    .line 485
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v1, v1

    if-le p2, v1, :cond_19

    .line 486
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length p2, p2

    .line 488
    :cond_19
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    invoke-static {v1, p1, p2, v0}, Ljava/util/Arrays;->fill([BIIB)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    :catch_0
    nop

    .line 494
    :cond_1a
    :goto_a
    aget p1, p4, v0

    if-ltz p1, :cond_1b

    aget p1, p4, v0

    goto :goto_b

    :cond_1b
    const/4 p1, 0x0

    .line 495
    :goto_b
    aget p2, p4, v0

    add-int/2addr p3, p2

    .line 496
    iget p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    add-int/lit8 p4, p2, -0x1

    if-le p3, p4, :cond_1c

    add-int/lit8 p3, p2, -0x1

    :cond_1c
    if-le p3, p1, :cond_1e

    .line 502
    :try_start_1
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length p2, p2

    if-le p3, p2, :cond_1d

    .line 503
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length p3, p2

    .line 505
    :cond_1d
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    invoke-static {p2, p1, p3, v0}, Ljava/util/Arrays;->fill([BIIB)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1e
    :goto_c
    return v2
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 1

    .line 631
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method a(I)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 1

    .line 635
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/b$b;

    invoke-direct {v0, p0, p1}, Lcom/ali/telescope/internal/plugins/e/b$b;-><init>(Lcom/ali/telescope/internal/plugins/e/b;I)V

    return-object v0
.end method

.method a(J)V
    .locals 3

    .line 955
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x4e20

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 956
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    if-lez p1, :cond_0

    .line 958
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 963
    :cond_0
    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    div-int/lit8 p1, p1, 0x64

    add-int/lit8 p1, p1, 0x1

    .line 964
    rem-int/lit8 p2, p1, 0x64

    if-lez p2, :cond_1

    add-int/lit8 p1, p1, 0x1

    .line 968
    :cond_1
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-eqz p2, :cond_2

    iget p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->z:I

    if-le p2, p1, :cond_2

    .line 970
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    :cond_2
    return-void
.end method

.method protected a(Landroid/app/Activity;)V
    .locals 6

    .line 217
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 218
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->mContext:Landroid/content/Context;

    .line 219
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->g()V

    .line 220
    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    if-gtz p1, :cond_1

    .line 222
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenWidth()I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    .line 223
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenHeight()I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    .line 225
    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    mul-int v2, v0, p1

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    float-to-int v2, v2

    iput v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->F:I

    mul-int v2, v0, p1

    .line 226
    div-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->G:I

    mul-int v0, v0, p1

    .line 227
    div-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->M:I

    .line 228
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:Landroid/graphics/Rect;

    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 229
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:Landroid/graphics/Rect;

    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 230
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:Landroid/graphics/Rect;

    iput v1, p1, Landroid/graphics/Rect;->top:I

    .line 231
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:Landroid/graphics/Rect;

    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 232
    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    new-array v0, p1, [B

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    .line 233
    iget v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    if-le v2, p1, :cond_0

    .line 235
    iput-object v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:[B

    .line 236
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->d:[B

    goto :goto_0

    .line 238
    :cond_0
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->c:[B

    .line 239
    iput-object v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->d:[B

    .line 243
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    .line 246
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result p1

    const/16 v0, 0x10

    if-lt p1, v0, :cond_2

    .line 247
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer$FrameCallback;

    if-nez p1, :cond_2

    .line 248
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/b$c;

    invoke-direct {p1, p0}, Lcom/ali/telescope/internal/plugins/e/b$c;-><init>(Lcom/ali/telescope/internal/plugins/e/b;)V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer$FrameCallback;

    .line 251
    :cond_2
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[S

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    .line 252
    :goto_1
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[S

    array-length v3, v2

    if-ge p1, v3, :cond_3

    .line 253
    aput-short v1, v2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 255
    :cond_3
    iput-short v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:S

    .line 256
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->s:J

    .line 258
    :cond_4
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result p1

    if-lt p1, v0, :cond_6

    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    if-eqz p1, :cond_6

    .line 259
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    if-nez p1, :cond_5

    .line 260
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/b$a;

    invoke-direct {p1, p0}, Lcom/ali/telescope/internal/plugins/e/b$a;-><init>(Lcom/ali/telescope/internal/plugins/e/b;)V

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    :cond_5
    const-wide/16 v2, 0x0

    .line 262
    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->t:J

    .line 263
    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->u:J

    .line 264
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p1, v0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 265
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 268
    :cond_6
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->b:Lcom/ali/telescope/internal/plugins/e/a;

    iget-wide v2, p1, Lcom/ali/telescope/internal/plugins/e/a;->e:J

    iput-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:J

    .line 269
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:Z

    const/4 p1, 0x0

    .line 270
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/View;

    return-void
.end method

.method protected a(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 275
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    .line 276
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-boolean p1, p1, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    if-nez p1, :cond_0

    .line 277
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    const-wide/32 v0, 0xf4240

    div-long/2addr p1, v0

    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:J

    :cond_0
    return-void
.end method

.method a(Lcom/ali/telescope/internal/plugins/e/i;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    .line 544
    :cond_0
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:J

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    .line 545
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->p:J

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->y:J

    .line 546
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->l:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->t:S

    .line 547
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->q:J

    iput-wide v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->z:J

    .line 548
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->j:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->v:S

    .line 549
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->i:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->s:S

    .line 550
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->o:S

    .line 551
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->f:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->q:S

    .line 552
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    long-to-int v1, v0

    iput v1, p1, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    .line 553
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->h:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->u:S

    .line 554
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->g:S

    iput-short v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->r:S

    .line 555
    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    iput v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->W:I

    .line 556
    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    iput v0, p1, Lcom/ali/telescope/internal/plugins/e/i;->X:I

    .line 559
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-eqz p1, :cond_1

    .line 560
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v3, v0, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v4, v0, Lcom/ali/telescope/internal/plugins/e/i;->f:Ljava/lang/String;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget v0, v0, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    int-to-long v5, v0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/ali/telescope/internal/plugins/e/d;-><init>(JLjava/lang/String;Ljava/lang/String;J)V

    .line 561
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_1
    return-void
.end method

.method a(Z)V
    .locals 17

    move-object/from16 v0, p0

    .line 697
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    if-nez v1, :cond_0

    return-void

    .line 700
    :cond_0
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    if-nez v1, :cond_2

    :cond_1
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->A:I

    if-lez v1, :cond_2

    iget v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->B:I

    if-lez v2, :cond_2

    .line 701
    new-array v1, v1, [B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    .line 702
    new-array v1, v2, [B

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    .line 704
    :cond_2
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    if-eqz v1, :cond_23

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    if-nez v1, :cond_3

    goto/16 :goto_d

    .line 707
    :cond_3
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    .line 708
    iget v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    const/4 v3, 0x0

    .line 713
    :try_start_0
    iget-object v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    invoke-direct {v0, v4, v3, v3, v3}, Lcom/ali/telescope/internal/plugins/e/b;->a(Landroid/view/View;SSS)I

    move-result v4

    iput v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->v:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 717
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    .line 721
    iget-wide v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-gtz v10, :cond_4

    .line 722
    iput-wide v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    .line 725
    :cond_4
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_5

    .line 726
    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    add-int/2addr v6, v7

    iput v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    .line 728
    :cond_5
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-eqz v6, :cond_6

    .line 729
    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->z:I

    add-int/2addr v6, v7

    iput v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->z:I

    :cond_6
    if-nez p1, :cond_8

    .line 732
    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    if-ne v1, v6, :cond_7

    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    if-ne v2, v1, :cond_7

    .line 733
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:I

    add-int/2addr v1, v7

    iput v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:I

    goto :goto_1

    .line 735
    :cond_7
    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:I

    :cond_8
    :goto_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 741
    :goto_2
    iget-object v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v8, v6

    if-ge v1, v8, :cond_a

    .line 742
    aget-byte v6, v6, v1

    if-lez v6, :cond_9

    add-int/lit8 v2, v2, 0x1

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    const/4 v1, 0x0

    const/4 v6, 0x0

    .line 746
    :goto_3
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v9, v8

    if-ge v1, v9, :cond_c

    .line 747
    aget-byte v8, v8, v1

    if-lez v8, :cond_b

    add-int/lit8 v6, v6, 0x1

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 752
    :cond_c
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/ali/telescope/data/DeviceStatus;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v6, v1

    mul-int/lit8 v2, v2, 0x64

    .line 754
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v8, v8

    div-int/2addr v2, v8

    mul-int/lit8 v6, v6, 0x64

    .line 755
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v8, v8

    div-int/2addr v6, v8

    const/16 v8, 0x50

    const/16 v9, 0x3c

    if-le v2, v9, :cond_d

    if-lt v6, v8, :cond_d

    .line 765
    iput-wide v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    .line 766
    invoke-virtual/range {p0 .. p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 771
    :cond_d
    iget-object v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v6, v6

    div-int/lit8 v6, v6, 0x14

    .line 772
    iget-object v10, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v10, v10

    div-int/lit8 v10, v10, 0x14

    const/16 v11, 0xa

    const/16 v12, 0x32

    if-ge v2, v12, :cond_11

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 777
    :goto_4
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v15, v15

    if-ge v13, v15, :cond_12

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_5
    if-ge v15, v10, :cond_10

    add-int v3, v13, v15

    .line 781
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v9, v8

    if-ge v3, v9, :cond_f

    aget-byte v3, v8, v3

    if-lez v3, :cond_f

    add-int/lit8 v3, v16, 0x1

    if-ne v3, v11, :cond_e

    add-int/2addr v14, v10

    goto :goto_6

    :cond_e
    move/from16 v16, v3

    :cond_f
    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x0

    const/16 v8, 0x50

    const/16 v9, 0x3c

    goto :goto_5

    :cond_10
    :goto_6
    add-int/2addr v13, v10

    const/4 v3, 0x0

    const/16 v8, 0x50

    const/16 v9, 0x3c

    goto :goto_4

    :cond_11
    const/4 v14, 0x0

    :cond_12
    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_13

    .line 794
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    aput-byte v7, v8, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_13
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 796
    :goto_8
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v8, v8

    if-ge v1, v8, :cond_16

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_9
    if-ge v8, v6, :cond_15

    add-int v10, v1, v8

    .line 800
    iget-object v13, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v15, v13

    if-ge v10, v15, :cond_14

    aget-byte v10, v13, v10

    if-lez v10, :cond_14

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v11, :cond_14

    add-int/2addr v3, v6

    goto :goto_a

    :cond_14
    add-int/lit8 v8, v8, 0x1

    goto :goto_9

    :cond_15
    :goto_a
    add-int/2addr v1, v6

    goto :goto_8

    :cond_16
    if-ge v2, v12, :cond_17

    mul-int/lit8 v14, v14, 0x64

    .line 810
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    array-length v1, v1

    div-int v2, v14, v1

    :cond_17
    mul-int/lit8 v3, v3, 0x64

    .line 812
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v1, v1

    div-int/2addr v3, v1

    if-nez p1, :cond_18

    .line 817
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    if-ne v1, v3, :cond_18

    .line 818
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->K:I

    add-int/2addr v1, v7

    iput v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->K:I

    :cond_18
    const/16 v1, 0x5a

    const/16 v6, 0x3c

    if-le v2, v6, :cond_1a

    if-ge v3, v1, :cond_19

    const/16 v6, 0x50

    if-lt v3, v6, :cond_1a

    .line 821
    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->K:I

    const/4 v8, 0x3

    if-lt v6, v8, :cond_1a

    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    if-lez v6, :cond_1a

    .line 822
    :cond_19
    iput-wide v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    .line 823
    invoke-virtual/range {p0 .. p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 825
    :cond_1a
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->z:Z

    if-eqz v6, :cond_1b

    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->A:Z

    if-eqz v6, :cond_1b

    .line 827
    invoke-virtual/range {p0 .. p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 830
    :cond_1b
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    if-nez v6, :cond_1c

    if-lt v2, v12, :cond_1c

    if-lt v3, v12, :cond_1c

    .line 832
    iput-boolean v7, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    .line 834
    :cond_1c
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-nez v6, :cond_1d

    if-lt v2, v12, :cond_1d

    const/16 v6, 0x46

    if-lt v3, v6, :cond_1d

    .line 835
    iput-boolean v7, v0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    .line 837
    :cond_1d
    iput v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->I:I

    .line 838
    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    if-nez p1, :cond_1f

    .line 840
    invoke-virtual {v0, v4, v5}, Lcom/ali/telescope/internal/plugins/e/b;->a(J)V

    .line 842
    iget v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:I

    iget v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    if-ne v2, v3, :cond_1e

    .line 843
    iget v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    add-int/2addr v2, v7

    iput v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    goto :goto_b

    :cond_1e
    const/4 v2, 0x0

    .line 845
    iput v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    .line 848
    :cond_1f
    :goto_b
    iget v2, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:I

    .line 850
    iget v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    iput v3, v0, Lcom/ali/telescope/internal/plugins/e/b;->u:I

    .line 851
    iget-boolean v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    if-eqz v6, :cond_20

    iget v6, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    const/4 v7, 0x2

    if-lt v6, v7, :cond_20

    if-le v3, v2, :cond_20

    if-lez v2, :cond_20

    sub-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x64

    .line 853
    div-int/2addr v3, v2

    if-lt v3, v1, :cond_20

    .line 855
    invoke-virtual/range {p0 .. p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    :cond_20
    if-nez p1, :cond_22

    .line 860
    iget v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    if-le v2, v1, :cond_21

    iget-wide v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    sub-long v1, v4, v1

    const-wide/16 v6, 0x3e8

    cmp-long v3, v1, v6

    if-lez v3, :cond_21

    goto :goto_c

    .line 871
    :cond_21
    iput-wide v4, v0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    .line 876
    :cond_22
    :goto_c
    iget-boolean v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-nez v1, :cond_23

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    if-eqz v1, :cond_23

    .line 877
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    const/16 v2, 0x10

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_23
    :goto_d
    return-void
.end method

.method a(Landroid/graphics/drawable/Drawable;)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    .line 332
    instance-of v1, p1, Landroid/graphics/drawable/AnimationDrawable;

    const/4 v2, 0x0

    if-nez v1, :cond_5

    instance-of v1, p1, Landroid/graphics/drawable/PictureDrawable;

    if-eqz v1, :cond_0

    goto :goto_1

    .line 335
    :cond_0
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v1

    const/16 v3, 0x17

    if-lt v1, v3, :cond_1

    .line 336
    instance-of v1, p1, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz v1, :cond_1

    return v0

    .line 340
    :cond_1
    instance-of v1, p1, Landroid/graphics/drawable/ColorDrawable;

    if-nez v1, :cond_4

    instance-of v1, p1, Landroid/graphics/drawable/ShapeDrawable;

    if-nez v1, :cond_4

    instance-of v1, p1, Landroid/graphics/drawable/DrawableContainer;

    if-eqz v1, :cond_2

    goto :goto_0

    .line 343
    :cond_2
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Ljava/lang/Class;

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    return v2

    :cond_4
    :goto_0
    return v0

    :cond_5
    :goto_1
    return v2

    :cond_6
    return v0
.end method

.method b(Z)V
    .locals 8

    .line 889
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-eqz v0, :cond_0

    return-void

    .line 892
    :cond_0
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    if-eqz v0, :cond_1

    return-void

    .line 895
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    if-nez v0, :cond_2

    return-void

    .line 898
    :cond_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    .line 899
    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    sub-long v2, v0, v2

    const/4 v4, 0x1

    .line 900
    invoke-virtual {p0, v4}, Lcom/ali/telescope/internal/plugins/e/b;->a(Z)V

    .line 901
    iget-boolean v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-eqz v5, :cond_3

    return-void

    .line 904
    :cond_3
    invoke-virtual {p0, v0, v1}, Lcom/ali/telescope/internal/plugins/e/b;->a(J)V

    .line 905
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-eqz v0, :cond_4

    return-void

    :cond_4
    const/4 v0, 0x5

    const/16 v1, 0xa

    if-eqz p1, :cond_6

    .line 909
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    if-lt p1, v4, :cond_5

    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    if-nez p1, :cond_5

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    iget v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    if-le p1, v2, :cond_5

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->I:I

    if-lt p1, v1, :cond_5

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    if-lt p1, v0, :cond_5

    .line 911
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    :cond_5
    return-void

    .line 915
    :cond_6
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-nez p1, :cond_9

    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    if-eqz p1, :cond_7

    goto :goto_0

    .line 929
    :cond_7
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    const/16 v5, 0x21

    if-ne p1, v4, :cond_8

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->D:I

    iget v6, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:I

    if-le p1, v6, :cond_8

    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    if-nez p1, :cond_8

    const-wide/16 v6, 0xbb8

    cmp-long p1, v2, v6

    if-ltz p1, :cond_8

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->I:I

    if-lt p1, v5, :cond_8

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    if-lt p1, v1, :cond_8

    .line 932
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 935
    :cond_8
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    if-le p1, v4, :cond_b

    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    if-nez p1, :cond_b

    const-wide/16 v6, 0x1388

    cmp-long p1, v2, v6

    if-ltz p1, :cond_b

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->I:I

    if-lt p1, v5, :cond_b

    iget p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    if-lt p1, v0, :cond_b

    .line 937
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 916
    :cond_9
    :goto_0
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    if-eqz p1, :cond_a

    const-wide/16 v0, 0x7d0

    cmp-long p1, v2, v0

    if-ltz p1, :cond_a

    .line 918
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 921
    :cond_a
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    if-eqz p1, :cond_b

    const-wide/16 v0, 0x3e8

    cmp-long p1, v2, v0

    if-ltz p1, :cond_b

    .line 923
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    return-void

    .line 943
    :cond_b
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    if-eqz p1, :cond_c

    .line 945
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 946
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_c
    return-void
.end method

.method g()V
    .locals 2

    .line 182
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    if-nez v0, :cond_0

    .line 184
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    .line 185
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mLastFrameTimeNanos"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 187
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 190
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method h()V
    .locals 2

    .line 198
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_0

    .line 200
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->r:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 202
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method i()V
    .locals 2

    .line 210
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    if-eqz v0, :cond_0

    .line 211
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_0
    return-void
.end method

.method j()V
    .locals 2

    .line 519
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_1

    .line 521
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer$FrameCallback;

    if-eqz v0, :cond_0

    .line 522
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 524
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    if-eqz v0, :cond_1

    .line 525
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method k()V
    .locals 2

    .line 567
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    const/16 v1, 0xa

    if-gt v0, v1, :cond_0

    goto :goto_0

    .line 570
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->l()V

    :cond_1
    :goto_0
    return-void
.end method

.method l()V
    .locals 11

    .line 575
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    .line 579
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    .line 580
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    if-nez v0, :cond_1

    return-void

    .line 585
    :cond_1
    iget-boolean v2, v0, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_2

    iget-wide v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->l:J

    cmp-long v2, v5, v3

    if-lez v2, :cond_2

    iget-wide v7, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:J

    cmp-long v2, v7, v5

    if-lez v2, :cond_2

    sub-long/2addr v7, v5

    const-wide/16 v9, 0x7d0

    cmp-long v2, v7, v9

    if-gez v2, :cond_2

    .line 586
    iget-wide v7, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    sub-long/2addr v7, v5

    iput-wide v7, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    .line 588
    iput-wide v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->l:J

    goto :goto_0

    .line 590
    :cond_2
    iget-wide v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    iget-wide v7, p0, Lcom/ali/telescope/internal/plugins/e/b;->m:J

    sub-long/2addr v5, v7

    iput-wide v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    .line 592
    :goto_0
    iget-wide v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    cmp-long v2, v5, v3

    if-gez v2, :cond_3

    .line 593
    iput-wide v3, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    .line 596
    :cond_3
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v2

    const/16 v3, 0x10

    if-lt v2, v3, :cond_4

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/Choreographer$FrameCallback;

    if-eqz v2, :cond_4

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/Choreographer;

    if-eqz v4, :cond_4

    .line 599
    :try_start_0
    invoke-virtual {v4, v2}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 605
    :cond_4
    :goto_1
    invoke-virtual {p0, v0}, Lcom/ali/telescope/internal/plugins/e/b;->a(Lcom/ali/telescope/internal/plugins/e/i;)V

    .line 609
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    if-eqz v0, :cond_5

    .line 610
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->d:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 613
    :cond_5
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const/4 v2, 0x0

    const-string v3, "pageload@LoadTimeCalculate"

    if-eqz v0, :cond_6

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v4, "time cost"

    aput-object v4, v0, v2

    .line 614
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pageName="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-object v5, v5, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/4 v1, 0x2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pageLoadTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget v5, v5, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/4 v1, 0x3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isColdOpen="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-boolean v5, v5, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/4 v1, 0x4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pageStartTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iget-wide v5, v5, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    invoke-static {v3, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_6
    const-string v0, "mPageStat is null !!!"

    .line 617
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 621
    :goto_2
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iput-boolean v2, v0, Lcom/ali/telescope/internal/plugins/e/e;->E:Z

    :cond_7
    :goto_3
    return-void
.end method

.method protected onActivityPaused(Landroid/app/Activity;)V
    .locals 4

    const/4 p1, 0x0

    .line 282
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Landroid/view/View;

    .line 283
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Landroid/view/View;

    .line 284
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:Lcom/ali/telescope/internal/plugins/e/i;

    .line 285
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/i;

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:Lcom/ali/telescope/internal/plugins/e/i;

    const/4 p1, 0x1

    .line 286
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->e:S

    const-wide/16 v0, 0x0

    .line 287
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->n:J

    .line 288
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->o:J

    const/4 p1, 0x0

    .line 289
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->u:I

    .line 290
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->f:S

    .line 291
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->g:S

    .line 292
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->i:S

    .line 293
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:Z

    .line 294
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->v:Z

    .line 295
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:Z

    .line 296
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->x:Z

    .line 297
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->l:S

    .line 298
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->p:J

    .line 299
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->q:J

    .line 300
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->C:I

    .line 301
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->z:I

    .line 302
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    .line 303
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->x:I

    .line 304
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->y:I

    .line 305
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->B:Z

    .line 306
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->k:S

    .line 307
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->w:I

    .line 309
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->H:I

    .line 310
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->a:[B

    if-eqz v2, :cond_0

    .line 311
    array-length v3, v2

    invoke-static {v2, p1, v3, p1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 312
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/b;->b:[B

    array-length v3, v2

    invoke-static {v2, p1, v3, p1}, Ljava/util/Arrays;->fill([BIIB)V

    .line 314
    :cond_0
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->I:I

    .line 315
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->J:I

    .line 316
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->K:I

    .line 317
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->N:I

    .line 318
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->O:I

    .line 319
    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/b;->P:I

    .line 320
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->u:J

    .line 321
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/e/b;->t:J

    .line 323
    invoke-virtual {p0}, Lcom/ali/telescope/internal/plugins/e/b;->j()V

    return-void
.end method
