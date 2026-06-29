.class public Lcom/xtao/barcodescan/view/ScanResultPointView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final OooO:Landroid/widget/TextView;

.field public OooO00o:LOooO0o/OooO0OO;

.field public OooO0O0:Ljava/util/List;

.field public OooO0OO:LOooO/OooO0oo;

.field public OooO0Oo:I

.field public OooO0o:I

.field public OooO0o0:I

.field public OooO0oO:I

.field public OooO0oo:I

.field public final OooOO0:Landroid/widget/FrameLayout;

.field public final OooOO0O:Landroid/view/View;

.field public final OooOO0o:I

.field public OooOOO:Landroid/graphics/Bitmap;

.field public final OooOOO0:Landroid/widget/ImageView;

.field public OooOOOO:Z

.field public OooOOOo:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/xtao/barcodescan/view/ScanResultPointView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lcom/xtao/barcodescan/view/ScanResultPointView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOO:Z

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOo:I

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/xtao/barcodescan/R$layout;->mn_scan_result_point_view:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/xtao/barcodescan/R$id;->fakeStatusBar2:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0O:Landroid/view/View;

    sget p3, Lcom/xtao/barcodescan/R$id;->iv_show_result:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOO0:Landroid/widget/ImageView;

    sget v0, Lcom/xtao/barcodescan/R$id;->tv_cancle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO:Landroid/widget/TextView;

    sget v1, Lcom/xtao/barcodescan/R$id;->fl_result_point_root:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dimen"

    const-string v3, "android"

    const-string v4, "status_bar_height"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 5
    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0o:I

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, LOooO/OooO0o0;

    invoke-direct {p1, p0}, LOooO/OooO0o0;-><init>(Lcom/xtao/barcodescan/view/ScanResultPointView;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, LOooO/OooO0o;

    invoke-direct {p1}, LOooO/OooO0o;-><init>()V

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public final OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 11

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOO:Landroid/graphics/Bitmap;

    .line 1
    const-string p1, "drawableResultPoint---start"

    const-string p2, ">>>>>>"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOO0:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOO:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 3
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    if-nez p1, :cond_1

    new-instance p1, LOooO0o/OooO00o;

    invoke-direct {p1}, LOooO0o/OooO00o;-><init>()V

    .line 4
    new-instance v0, LOooO0o/OooO0OO;

    invoke-direct {v0, p1}, LOooO0o/OooO0OO;-><init>(LOooO0o/OooO00o;)V

    .line 5
    iput-object v0, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    :cond_1
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    iget-object v2, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_5

    iget-object v2, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    iget-boolean v5, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOO:Z

    if-eqz v5, :cond_3

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v4, v4, v5

    float-to-int v4, v4

    iget v6, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOo:I

    int-to-float v6, v6

    iget-object v7, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOO:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v5

    sub-float/2addr v6, v7

    float-to-int v5, v6

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    sget v6, Lcom/xtao/barcodescan/R$layout;->mn_scan_result_point_item_view:I

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    sget v6, Lcom/xtao/barcodescan/R$id;->rl_root:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/RelativeLayout;

    sget v7, Lcom/xtao/barcodescan/R$id;->iv_point_bg:I

    invoke-virtual {v5, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    sget v8, Lcom/xtao/barcodescan/R$id;->iv_point_arrow:I

    invoke-virtual {v5, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    new-instance v9, Landroid/widget/RelativeLayout$LayoutParams;

    iget v10, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    invoke-direct {v9, v10, v10}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    int-to-float v4, v4

    iget v9, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    int-to-float v9, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    sub-float/2addr v4, v9

    invoke-virtual {v6, v4}, Landroid/widget/RelativeLayout;->setX(F)V

    int-to-float v3, v3

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    int-to-float v4, v4

    div-float/2addr v4, v10

    sub-float/2addr v3, v4

    invoke-virtual {v6, v3}, Landroid/widget/RelativeLayout;->setY(F)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oO:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oo:I

    iget v6, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o0:I

    invoke-virtual {v3, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0Oo:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v7, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0O0:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v0, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v4, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    div-int/lit8 v4, v4, 0x2

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v8, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    :cond_4
    const/16 v3, 0x8

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_2
    new-instance v3, LOooO/OooO0oO;

    invoke-direct {v3, p0, v2}, LOooO/OooO0oO;-><init>(Lcom/xtao/barcodescan/view/ScanResultPointView;Lcom/google/mlkit/vision/barcode/common/Barcode;)V

    invoke-virtual {v7, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_1

    :cond_5
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fl_result_point_root---childCount\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-gtz p1, :cond_6

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0OO:LOooO/OooO0oo;

    if-eqz p1, :cond_6

    check-cast p1, LOooO0oO/OooO0OO;

    invoke-virtual {p1}, LOooO0oO/OooO0OO;->OooO00o()V

    :cond_6
    const-string p1, "drawableResultPoint---end"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0OO:LOooO/OooO0oo;

    if-eqz p1, :cond_8

    check-cast p1, LOooO0oO/OooO0OO;

    invoke-virtual {p1}, LOooO0oO/OooO0OO;->OooO00o()V

    :cond_8
    return-void
.end method

.method public setOnResultPointClickListener(LOooO/OooO0oo;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0OO:LOooO/OooO0oo;

    return-void
.end method

.method public setScanConfig(LOooO0o/OooO0OO;)V
    .locals 2

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    if-nez p1, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    int-to-float v0, v0

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oO:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oo:I

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o:LOooO0o/OooO0OO;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    const/high16 v0, 0x42100000    # 36.0f

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o:I

    :cond_1
    iget p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oO:I

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oO:I

    :cond_2
    iget p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oo:I

    if-nez p1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p1, v0}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0oo:I

    :cond_3
    const/4 p1, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/xtao/barcodescan/R$color;->mn_scan_viewfinder_laser_result_point:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0Oo:I

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0o0:I

    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/xtao/barcodescan/R$color;->mn_scan_viewfinder_laser_result_point_border:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    goto :goto_1
.end method
