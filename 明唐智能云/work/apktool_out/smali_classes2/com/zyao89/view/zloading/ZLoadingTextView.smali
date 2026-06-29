.class public Lcom/zyao89/view/zloading/ZLoadingTextView;
.super Lcom/zyao89/view/zloading/ZLoadingView;
.source "ZLoadingTextView.java"


# instance fields
.field private mText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/zyao89/view/zloading/ZLoadingTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, -0x1

    .line 28
    invoke-direct {p0, p1, p2, v0}, Lcom/zyao89/view/zloading/ZLoadingTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/zyao89/view/zloading/ZLoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, "Zyao89"

    .line 19
    iput-object p3, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mText:Ljava/lang/String;

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/zyao89/view/zloading/ZLoadingTextView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 55
    sget-object v0, Lcom/zyao89/view/zloading/Z_TYPE;->TEXT:Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-super {p0, v0}, Lcom/zyao89/view/zloading/ZLoadingView;->setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V

    .line 58
    :try_start_0
    sget-object v0, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 59
    sget p2, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingTextView_z_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 60
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 61
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 63
    iput-object p2, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mText:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 68
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mText:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/zyao89/view/zloading/ZLoadingTextView;->setText(Ljava/lang/String;)V

    .line 76
    invoke-super {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->onAttachedToWindow()V

    return-void
.end method

.method public setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 41
    sget-object p1, Lcom/zyao89/view/zloading/Z_TYPE;->TEXT:Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-super {p0, p1}, Lcom/zyao89/view/zloading/ZLoadingView;->setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    .line 46
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mText:Ljava/lang/String;

    .line 47
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    instance-of p1, p1, Lcom/zyao89/view/zloading/text/TextBuilder;

    if-eqz p1, :cond_0

    .line 49
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    check-cast p1, Lcom/zyao89/view/zloading/text/TextBuilder;

    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingTextView;->mText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/text/TextBuilder;->setText(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
