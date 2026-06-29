.class public Lcom/github/johnkil/print/PrintDrawable$Builder;
.super Ljava/lang/Object;
.source "PrintDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/johnkil/print/PrintDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private iconColor:Landroid/content/res/ColorStateList;

.field private iconFont:Landroid/graphics/Typeface;

.field private iconSize:I

.field private iconText:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public build()Lcom/github/johnkil/print/PrintDrawable;
    .locals 9

    .line 108
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont:Landroid/graphics/Typeface;

    if-nez v0, :cond_1

    .line 109
    invoke-static {}, Lcom/github/johnkil/print/PrintConfig;->get()Lcom/github/johnkil/print/PrintConfig;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lcom/github/johnkil/print/PrintConfig;->isFontSet()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    invoke-virtual {v0}, Lcom/github/johnkil/print/PrintConfig;->getFont()Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    const-string v0, "Print"

    const-string v1, "The iconic font is not set."

    .line 113
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_1
    :goto_0
    new-instance v0, Lcom/github/johnkil/print/PrintDrawable;

    iget-object v3, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconText:Ljava/lang/CharSequence;

    iget-object v5, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconColor:Landroid/content/res/ColorStateList;

    iget-object v6, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont:Landroid/graphics/Typeface;

    iget v7, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconSize:I

    const/4 v8, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/github/johnkil/print/PrintDrawable;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/content/res/ColorStateList;Landroid/graphics/Typeface;ILcom/github/johnkil/print/PrintDrawable$1;)V

    return-object v0
.end method

.method public iconColor(I)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconColor(Landroid/content/res/ColorStateList;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    move-result-object p1

    return-object p1
.end method

.method public iconColor(Landroid/content/res/ColorStateList;)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 78
    iput-object p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconColor:Landroid/content/res/ColorStateList;

    return-object p0

    .line 76
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Color must not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public iconFont(Landroid/graphics/Typeface;)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 90
    iput-object p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont:Landroid/graphics/Typeface;

    return-object p0

    .line 88
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Font must not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public iconFont(Ljava/lang/String;)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/github/johnkil/print/TypefaceManager;->load(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconFont(Landroid/graphics/Typeface;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    move-result-object p1

    return-object p1
.end method

.method public iconSize(I)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconSize:I

    return-object p0
.end method

.method public iconSize(IF)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {p1, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconSize:I

    return-object p0
.end method

.method public iconText(I)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconText(Ljava/lang/CharSequence;)Lcom/github/johnkil/print/PrintDrawable$Builder;

    move-result-object p1

    return-object p1
.end method

.method public iconText(Ljava/lang/CharSequence;)Lcom/github/johnkil/print/PrintDrawable$Builder;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/github/johnkil/print/PrintDrawable$Builder;->iconText:Ljava/lang/CharSequence;

    return-object p0
.end method
