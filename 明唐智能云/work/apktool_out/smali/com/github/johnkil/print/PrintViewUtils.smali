.class Lcom/github/johnkil/print/PrintViewUtils;
.super Ljava/lang/Object;
.source "PrintViewUtils.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static initIcon(Landroid/content/Context;Landroid/util/AttributeSet;Z)Lcom/github/johnkil/print/PrintDrawable;
    .locals 2

    .line 37
    new-instance v0, Lcom/github/johnkil/print/PrintDrawable$Builder;

    invoke-direct {v0, p0}, Lcom/github/johnkil/print/PrintDrawable$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_3

    .line 40
    sget-object v1, Lcom/github/johnkil/print/R$styleable;->PrintView:[I

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 42
    sget v1, Lcom/github/johnkil/print/R$styleable;->PrintView_iconText:I

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    sget v1, Lcom/github/johnkil/print/R$styleable;->PrintView_iconText:I

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 44
    invoke-virtual {v0, v1}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconText(Ljava/lang/CharSequence;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    :cond_0
    if-nez p2, :cond_1

    .line 47
    sget p2, Lcom/github/johnkil/print/R$styleable;->PrintView_iconFont:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 48
    sget p2, Lcom/github/johnkil/print/R$styleable;->PrintView_iconFont:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/github/johnkil/print/TypefaceManager;->load(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont(Landroid/graphics/Typeface;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    .line 52
    :cond_1
    sget p0, Lcom/github/johnkil/print/R$styleable;->PrintView_iconColor:I

    invoke-virtual {p1, p0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 53
    sget p0, Lcom/github/johnkil/print/R$styleable;->PrintView_iconColor:I

    invoke-virtual {p1, p0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    .line 54
    invoke-virtual {v0, p0}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconColor(Landroid/content/res/ColorStateList;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    .line 57
    :cond_2
    sget p0, Lcom/github/johnkil/print/R$styleable;->PrintView_iconSize:I

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p0

    int-to-float p0, p0

    .line 58
    invoke-virtual {v0, p2, p0}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconSize(IF)Lcom/github/johnkil/print/PrintDrawable$Builder;

    .line 60
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 63
    :cond_3
    invoke-virtual {v0}, Lcom/github/johnkil/print/PrintDrawable$Builder;->build()Lcom/github/johnkil/print/PrintDrawable;

    move-result-object p0

    return-object p0
.end method
