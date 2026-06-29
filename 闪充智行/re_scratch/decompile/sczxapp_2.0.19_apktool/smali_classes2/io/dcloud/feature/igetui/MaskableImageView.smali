.class public Lio/dcloud/feature/igetui/MaskableImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "MaskableImageView.java"


# instance fields
.field public final BG_NOT_PRESSED:[F

.field public final BG_PRESSED:[F

.field private touchEffect:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->touchEffect:Z

    const/16 p1, 0x14

    .line 13
    new-array v0, p1, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_PRESSED:[F

    .line 15
    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_NOT_PRESSED:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->touchEffect:Z

    const/16 p1, 0x14

    .line 13
    new-array p2, p1, [F

    fill-array-data p2, :array_0

    iput-object p2, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_PRESSED:[F

    .line 15
    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_NOT_PRESSED:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 12
    iput-boolean p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->touchEffect:Z

    const/16 p1, 0x14

    .line 13
    new-array p2, p1, [F

    fill-array-data p2, :array_0

    iput-object p2, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_PRESSED:[F

    .line 15
    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_NOT_PRESSED:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x3db80000    # -50.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private updateView(Z)V
    .locals 2

    .line 39
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/MaskableImageView;->touchEffect:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 46
    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/MaskableImageView;->setDrawingCacheEnabled(Z)V

    .line 47
    new-instance p1, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v0, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_PRESSED:[F

    invoke-direct {p1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/MaskableImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 48
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/MaskableImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_PRESSED:[F

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void

    .line 50
    :cond_1
    new-instance p1, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v0, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_NOT_PRESSED:[F

    invoke-direct {p1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/MaskableImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 51
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/MaskableImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Lio/dcloud/feature/igetui/MaskableImageView;->BG_NOT_PRESSED:[F

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method


# virtual methods
.method public setPressed(Z)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/MaskableImageView;->updateView(Z)V

    .line 33
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setPressed(Z)V

    return-void
.end method
